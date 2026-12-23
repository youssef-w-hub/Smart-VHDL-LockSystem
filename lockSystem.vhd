library ieee;
use ieee.std_logic_1164.all;

package lock_pkg is
  constant PW_LEN  : integer := 4;
  constant MAX_ATT : integer := 3;

  -- key codes: KEY1="00" KEY2="01" KEY3="10" KEY4="11"
  type pw_t is array (0 to PW_LEN-1) of std_logic_vector(1 downto 0);
  constant DEFAULT_PW : pw_t := ("00", "10", "01", "11");  -- KEY1,KEY3,KEY2,KEY4

  -- display symbols (0..9 = digits)
  subtype sym_t is integer range 0 to 31;
  type disp_t is array (0 to 3) of sym_t;   -- index 0 = leftmost digit

  constant SYM_BLANK : sym_t := 10;
  constant SYM_DASH  : sym_t := 11;
  constant SYM_MARK  : sym_t := 12;  -- small "o": one per key press
  constant SYM_P     : sym_t := 13;
  constant SYM_E     : sym_t := 14;
  constant SYM_N     : sym_t := 15;
  constant SYM_R     : sym_t := 16;
  constant SYM_L     : sym_t := 17;
  constant SYM_UNDER : sym_t := 18;  -- "_"  empty slot while entering a NEW code
  constant SYM_EQ    : sym_t := 19;  -- "="  empty slot while CONFIRMING the new code
  constant SYM_D     : sym_t := 20;  -- lower-case d (for "donE")

  -- returns segments active-HIGH, bit0=a ... bit6=g, bit7=dp
  function seg_of(s : sym_t) return std_logic_vector;
end package;

package body lock_pkg is
  function seg_of(s : sym_t) return std_logic_vector is
  begin
    case s is
      when 0  => return "00111111";
      when 1  => return "00000110";
      when 2  => return "01011011";
      when 3  => return "01001111";
      when 4  => return "01100110";
      when 5  => return "01101101";
      when 6  => return "01111101";
      when 7  => return "00000111";
      when 8  => return "01111111";
      when 9  => return "01101111";
      when 11 => return "01000000";  -- dash (g)
      when 12 => return "01011100";  -- o
      when 13 => return "01110011";  -- P
      when 14 => return "01111001";  -- E
      when 15 => return "01010100";  -- n
      when 16 => return "01010000";  -- r
      when 17 => return "00111000";  -- L
      when 18 => return "00001000";  -- _
      when 19 => return "01001000";  -- =
      when 20 => return "01011110";  -- d
      when others => return "00000000";
    end case;
  end function;
end package body;
library ieee;
use ieee.std_logic_1164.all;

entity clk_gen is
  generic (
    CLK_HZ     : positive := 50_000_000;
    MS_PER_SEC : positive := 1000          -- small value in simulation
  );
  port (
    clk, rst : in  std_logic;
    tick_1ms : out std_logic;
    tick_1s  : out std_logic
  );
end entity;

architecture rtl of clk_gen is
  constant DIV_MS : positive := CLK_HZ / 1000;
  signal c_ms : integer range 0 to DIV_MS-1 := 0;
  signal c_s  : integer range 0 to MS_PER_SEC-1 := 0;
  signal t_ms, t_s : std_logic := '0';
begin
  tick_1ms <= t_ms;
  tick_1s  <= t_s;

  process(clk)
  begin
    if rising_edge(clk) then
      t_ms <= '0';
      t_s  <= '0';
      if rst = '1' then
        c_ms <= 0;
        c_s  <= 0;
      elsif c_ms = DIV_MS-1 then
        c_ms <= 0;
        t_ms <= '1';
        if c_s = MS_PER_SEC-1 then
          c_s <= 0;
          t_s <= '1';
        else
          c_s <= c_s + 1;
        end if;
      else
        c_ms <= c_ms + 1;
      end if;
    end if;
  end process;
end architecture;
library ieee;
use ieee.std_logic_1164.all;

-- 2-FF synchronizer + debouncer + rising-edge pulse for one key
entity key_filter is
  generic (
    ACTIVE_LOW  : boolean := true;
    DEBOUNCE_MS : positive := 20
  );
  port (
    clk, rst, tick_1ms : in  std_logic;
    key_in  : in  std_logic;
    pressed : out std_logic;   -- debounced level
    pulse   : out std_logic    -- one clock when a press is confirmed
  );
end entity;

architecture rtl of key_filter is
  signal s1, s2   : std_logic := '0';
  signal raw      : std_logic;
  signal stable   : std_logic := '0';
  signal pulse_i  : std_logic := '0';
  signal cnt      : integer range 0 to DEBOUNCE_MS := 0;
begin
  raw     <= (not s2) when ACTIVE_LOW else s2;   -- '1' = pressed
  pressed <= stable;
  pulse   <= pulse_i;

  process(clk)
  begin
    if rising_edge(clk) then
      s1 <= key_in;
      s2 <= s1;
      pulse_i <= '0';
      if rst = '1' then
        stable <= '0';
        cnt    <= 0;
      elsif tick_1ms = '1' then
        if raw = stable then
          cnt <= 0;
        elsif cnt = DEBOUNCE_MS-1 then
          stable  <= raw;
          cnt     <= 0;
          pulse_i <= raw;
        else
          cnt <= cnt + 1;
        end if;
      end if;
    end if;
  end process;
end architecture;
library ieee;
use ieee.std_logic_1164.all;
use work.lock_pkg.all;

entity lock_fsm is
  generic (
    RELOCK_S        : positive := 5;
    LOCKOUT_S       : positive := 10;   -- base lockout; keep <= 12 (it doubles up to x8)
    ERR_S           : positive := 2;
    ENTRY_TIMEOUT_S : positive := 10;
    HOLD_MS         : positive := 2000;  -- max 4095
    ALARM_S         : positive := 60     -- siren time after a forced door (max 255)
  );
  port (
    clk, rst, tick_1ms, tick_1s : in  std_logic;
    key_pulse  : in  std_logic_vector(3 downto 0);  -- one clock per confirmed press
    key_level  : in  std_logic_vector(3 downto 0);  -- debounced "is held down"
    door_open  : in  std_logic;                     -- debounced: '1' = door is open
    disp       : out disp_t;
    leds       : out std_logic_vector(3 downto 0);  -- active-HIGH (logical)
    beep_click : out std_logic;
    beep_ok    : out std_logic;
    beep_err   : out std_logic;
    alarm      : out std_logic
  );
end entity;

architecture rtl of lock_fsm is
  type state_t is (S_LOCKED, S_ENTERING, S_CHECK, S_UNLOCKED, S_ERROR, S_LOCKOUT,
                   S_NEW1, S_NEW2, S_NEWCHK, S_SAVED, S_CHGERR);
  signal state    : state_t := S_LOCKED;
  signal pw       : pw_t := DEFAULT_PW;           -- the current password (a register now)
  signal new_pw   : pw_t := (others => "00");
  signal entered  : pw_t := (others => "00");
  signal count    : integer range 0 to PW_LEN := 0;
  signal attempts : integer range 0 to MAX_ATT := MAX_ATT;
  signal timer    : integer range 0 to 255 := 0;
  signal hold     : integer range 0 to 4095 := 0;
  signal lvl      : integer range 0 to 3 := 0;    -- escalation level: 0..3
  signal lock_len : integer range 0 to 255 := LOCKOUT_S;
  signal intrusion : std_logic := '0';   -- door was opened while it should be closed
  signal opened    : std_logic := '0';   -- door was opened during this unlock
  signal siren_t   : integer range 0 to 255 := 0;
  signal secure    : std_logic;          -- '1' = door is supposed to be closed
  signal any_key  : std_logic;
  signal code     : std_logic_vector(1 downto 0);
  signal ck, ok_s, er : std_logic := '0';
begin
  any_key <= key_pulse(0) or key_pulse(1) or key_pulse(2) or key_pulse(3);
  code <= "00" when key_pulse(0) = '1' else
          "01" when key_pulse(1) = '1' else
          "10" when key_pulse(2) = '1' else
          "11";

  beep_click <= ck;
  beep_ok    <= ok_s;
  beep_err   <= er;
  alarm      <= '1' when state = S_LOCKOUT or (intrusion = '1' and siren_t < ALARM_S) else '0';

  -- the door may be open only while the lock is open / being reprogrammed
  secure <= '0' when state = S_UNLOCKED or state = S_NEW1 or state = S_NEW2 or
                     state = S_NEWCHK or state = S_CHGERR or state = S_SAVED else '1';

  -- lockout length doubles with each level: x1, x2, x4, x8
  process(lvl)
  begin
    case lvl is
      when 0      => lock_len <= LOCKOUT_S;
      when 1      => lock_len <= LOCKOUT_S * 2;
      when 2      => lock_len <= LOCKOUT_S * 4;
      when others => lock_len <= LOCKOUT_S * 8;
    end case;
  end process;

  ---------------------------------------------------------------- FSM
  process(clk)
  begin
    if rising_edge(clk) then
      ck <= '0'; ok_s <= '0'; er <= '0';
      if rst = '1' then
        state <= S_LOCKED; count <= 0; attempts <= MAX_ATT; timer <= 0; hold <= 0; lvl <= 0;
        intrusion <= '0'; opened <= '0'; siren_t <= 0;
      else
        -- forced-door alarm: latched until a correct code is entered
        if secure = '1' and door_open = '1' and intrusion = '0' then
          intrusion <= '1';
          siren_t   <= 0;
        elsif intrusion = '1' and tick_1s = '1' and siren_t < 255 then
          siren_t <= siren_t + 1;
        end if;

        case state is

          when S_LOCKED =>
            if any_key = '1' then
              entered(0) <= code;
              count <= 1;
              timer <= 0;
              ck    <= '1';
              state <= S_ENTERING;
            end if;

          when S_ENTERING =>
            if any_key = '1' then
              entered(count) <= code;
              timer <= 0;
              ck    <= '1';
              if count = PW_LEN-1 then
                count <= PW_LEN;
                state <= S_CHECK;
              else
                count <= count + 1;
              end if;
            elsif tick_1s = '1' then
              if timer = ENTRY_TIMEOUT_S-1 then
                state <= S_LOCKED; count <= 0; timer <= 0;
              else
                timer <= timer + 1;
              end if;
            end if;

          when S_CHECK =>
            timer <= 0;
            count <= 0;
            if entered = pw then
              attempts <= MAX_ATT;
              lvl      <= 0;                    -- success clears the escalation
              intrusion <= '0';                 -- ...and the door alarm
              opened   <= '0';
              ok_s  <= '1';
              state <= S_UNLOCKED;
            else
              er <= '1';
              if attempts > 0 then
                attempts <= attempts - 1;
              end if;
              state <= S_ERROR;
            end if;

          when S_UNLOCKED =>
            if door_open = '1' then
              opened <= '1';                    -- remember: the door has been opened
            end if;
            if key_level(0) = '1' and key_level(3) = '1' then
              timer <= 0;                       -- holding KEY1+KEY4: keep it open
              if tick_1ms = '1' then
                if hold = HOLD_MS-1 then        -- held long enough -> change mode
                  hold  <= 0;
                  count <= 0;
                  ok_s  <= '1';
                  state <= S_NEW1;
                else
                  hold <= hold + 1;
                end if;
              end if;
            elsif door_open = '1' then          -- door open: stay unlocked, timer frozen,
              hold  <= 0;                       -- KEY2/KEY3 ignored
              timer <= 0;
            elsif opened = '1' then             -- door was opened and is closed again: lock
              hold   <= 0;
              opened <= '0';
              timer  <= 0;
              ck     <= '1';
              state  <= S_LOCKED;
            else
              hold <= 0;
              if key_pulse(1) = '1' or key_pulse(2) = '1' then   -- KEY2/KEY3 = lock now
                state <= S_LOCKED; timer <= 0; ck <= '1';
              elsif tick_1s = '1' then
                if timer = RELOCK_S-1 then
                  state <= S_LOCKED; timer <= 0;
                else
                  timer <= timer + 1;
                end if;
              end if;
            end if;

          when S_ERROR =>
            if tick_1s = '1' then
              if timer = ERR_S-1 then
                timer <= 0;
                if attempts = 0 then state <= S_LOCKOUT; else state <= S_LOCKED; end if;
              else
                timer <= timer + 1;
              end if;
            end if;

          when S_LOCKOUT =>                     -- keys ignored
            if tick_1s = '1' then
              if timer = lock_len-1 then
                state <= S_LOCKED; attempts <= MAX_ATT; timer <= 0;
                if lvl < 3 then lvl <= lvl + 1; end if;   -- next lockout is twice as long
              else
                timer <= timer + 1;
              end if;
            end if;

          ------------------------------------------------ change password
          when S_NEW1 =>                        -- type the new code
            if any_key = '1' then
              new_pw(count) <= code;
              timer <= 0;
              ck    <= '1';
              if count = PW_LEN-1 then
                count <= 0;
                state <= S_NEW2;
              else
                count <= count + 1;
              end if;
            elsif tick_1s = '1' then            -- idle: cancel, password unchanged
              if timer = ENTRY_TIMEOUT_S-1 then
                state <= S_UNLOCKED; count <= 0; timer <= 0;
              else
                timer <= timer + 1;
              end if;
            end if;

          when S_NEW2 =>                        -- type it again to confirm
            if any_key = '1' then
              entered(count) <= code;
              timer <= 0;
              ck    <= '1';
              if count = PW_LEN-1 then
                count <= PW_LEN;
                state <= S_NEWCHK;
              else
                count <= count + 1;
              end if;
            elsif tick_1s = '1' then
              if timer = ENTRY_TIMEOUT_S-1 then
                state <= S_UNLOCKED; count <= 0; timer <= 0;
              else
                timer <= timer + 1;
              end if;
            end if;

          when S_NEWCHK =>
            timer <= 0;
            count <= 0;
            if entered = new_pw then
              pw    <= new_pw;                  -- save
              ok_s  <= '1';
              state <= S_SAVED;
            else
              er    <= '1';
              state <= S_CHGERR;
            end if;

          when S_SAVED =>                       -- "donE", then back to locked
            if tick_1s = '1' then
              if timer = ERR_S-1 then
                state <= S_LOCKED; timer <= 0;
              else
                timer <= timer + 1;
              end if;
            end if;

          when S_CHGERR =>                      -- codes differed: "Err", still open
            if tick_1s = '1' then
              if timer = ERR_S-1 then
                state <= S_UNLOCKED; timer <= 0;
              else
                timer <= timer + 1;
              end if;
            end if;

        end case;
      end if;
    end if;
  end process;

  ---------------------------------------------------------------- display text
  process(state, count, timer, lock_len, intrusion)
    variable rem_s : integer range 0 to 255;
  begin
    disp <= (SYM_DASH, SYM_DASH, SYM_DASH, SYM_DASH);
    case state is
      when S_LOCKED =>
        if intrusion = '1' then disp <= (SYM_D, 0, 0, SYM_R); end if;   -- dOOr
      when S_ENTERING | S_CHECK | S_NEWCHK =>
        for i in 0 to 3 loop
          if i < count then disp(i) <= SYM_MARK; end if;
        end loop;
      when S_NEW1 =>
        disp <= (SYM_UNDER, SYM_UNDER, SYM_UNDER, SYM_UNDER);
        for i in 0 to 3 loop
          if i < count then disp(i) <= SYM_MARK; end if;
        end loop;
      when S_NEW2 =>
        disp <= (SYM_EQ, SYM_EQ, SYM_EQ, SYM_EQ);
        for i in 0 to 3 loop
          if i < count then disp(i) <= SYM_MARK; end if;
        end loop;
      when S_UNLOCKED => disp <= (0, SYM_P, SYM_E, SYM_N);            -- OPEn
      when S_ERROR | S_CHGERR => disp <= (SYM_E, SYM_R, SYM_R, SYM_BLANK);  -- Err
      when S_SAVED    => disp <= (SYM_D, SYM_MARK, SYM_N, SYM_E);     -- donE
      when S_LOCKOUT  =>
        rem_s := lock_len - timer;
        disp <= (SYM_L, SYM_BLANK, rem_s / 10, rem_s mod 10);         -- L  nn
    end case;
  end process;

  ---------------------------------------------------------------- LEDs
  process(attempts, state, lvl)
  begin
    leds <= (others => '0');
    if state = S_LOCKOUT then
      for i in 0 to 3 loop                              -- lit LEDs = escalation level (1..4)
        if i <= lvl then leds(i) <= '1'; end if;
      end loop;
    else
      for i in 0 to 2 loop
        if i < attempts then leds(i) <= '1'; end if;    -- remaining attempts
      end loop;
      if state = S_UNLOCKED or state = S_NEW1 or state = S_NEW2 or state = S_NEWCHK then
        leds(3) <= '1';                                 -- authenticated
      end if;
    end if;
  end process;
end architecture;
library ieee;
use ieee.std_logic_1164.all;

-- Tone generator + beep patterns. A square wave works for active AND passive buzzers.
entity buzzer_ctrl is
  generic (
    CLK_HZ     : positive := 50_000_000;
    TONE_HZ    : positive := 2000;
    STEP_MS    : positive := 50;      -- length of one pattern step
    ACTIVE_LOW : boolean  := false
  );
  port (
    clk, rst, tick_1ms : in std_logic;
    click, ok, err, alarm : in std_logic;
    buzzer : out std_logic
  );
end entity;

architecture rtl of buzzer_ctrl is
  constant HALF : positive := CLK_HZ / (2 * TONE_HZ);
  signal tcnt : integer range 0 to HALF-1 := 0;
  signal tone : std_logic := '0';
  signal scnt : integer range 0 to STEP_MS-1 := 0;
  signal pat  : std_logic_vector(15 downto 0) := (others => '0');
  signal sq   : std_logic;
begin
  sq     <= tone and pat(0);
  buzzer <= (not sq) when ACTIVE_LOW else sq;

  process(clk)
  begin
    if rising_edge(clk) then
      if tcnt = HALF-1 then
        tcnt <= 0; tone <= not tone;
      else
        tcnt <= tcnt + 1;
      end if;

      if rst = '1' then
        pat <= (others => '0'); scnt <= 0;
      else
        if tick_1ms = '1' then
          if scnt = STEP_MS-1 then
            scnt <= 0;
            if alarm = '1' then                       -- repeating on/off
              if pat = x"0000" then pat <= x"00FF";
              else pat <= pat(0) & pat(15 downto 1); end if;
            else
              pat <= '0' & pat(15 downto 1);          -- one-shot, shifts out
            end if;
          else
            scnt <= scnt + 1;
          end if;
        end if;
        -- commands (pattern loads, LSB first, one step each)
        if    err   = '1' then pat <= x"00FF";        -- long beep
        elsif ok    = '1' then pat <= x"0005";        -- beep-beep
        elsif click = '1' then pat <= x"0001";        -- short click
        end if;
      end if;
    end if;
  end process;
end architecture;
library ieee;
use ieee.std_logic_1164.all;
use work.lock_pkg.all;

entity seg7_mux is
  generic (
    SEG_COMMON_ANODE : boolean := true;   -- kit: common anode -> segment lit at '0'
    DIG_ACTIVE_LOW   : boolean := true;   -- kit: PNP drivers  -> digit on at '0'
    DIG_REVERSED     : boolean := false   -- flip if DIG1 is the rightmost digit
  );
  port (
    clk, tick_scan : in std_logic;
    disp : in  disp_t;
    seg  : out std_logic_vector(7 downto 0);  -- SEG0..SEG7 = a..g,dp
    dig  : out std_logic_vector(3 downto 0)   -- DIG1..DIG4
  );
end entity;

architecture rtl of seg7_mux is
  signal idx   : integer range 0 to 3 := 0;
  signal seg_i : std_logic_vector(7 downto 0) := (others => '0');
  signal dig_i : std_logic_vector(3 downto 0) := (others => '0');
begin
  seg <= (not seg_i) when SEG_COMMON_ANODE else seg_i;
  dig <= (not dig_i) when DIG_ACTIVE_LOW   else dig_i;

  process(clk)
    variable pos : integer range 0 to 3;
    variable sel : std_logic_vector(3 downto 0);
  begin
    if rising_edge(clk) then
      if tick_scan = '1' then
        if idx = 3 then idx <= 0; else idx <= idx + 1; end if;
      end if;
      if DIG_REVERSED then pos := 3 - idx; else pos := idx; end if;
      sel := (others => '0');
      sel(idx) := '1';
      seg_i <= seg_of(disp(pos));
      dig_i <= sel;
    end if;
  end process;
end architecture;
library ieee;
use ieee.std_logic_1164.all;
use work.lock_pkg.all;

entity lockSystem is
  generic (
    CLK_HZ            : positive := 50_000_000;
    MS_PER_SEC        : positive := 1000;
    DEBOUNCE_MS       : positive := 20;
    STEP_MS           : positive := 50;
    RELOCK_S          : positive := 5;
    LOCKOUT_S         : positive := 10;
    ERR_S             : positive := 2;
    ENTRY_TIMEOUT_S   : positive := 10;
    HOLD_MS           : positive := 2000;   -- hold KEY1+KEY4 this long to change password
    ALARM_S           : positive := 60;     -- siren time after a forced door
    -- board polarity switches (see schematics)
    KEY_ACTIVE_LOW    : boolean := true;
    RST_ACTIVE_LOW    : boolean := true;   
    LED_ACTIVE_LOW    : boolean := true;
    SEG_COMMON_ANODE  : boolean := true;
    DIG_ACTIVE_LOW    : boolean := true;
    DIG_REVERSED      : boolean := false;  
    BUZZER_ACTIVE_LOW : boolean := false;  
    DOOR_ENABLE       : boolean := true;    -- false = ignore the door sensor (bench testing)
    DOOR_OPEN_WHEN_HIGH : boolean := true   -- NO reed + pull-up: open door = pin high
  );
  port (
    clk    : in  std_logic;
    rst_n  : in  std_logic;
    key    : in  std_logic_vector(3 downto 0);
    door   : in  std_logic;                     -- magnetic door sensor
    led    : out std_logic_vector(3 downto 0);
    seg    : out std_logic_vector(7 downto 0);
    dig    : out std_logic_vector(3 downto 0);
    buzzer : out std_logic
  );
end entity;

architecture rtl of lockSystem is
  signal r1, rst : std_logic := '1';
  signal rst_raw : std_logic;
  signal tick_1ms, tick_1s : std_logic;
  signal kp, klev : std_logic_vector(3 downto 0);
  signal door_f, door_open : std_logic;
  signal disp : disp_t;
  signal leds_i : std_logic_vector(3 downto 0);
  signal b_click, b_ok, b_err, alarm : std_logic;
begin
  rst_raw <= (not rst_n) when RST_ACTIVE_LOW else rst_n;
  process(clk)
  begin
    if rising_edge(clk) then
      r1  <= rst_raw;
      rst <= r1;
    end if;
  end process;

  u_clk : entity work.clk_gen
    generic map (CLK_HZ => CLK_HZ, MS_PER_SEC => MS_PER_SEC)
    port map (clk => clk, rst => rst, tick_1ms => tick_1ms, tick_1s => tick_1s);

  g_keys : for i in 0 to 3 generate
    u_kf : entity work.key_filter
      generic map (ACTIVE_LOW => KEY_ACTIVE_LOW, DEBOUNCE_MS => DEBOUNCE_MS)
      port map (clk => clk, rst => rst, tick_1ms => tick_1ms,
                key_in => key(i), pressed => klev(i), pulse => kp(i));
  end generate;

  u_door : entity work.key_filter
    generic map (ACTIVE_LOW => not DOOR_OPEN_WHEN_HIGH, DEBOUNCE_MS => DEBOUNCE_MS)
    port map (clk => clk, rst => rst, tick_1ms => tick_1ms, key_in => door,
              pressed => door_f, pulse => open);
  door_open <= door_f when DOOR_ENABLE else '0';

  u_fsm : entity work.lock_fsm
    generic map (RELOCK_S => RELOCK_S, LOCKOUT_S => LOCKOUT_S,
                 ERR_S => ERR_S, ENTRY_TIMEOUT_S => ENTRY_TIMEOUT_S, HOLD_MS => HOLD_MS, ALARM_S => ALARM_S)
    port map (clk => clk, rst => rst, tick_1ms => tick_1ms, tick_1s => tick_1s,
              key_pulse => kp, key_level => klev, door_open => door_open,
              disp => disp, leds => leds_i,
              beep_click => b_click, beep_ok => b_ok, beep_err => b_err, alarm => alarm);

  u_seg : entity work.seg7_mux
    generic map (SEG_COMMON_ANODE => SEG_COMMON_ANODE, DIG_ACTIVE_LOW => DIG_ACTIVE_LOW,
                 DIG_REVERSED => DIG_REVERSED)
    port map (clk => clk, tick_scan => tick_1ms, disp => disp, seg => seg, dig => dig);

  u_buz : entity work.buzzer_ctrl
    generic map (CLK_HZ => CLK_HZ, STEP_MS => STEP_MS, ACTIVE_LOW => BUZZER_ACTIVE_LOW)
    port map (clk => clk, rst => rst, tick_1ms => tick_1ms,
              click => b_click, ok => b_ok, err => b_err, alarm => alarm, buzzer => buzzer);

  led <= (not leds_i) when LED_ACTIVE_LOW else leds_i;
end architecture;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Moore FSM sequence detector for '1101' with latching final state S4 and async RESET.
entity MooreFSM_tb is
end entity MooreFSM_tb;

architecture TB of MooreFSM_tb is
    signal t_I      : std_logic := '0';
    signal t_CLK    : std_logic := '0';
    signal t_RESET  : std_logic := '0';
    signal t_O      : std_logic;
    signal stop_sim : boolean := false;
begin
    uut: entity work.MooreFSM(BEHAVIOR)
        port map (
            I     => t_I,
            CLK   => t_CLK,
            RESET => t_RESET,
            O     => t_O
        );

    -- Clock generator (period = 100 ns, rising edges at 50, 150, 250 ns...)
    t_CLK <= not t_CLK after 50 ns when not stop_sim else '0';

    test: process
    begin
        -- 1. Initial asynchronous RESET -> S0, O = '0'
        t_RESET <= '1';
        wait for 30 ns;
        t_RESET <= '0';

        -- 2. Self-loop in S0 (I = '0'): S0 -> S0
        t_I <= '0';
        wait for 100 ns;

        -- 3. Abort from S1 ('10'): S0 -> S1 -> S0
        t_I <= '1'; wait for 100 ns; -- S0 -> S1
        t_I <= '0'; wait for 100 ns; -- S1 -> S0

        -- 4. Self-loop in S2 and abort from S3 ('11100'): S0 -> S1 -> S2 -> S2 -> S3 -> S0
        t_I <= '1'; wait for 100 ns; -- S0 -> S1
        t_I <= '1'; wait for 100 ns; -- S1 -> S2
        t_I <= '1'; wait for 100 ns; -- S2 -> S2
        t_I <= '0'; wait for 100 ns; -- S2 -> S3
        t_I <= '0'; wait for 100 ns; -- S3 -> S0

        -- 5. Mid-sequence asynchronous RESET check ('11' then RESET before rising edge)
        t_I <= '1'; wait for 100 ns; -- S0 -> S1
        t_I <= '1'; wait for 60 ns;  -- S1 -> S2 at rising edge
        t_RESET <= '1'; wait for 20 ns; -- Async drop back to S0
        t_RESET <= '0'; wait for 20 ns;

        -- 6. Valid sequence '1101': S0 -> S1 -> S2 -> S3 -> S4
        -- Note: in Moore, O goes '1' only after rising edge enters S4
        t_I <= '1'; wait for 100 ns; -- S0 -> S1
        t_I <= '1'; wait for 100 ns; -- S1 -> S2
        t_I <= '0'; wait for 100 ns; -- S2 -> S3
        t_I <= '1'; wait for 100 ns; -- S3 -> S4 (O = '1' after clock edge)

        -- 7. Latch verification in S4 (both I = '0' and I = '1' keep STATE = S4, O = '1')
        t_I <= '0'; wait for 100 ns; -- S4 -> S4
        t_I <= '1'; wait for 100 ns; -- S4 -> S4

        -- 8. Asynchronous RESET to unlock S4 -> S0, O = '0'
        t_RESET <= '1';
        wait for 40 ns;
        t_RESET <= '0';
        wait for 60 ns;

        stop_sim <= true;
        wait;
    end process;
end architecture TB;
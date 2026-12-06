library ieee;
use ieee.std_logic_1164.all;
-- Edge-triggered JK flip-flop with gated inputs, active LOW preset and clear.
entity CI7470_tb is
end entity CI7470_tb;

architecture TB of CI7470_tb is
    signal t_PRESET : std_logic := '1';
    signal t_CLEAR  : std_logic := '1';
    signal t_CLK    : std_logic := '0';
    signal t_J1, t_J2, t_K1, t_K2 : std_logic := '0';
    signal t_nJ, t_nK             : std_logic := '0';
    signal t_Q, t_nQ              : std_logic;
    signal stop_sim               : boolean := false;
begin
    uut: entity work.CI7470(BEHAVIOR)
        port map (
            PRESET => t_PRESET,
            CLEAR  => t_CLEAR,
            CLK    => t_CLK,
            J1     => t_J1,
            J2     => t_J2,
            K1     => t_K1,
            K2     => t_K2,
            nJ     => t_nJ,
            nK     => t_nK,
            Q      => t_Q,
            nQ     => t_nQ
        );

    -- Clock generator (period = 100 ns)
    t_CLK <= not t_CLK after 50 ns when not stop_sim else '0';

    test: process
    begin
        -- Asynchronous PRESET (active LOW) -> Q = '1'
        t_PRESET <= '0'; t_CLEAR <= '1';
        wait for 60 ns;

        -- Asynchronous CLEAR (active LOW) -> Q = '0'
        t_PRESET <= '1'; t_CLEAR <= '0';
        wait for 60 ns;

        -- Release asynchronous controls
        t_CLEAR <= '1';
        wait until falling_edge(t_CLK);

        -- Set (int_J = '1', int_K = '0') -> Q = '1'
        t_J1 <= '1'; t_J2 <= '1'; t_nJ <= '0';
        t_K1 <= '0'; t_K2 <= '0'; t_nK <= '0';
        wait for 100 ns;

        -- Hold (int_J = '0', int_K = '0') -> Q remains '1'
        t_J1 <= '0'; t_J2 <= '0';
        wait for 100 ns;

        -- Reset (int_J = '0', int_K = '1') -> Q = '0'
        t_K1 <= '1'; t_K2 <= '1'; t_nK <= '0';
        wait for 100 ns;

        -- Toggle twice (int_J = '1', int_K = '1') -> Q goes '1' then '0'
        t_J1 <= '1'; t_J2 <= '1'; t_nJ <= '0';
        wait for 200 ns;

        -- Gated input check (nJ = '1' blocks J, nK = '1' blocks K) -> Hold
        t_nJ <= '1'; t_nK <= '1';
        wait for 100 ns;

        stop_sim <= true;
        wait;
    end process;
end architecture TB;
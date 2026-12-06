library ieee;
use ieee.std_logic_1164.all;
-- Dual D-type positive-edge-triggered flip-flops with active LOW preset and clear.
entity CI7474_tb is
end entity CI7474_tb;

architecture TB of CI7474_tb is
    signal t_CLEAR1, t_PRESET1, t_CLK1, t_D1 : std_logic := '1';
    signal t_Q1, t_nQ1                       : std_logic;
    signal t_CLEAR2, t_PRESET2, t_CLK2, t_D2 : std_logic := '1';
    signal t_Q2, t_nQ2                       : std_logic;
    signal stop_sim                          : boolean := false;
begin
    uut: entity work.CI7474(BEHAVIOR)
        port map (
            CLEAR1  => t_CLEAR1,
            PRESET1 => t_PRESET1,
            CLK1    => t_CLK1,
            D1      => t_D1,
            Q1      => t_Q1,
            nQ1     => t_nQ1,
            CLEAR2  => t_CLEAR2,
            PRESET2 => t_PRESET2,
            CLK2    => t_CLK2,
            D2      => t_D2,
            Q2      => t_Q2,
            nQ2     => t_nQ2
        );

    -- Clock generators (period = 100 ns)
    t_CLK1 <= not t_CLK1 after 50 ns when not stop_sim else '0';
    t_CLK2 <= not t_CLK2 after 50 ns when not stop_sim else '0';

    test: process
    begin
        t_CLK1 <= '0'; t_CLK2 <= '0';
        t_D1   <= '0'; t_D2   <= '0';

        -- Asynchronous PRESET on FF1, CLEAR on FF2 -> Q1 = '1', Q2 = '0'
        t_PRESET1 <= '0'; t_CLEAR1 <= '1';
        t_PRESET2 <= '1'; t_CLEAR2 <= '0';
        wait for 60 ns;

        -- Swap: CLEAR on FF1, PRESET on FF2 -> Q1 = '0', Q2 = '1'
        t_PRESET1 <= '1'; t_CLEAR1 <= '0';
        t_PRESET2 <= '0'; t_CLEAR2 <= '1';
        wait for 60 ns;

        -- Release preset/clear and test synchronous D capture
        t_CLEAR1 <= '1'; t_PRESET2 <= '1';
        wait until falling_edge(t_CLK1);

        -- Capture D1 = '1', D2 = '0' on next rising edge
        t_D1 <= '1'; t_D2 <= '0';
        wait for 100 ns;

        -- Capture D1 = '0', D2 = '1' on next rising edge
        t_D1 <= '0'; t_D2 <= '1';
        wait for 100 ns;

        stop_sim <= true;
        wait;
    end process;
end architecture TB;
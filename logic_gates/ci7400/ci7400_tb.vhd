library ieee;
use ieee.std_logic_1164.all;
-- Quadruple 2-input NAND gates
entity CI7400_tb is 
end entity CI7400_tb;

architecture TB of CI7400_tb is 
    signal t_I1, t_I2, t_I3, t_I4, t_I5, t_I6, t_I7, t_I8, t_O1, t_O2, t_O3, t_O4: std_logic; 
begin
    uut: entity work.CI7400(BEHAVIOR) -- uut stand for 'unit under test'
    port map(
        I1 => t_I1, I2 => t_I2,
        I3 => t_I3, I4 => t_I4,
        I5 => t_I5, I6 => t_I6,
        I7 => t_I7, I8 => t_I8,
        O1 => t_O1, O2 => t_O2,
        O3 => t_O3, O4 => t_O4
    );

    test: process
    begin
        -- Case 1 (0 - 100 ns): (0, 0) -> o1..o4 = '1'
        t_I1 <= '0'; t_I2 <= '0';
        t_I3 <= '0'; t_I4 <= '0';
        t_I5 <= '0'; t_I6 <= '0';
        t_I7 <= '0'; t_I8 <= '0';
        wait for 100 ns;

        -- Case 2 (100 - 200 ns): (0, 1) -> o1..o4 = '1'
        t_I1 <= '0'; t_I2 <= '1';
        t_I3 <= '0'; t_I4 <= '1';
        t_I5 <= '0'; t_I6 <= '1';
        t_I7 <= '0'; t_I8 <= '1';
        wait for 100 ns;

        -- Case 3 (200 - 300 ns): (1, 0) -> o1..o4 = '1'
        t_I1 <= '1'; t_I2 <= '0';
        t_I3 <= '1'; t_I4 <= '0';
        t_I5 <= '1'; t_I6 <= '0';
        t_I7 <= '1'; t_I8 <= '0';
        wait for 100 ns;

        -- Case 4 (300 - 400 ns): (1, 1) -> o1..o4 = '0'
        t_I1 <= '1'; t_I2 <= '1';
        t_I3 <= '1'; t_I4 <= '1';
        t_I5 <= '1'; t_I6 <= '1';
        t_I7 <= '1'; t_I8 <= '1';
        wait for 100 ns;

        wait;
    end process;
end architecture TB;
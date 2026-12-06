library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Dual 4-input NAND gates
entity CI7420_tb is 
end entity CI7420_tb;

architecture TB of CI7420_tb is 
    signal t_I1, t_I2, t_I3, t_I4, t_I5, t_I6, t_I7, t_I8, t_O1, t_O2: std_logic;
begin
    uut: entity work.CI7420(BEHAVIOR)
    port map(
        I1 => t_I1, I2 => t_I2,
        I3 => t_I3, I4 => t_I4,
        I5 => t_I5, I6 => t_I6,
        I7 => t_I7, I8 => t_I8,
        O1 => t_O1, O2 => t_O2
    );

    test: process
        variable vec: std_logic_vector(3 downto 0);
    begin
        for i in 0 to 15 loop
            vec := std_logic_vector(to_unsigned(i,4));
                t_I1 <= vec(0); t_I2 <= vec(1); t_I3 <= vec(2); t_I4 <= vec(3);
                t_I5 <= vec(0); t_I6 <= vec(1); t_I7 <= vec(2); t_I8 <= vec(3);
                wait for 100 ns;
        end loop;
        wait;
    end process;
end architecture TB;
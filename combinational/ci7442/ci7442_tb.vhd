library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- 4x10 decoder. Outputs active LOW.
entity CI7442_tb is
end entity CI7442_tb;

architecture TB of CI7442_tb is
    signal t_I : std_logic_vector(3 downto 0) := "0000";
    signal t_O : std_logic_vector(9 downto 0);
begin
    uut: entity work.CI7442(BEHAVIOR)
        port map (
            I => t_I,
            O => t_O
        );

    test: process
    begin
        for i in 0 to 15 loop
            t_I <= std_logic_vector(to_unsigned(i, 4));
            wait for 100 ns;
        end loop;

        wait;
    end process;
end architecture TB;
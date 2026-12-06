library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- 3 x 8 Decoder
entity CI74138_tb is
end entity CI74138_tb;

architecture TB of CI74138_tb is
    signal t_EN : std_logic_vector(2 downto 0) := (others => '0');
    signal t_I  : std_logic_vector(2 downto 0) := (others => '0');
    signal t_O  : std_logic_vector(7 downto 0);                      -- Active LOW outputs
begin
    uut: entity work.CI74138(BEHAVIOR)
        port map (
            EN => t_EN,
            I  => t_I,
            O  => t_O
        );

    test: process
    begin
        -- 1. Disabled test (EN /= "100"): Output should go "11111111" (FF)
        t_EN <= "000";
        t_I  <= "010";
        wait for 100 ns;

        t_EN <= "110";
        t_I  <= "101";
        wait for 100 ns;

        -- 2. Enabled test (EN = "100"): goes from I = 000 (0) to 111 (7)
        t_EN <= "100";
        for i in 0 to 7 loop
            t_I <= std_logic_vector(to_unsigned(i, 3));
            wait for 100 ns;
        end loop;

        wait;
    end process;
end architecture TB;
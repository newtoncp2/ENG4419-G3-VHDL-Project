library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- 3x8 Priority encoder 
entity CI74148_tb is
end entity CI74148_tb;

architecture TB of CI74148_tb is
    signal t_EN : std_logic := '1';
    signal t_I  : std_logic_vector(7 downto 0) := "11111111"; -- Outputs active LOW
    signal t_O  : std_logic_vector(2 downto 0);
    signal t_GS : std_logic;
    signal t_EO : std_logic;
begin
    uut: entity work.CI74148(BEHAVIOR)
        port map (
            EN => t_EN,
            I  => t_I,
            O  => t_O,
            GS => t_GS,
            EO => t_EO
        );

    test: process
    begin
        -- Disabled (EN = '1'): O = "111", GS = '1', EO = '1'
        t_EN <= '1';
        t_I  <= "00000000";
        wait for 100 ns;

        -- Enabled (EN = '0') with no active input: O = "111", GS = '1', EO = '0'
        t_EN <= '0';
        t_I  <= "11111111";
        wait for 100 ns;

        -- Priority test (I(0) up to I(7) asserted cumulatively -> O goes "111" down to "000")
        t_I <= "11111110"; wait for 100 ns; -- I(0) active -> O = "111"
        t_I <= "11111100"; wait for 100 ns; -- I(1) overrides I(0) -> O = "110"
        t_I <= "11111000"; wait for 100 ns; -- I(2) overrides lower -> O = "101"
        t_I <= "11110000"; wait for 100 ns; -- I(3) overrides lower -> O = "100"
        t_I <= "11100000"; wait for 100 ns; -- I(4) overrides lower -> O = "011"
        t_I <= "11000000"; wait for 100 ns; -- I(5) overrides lower -> O = "010"
        t_I <= "10000000"; wait for 100 ns; -- I(6) overrides lower -> O = "001"
        t_I <= "00000000"; wait for 100 ns; -- I(7) overrides all   -> O = "000"

        wait;
    end process;
end architecture TB;
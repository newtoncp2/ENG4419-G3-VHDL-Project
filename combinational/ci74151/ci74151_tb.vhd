library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- 8x1 multiplexer. Enable active LOW.
entity CI74151_tb is
end entity CI74151_tb;

architecture TB of CI74151_tb is
    signal t_SEL : std_logic_vector(2 downto 0) := "000";
    signal t_EN  : std_logic := '1';
    signal t_I   : std_logic_vector(7 downto 0) := "00000000";
    signal t_Y   : std_logic;
    signal t_nY  : std_logic;
begin
    uut: entity work.CI74151(BEHAVIOR)
        port map (
            SEL => t_SEL,
            EN  => t_EN,
            I   => t_I,
            Y   => t_Y,
            nY  => t_nY
        );

    test: process
    begin
        -- Disabled (EN = '1'): Y = '0', nY = '1' regardless of inputs
        t_EN  <= '1';
        t_I   <= "11111111";
        t_SEL <= "011";
        wait for 100 ns;

        -- Enabled (EN = '0'): sweep SEL 0..7 with alternating pattern "10101010"
        t_EN <= '0';
        t_I  <= "10101010";
        for i in 0 to 7 loop
            t_SEL <= std_logic_vector(to_unsigned(i, 3));
            wait for 100 ns;
        end loop;

        -- Enabled (EN = '0'): sweep SEL 0..7 with inverted pattern "01010101"
        t_I <= "01010101";
        for i in 0 to 7 loop
            t_SEL <= std_logic_vector(to_unsigned(i, 3));
            wait for 100 ns;
        end loop;

        wait;
    end process;
end architecture TB;
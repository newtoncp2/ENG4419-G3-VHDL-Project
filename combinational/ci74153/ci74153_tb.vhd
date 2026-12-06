library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Dual 4x1 multiplexer. Enables active LOW.
entity CI74153_tb is
end entity CI74153_tb;

architecture TB of CI74153_tb is
    signal t_SEL : std_logic_vector(1 downto 0) := "00";
    signal t_EN1 : std_logic := '1';
    signal t_EN2 : std_logic := '1';
    signal t_I1  : std_logic_vector(3 downto 0) := "0000";
    signal t_I2  : std_logic_vector(3 downto 0) := "0000";
    signal t_Y1  : std_logic;
    signal t_Y2  : std_logic;
begin
    uut: entity work.CI74153(BEHAVIOR)
        port map (
            SEL => t_SEL,
            EN1 => t_EN1,
            EN2 => t_EN2,
            I1  => t_I1,
            I2  => t_I2,
            Y1  => t_Y1,
            Y2  => t_Y2
        );

    test: process
    begin
        -- Both disabled: Y1 = '0', Y2 = '0'
        t_EN1 <= '1'; t_EN2 <= '1';
        t_I1  <= "1111"; t_I2 <= "1111";
        t_SEL <= "10";
        wait for 100 ns;

        -- Independent enables check
        t_EN1 <= '0'; t_EN2 <= '1'; -- Only MUX1 enabled -> Y1 = '1', Y2 = '0'
        wait for 100 ns;

        t_EN1 <= '1'; t_EN2 <= '0'; -- Only MUX2 enabled -> Y1 = '0', Y2 = '1'
        wait for 100 ns;

        -- Both enabled: complementary patterns across SEL 0..3
        t_EN1 <= '0'; t_EN2 <= '0';
        t_I1  <= "1010";
        t_I2  <= "0101";
        for i in 0 to 3 loop
            t_SEL <= std_logic_vector(to_unsigned(i, 2));
            wait for 100 ns;
        end loop;

        -- Both enabled: inverted patterns across SEL 0..3
        t_I1 <= "0101";
        t_I2 <= "1010";
        for i in 0 to 3 loop
            t_SEL <= std_logic_vector(to_unsigned(i, 2));
            wait for 100 ns;
        end loop;

        wait;
    end process;
end architecture TB;
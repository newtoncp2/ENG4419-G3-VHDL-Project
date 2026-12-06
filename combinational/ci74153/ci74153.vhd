library ieee;
use ieee.std_logic_1164.all;
-- Dual 4x1 multiplexer
entity CI74153 is 
    port(
        SEL: IN std_logic_vector(1 downto 0); -- Selection vector (selects BOTH multiplexers outputs)
        EN1: IN std_logic; -- Active LOW enable for MUX1
        EN2: IN std_logic; -- Active LOW enable for MUX2
        I1: IN std_logic_vector(3 downto 0); -- Input vector for MUX1
        I2: IN std_logic_vector(3 downto 0); -- Input vector for MUX2
        Y1: OUT std_logic; -- Output for MUX1
        Y2: OUT std_logic -- Output for MUX2
    );
end entity CI74153;

architecture BEHAVIOR of CI74153 is 
begin
    with EN1 & SEL select
        Y1 <= I1(0) when "000",
        I1(1) when "001",
        I1(2) when "010",
        I1(3) when "011",
        '0' when others;

    with EN2 & SEL select
        Y2 <= I2(0) when "000",
        I2(1) when "001",
        I2(2) when "010",
        I2(3) when "011",
        '0' when others;
end architecture BEHAVIOR;
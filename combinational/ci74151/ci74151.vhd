library ieee;
use ieee.std_logic_1164.all;
-- 8 x 1 multiplexer
entity CI74151 is 
    port(
        SEL: IN std_logic_vector(2 downto 0); -- Selection vector 
        EN: IN std_logic;                     -- Active LOW enable
        I: IN std_logic_vector(7 downto 0);   -- Input vector
        Y: OUT std_logic;                     -- Output
        nY: OUT std_logic                     -- NOT(Output)
    );
end entity CI74151;

architecture BEHAVIOR of CI74151 is 
    signal y_int: std_logic;
begin
    with EN & SEL select
        y_int <= I(0) when "0000",
        I(1) when "0001",
        I(2) when "0010",
        I(3) when "0011",
        I(4) when "0100",
        I(5) when "0101",
        I(6) when "0110",
        I(7) when "0111",
        '0' when others;
    Y <= y_int;
    nY <= not(y_int);
end architecture BEHAVIOR;
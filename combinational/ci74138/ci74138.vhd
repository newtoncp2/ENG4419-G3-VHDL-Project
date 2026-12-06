library ieee;
use ieee.std_logic_1164.all;
-- Decoder 3 bits input - 8 outputs
entity CI74138 is 
    port(
        EN: IN std_logic_vector(2 downto 0); -- Active LOW enable
        I: IN std_logic_vector(2 downto 0);  -- Input vector
        O: OUT std_logic_vector(7 downto 0)  -- Output vector
    );
end entity CI74138;

architecture BEHAVIOR of CI74138 is 
begin
    with EN & I select
    O <= "11111110" when "001000",
    "11111101" when "001001",
    "11111011" when "001010",
    "11110111" when "001011",
    "11101111" when "001100",
    "11011111" when "001101",
    "10111111" when "001110",
    "01111111" when "001111",
    "11111111" when others;   -- Enable on HIGH falls here 
end architecture BEHAVIOR;
library ieee;
use ieee.std_logic_1164.all;
-- Decoder 4 bits input - 10 outputs
entity CI7442 is
    port(
        I: IN std_logic_vector(3 downto 0); -- Input vector 
        O: OUT std_logic_vector(9 downto 0) -- Active LOW output vector 
    );
end entity CI7442;

architecture BEHAVIOR of CI7442 is
begin
    with I select
    O <= "1111111110" when "0000",
    "1111111101" when "0001",
    "1111111011" when "0010",
    "1111110111" when "0011",
    "1111101111" when "0100",
    "1111011111" when "0101",
    "1110111111" when "0110",
    "1101111111" when "0111",
    "1011111111" when "1000",
    "0111111111" when "1001",
    "1111111111" when others; -- Invalid entries (10 - 15) falls here
end architecture BEHAVIOR;
library ieee;
use ieee.std_logic_1164.all;
-- Priority encoder 8 inputs - 3 bits output
entity CI74148 is 
    port(
        EN:  IN std_logic; -- active LOW enable
        I:   IN std_logic_vector(7 downto 0); -- Input vector
        O:  OUT std_logic_vector(2 downto 0); -- Output vector
        GS: OUT std_logic; -- Outputs active LOW whenever there is any input LOW
        EO: OUT std_logic  -- Outputs active LOW when all inputs are HIGH
    );
end entity CI74148;

architecture BEHAVIOR of CI74148 is  
begin
    O <= "111" when EN = '1' else 
        "000" when I(7) = '0' else
        "001" when I(6) = '0' else
        "010" when I(5) = '0' else
        "011" when I(4) = '0' else
        "100" when I(3) = '0' else   
        "101" when I(2) = '0' else
        "110" when I(1) = '0' else
        "111";
    EO <= '0' when EN = '0' and I = "11111111" else
        '1';
    GS <= '1' when EN = '1' else
        '1' when I = "11111111" else
        '0';
end architecture BEHAVIOR;
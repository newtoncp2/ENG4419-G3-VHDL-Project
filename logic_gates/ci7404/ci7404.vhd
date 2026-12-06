library IEEE;
use IEEE.std_logic_1164.all;
-- Six inversors
entity CI7404 is
    port(
        I1, I2, I3, I4, I5, I6: IN std_logic;
        O1, O2, O3, O4, O5, O6: OUT std_logic
    );
end entity CI7404;

architecture BEHAVIOR of CI7404 is
begin    
    O1 <= not(I1);
    O2 <= not(I2);
    O3 <= not(I3);
    O4 <= not(I4);
    O5 <= not(I5);
    O6 <= not(I6);
end architecture BEHAVIOR;
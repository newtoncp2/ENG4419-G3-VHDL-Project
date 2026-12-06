library ieee;
use ieee.std_logic_1164.all;
-- Quadruple 2-input NAND gates
entity CI7400 is 
    port(
        I1, I2: IN  std_logic;
        O1:     OUT std_logic;
        I3, I4: IN  std_logic;
        O2:     OUT std_logic;
        I5, I6: IN  std_logic;
        O3:     OUT std_logic;
        I7, I8: IN  std_logic;
        O4:     OUT std_logic
    );
end entity CI7400;

architecture BEHAVIOR of CI7400 is
begin 
    O1 <= not(I1 and I2);
    O2 <= not(I3 and I4);
    O3 <= not(I5 and I6);
    O4 <= not(I7 and I8);
end architecture BEHAVIOR;
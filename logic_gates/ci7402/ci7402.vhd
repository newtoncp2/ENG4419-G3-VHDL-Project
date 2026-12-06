library ieee;
use ieee.std_logic_1164.all;
-- Quad 2-input NOR gates
entity CI7402 is 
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
end entity CI7402;

architecture BEHAVIOR of CI7402 is
begin 
    O1 <= not(I1 or I2);
    O2 <= not(I3 or I4);
    O3 <= not(I5 or I6);
    O4 <= not(I7 or I8);
end architecture BEHAVIOR;
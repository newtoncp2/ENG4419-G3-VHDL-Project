library IEEE;
use IEEE.std_logic_1164.all;
-- Three 3-input NOR gates
entity CI7427 is
    port(
        I1, I2, I3: IN std_logic;
        O1: OUT std_logic;
        I4, I5, I6: IN std_logic;
        O2: OUT std_logic;
        I7, I8, I9: IN std_logic;
        O3: OUT std_logic
        );
end entity CI7427;

architecture BEHAVIOR of CI7427 is
begin
    O1 <= not(I1 OR I2 OR I3);
    O2 <= not(I4 OR I5 OR I6);
    O3 <= not(I7 OR I8 OR I9);
end architecture BEHAVIOR;
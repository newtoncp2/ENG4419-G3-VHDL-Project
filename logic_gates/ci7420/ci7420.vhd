library IEEE;
use IEEE.std_logic_1164.all;
-- Dual 4-input NAND gates
entity CI7420 is 
    port(
        I1, I2, I3, I4: IN std_logic;
        O1: OUT std_logic;
        I5, I6, I7, I8: IN std_logic;
        O2: OUT std_logic
    );
end entity CI7420;

architecture BEHAVIOR of CI7420 is
begin
    O1 <= not(I1 and I2 and I3 and I4);
    O2 <= not(I5 and I6 and I7 and I8);
end architecture BEHAVIOR;
    
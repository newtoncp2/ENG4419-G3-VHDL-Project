library ieee;
use ieee.std_logic_1164.all;
-- Quad 2-input XOR gates
entity CI7486 is
    port(
        I1, I2: IN std_logic;
        O1: OUT std_logic;
        I3, I4: IN std_logic;
        O2: OUT std_logic;
        I5, I6: IN std_logic;
        O3: OUT std_logic;
        I7, I8: IN std_logic;
        O4: OUT std_logic
    );
end entity CI7486;

architecture BEHAVIOR of CI7486 is
begin
    O1 <= I1 xor I2;
    O2 <= I3 xor I4;
    O3 <= I5 xor I6;
    O4 <= I7 xor I8;
end architecture BEHAVIOR;
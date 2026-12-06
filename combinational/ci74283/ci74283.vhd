library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- 4 bits adder with carry in and carry out
entity CI74283 is 
    port(
        A: IN std_logic_vector(3 downto 0);    -- First input vector
        B: IN std_logic_vector(3 downto 0);    -- Second input vector
        SUM: OUT std_logic_vector(3 downto 0); -- Sum output vector
        CIN: IN std_logic;                     -- Carry in input
        COUT: OUT std_logic                    -- Carry out output
    );
end entity CI74283;

architecture BEHAVIOR of CI74283 is
    /* 
    Creates unsigned signal for retain SUM value. It has an extra 'bit'
    for calculating Carry Out value
    */
    signal temp_sum: unsigned(4 downto 0);
begin
    temp_sum <= unsigned('0' & A) + unsigned('0' & B) + CIN; -- Sums both inputs considering CIN value
    SUM <= std_logic_vector(temp_sum(3 downto 0)); -- Converts unsigned type into std_logic_vector and takes only the least significative bits

    COUT <= (temp_sum(4)); -- Takes carry out value from unsigned type
end architecture;
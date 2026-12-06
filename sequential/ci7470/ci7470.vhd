library ieee;
use ieee.std_logic_1164.all;

entity CI7470 is 
    port(
        PRESET: IN std_logic; -- Assynchronous active LOW preset
        CLEAR: IN std_logic;  -- Assynchronous active LOW clear
        CLK: IN std_logic;    -- Clock input
        J1, J2, K1, K2, nJ, nK: IN std_logic;
        /* 
        The 'logic J' and 'logic K' for the usual JK truth table 
        are: J = J1 and J2 and not(nJ)
             K = K1 and K2 and not(nJ)
        chip has this entries to allow combination logic on its usage without
        the need of an external AND IC.
        */
        Q, nQ: OUT std_logic -- Output and not(Output)
    );
end entity CI7470;

architecture BEHAVIOR of CI7470 is 
    signal temp_q: std_logic := '0';
    signal int_J: std_logic;
    signal int_K: std_logic;
begin
    int_J <= J1 and J2 and not(nJ);
    int_K <= K1 and K2 and not(nK);

    jk_ff: process(CLEAR, PRESET, CLK)
    begin
        if PRESET = '0' then
            temp_q <= '1';
        elsif CLEAR = '0' then
            temp_q <= '0';
        elsif rising_edge(CLK) then
            if int_J = '0' and int_K = '0' then
                temp_q <= temp_q;
            elsif int_J = '0' and int_K = '1' then
                temp_q <= '0';
            elsif int_J = '1' and int_K = '0' then 
                temp_q <= '1';
            elsif int_J = '1' and int_K = '1' then
                temp_q <= not(temp_q);            
            end if;
        end if;
    end process;

    Q  <= temp_q;
    nQ <= not(temp_q);
end architecture BEHAVIOR;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MooreFSM is 
    port(
        I: IN std_logic;     -- 1 bit input
        CLK: IN std_logic;   -- clock input
        RESET: IN std_logic; -- assynchronous reset signal
        O: OUT std_logic     -- output (1 if '1101' is read. 0 otherwise)
    );
end entity MooreFSM;

architecture BEHAVIOR of MooreFSM is 
    type FSM_type is (S0, S1, S2, S3, S4);  
    signal STATE: FSM_type := S0;
begin
    transition: process(CLK, RESET)
    begin
        if RESET = '1' then
            state <= S0;
        elsif rising_edge(CLK) then 
            if STATE = S0 then
                if I = '1' then 
                    STATE <= S1;
                else 
                    STATE <= S0;
                end if;        
            
            elsif STATE = S1 then
                if I = '1' then 
                    STATE <= S2;
                else 
                    STATE <= S0;
                end if;
                
            elsif STATE = S2 then
                if I = '0' then 
                    STATE <= S3;
                else 
                    STATE <= S2;
                end if;

            elsif STATE = S3 then
                if I = '1' then 
                    STATE <= S4;
                else 
                    STATE <= S0;
                end if;

            elsif STATE = S4 then
                STATE <= S4;
            end if;
        end if;
    end process;
    with STATE select
            O <= '1' when S4,
            '0' when others; 
end architecture BEHAVIOR;
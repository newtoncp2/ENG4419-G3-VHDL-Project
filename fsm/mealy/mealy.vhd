library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MealyFSM is 
    port(
        I: IN std_logic;     -- 1 bit input
        CLK: IN std_logic;   -- clock input
        RESET: IN std_logic; -- assynchronous reset signal
        O: OUT std_logic     -- output (1 if '1101' is read. 0 otherwise) 
        );    
end entity MealyFSM;

architecture BEHAVIOR of MealyFSM is
    type FSM_type is (S0, S1, S2, S3, S4);
    signal state : FSM_type := S0;
begin
    transition: process(CLK, RESET)
    begin
        if RESET = '1' then
            state <= S0;
        elsif rising_edge(CLK) then
            if state = S0 then
                if I = '1' then
                    state <= S1;
                else
                    state <= S0;
                end if;

            elsif state = S1 then
                if I = '1' then
                    state <= S2;
                else
                    state <= S0;
                end if;

            elsif state = S2 then
                if I = '0' then
                    state <= S3;
                else
                    state <= S2;
                end if;

            elsif state = S3 then
                if I = '1' then
                    state <= S4;
                else
                    state <= S0;
                end if;

            elsif state = S4 then
                state <= S4; -- estado de trava
            end if;
        end if;
    end process;

    O <= '1' when ((state = S3 and I = '1') or state = S4) else '0';
end architecture BEHAVIOR;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Up/Down 4 bits DECADE counter
entity CI74192 is 
    port(
        D: IN std_logic_vector(3 downto 0);
        CLEAR: IN std_logic; -- active HIGH assynchronous clear
        nLOAD: IN std_logic; -- Loads input I when active LOW
        UP: IN std_logic; -- CLK input for counting up
        DOWN: IN std_logic; -- CLK input for counting down
        Q: OUT std_logic_vector(3 downto 0);
        BO: OUT std_logic; -- active LOW when Q is "0000" and DOWN = '0'
        CO: OUT std_logic -- active LOW when Q is "1001" and UP = '0'
    );
end entity CI74192;

architecture BEHAVIOR of CI74192 is
    signal count: unsigned(3 downto 0):= "0000";
begin
    counter: process(UP, DOWN, CLEAR, nLOAD, D)
    begin
        if CLEAR = '1' then
            count <= "0000";
        elsif nLOAD = '0' then 
            count <= unsigned(D);
        elsif rising_edge(UP) then
            if DOWN = '1' then  
                if count = "1001" then 
                    count <= "0000"; 
                else
                    count <= count + 1;
                end if;
            end if;
        elsif rising_edge(DOWN) then 
            if UP = '1' then         
                if count = "0000" then 
                    count <= "1001"; 
                else
                    count <=count - 1;
                end if;
            end if;
        end if;
    end process;

    BO <= '0' when count = "0000" and DOWN = '0'
    else '1';

    CO <= '0' when count = "1001" and UP = '0'
    else '1';

    Q <= std_logic_vector(count);
end architecture BEHAVIOR;
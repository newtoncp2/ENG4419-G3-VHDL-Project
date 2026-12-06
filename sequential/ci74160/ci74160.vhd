library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Synchronous 4 bit DECADE counter
entity CI74160 is 
    port(
        ENP, ENT: IN std_logic; 
        /*
        Active HIGH enable pins. Enabling is evaluated
        with ENP and ENT. ENT also enables RCO functioning 
        */
        CLK: IN std_logic; -- Clock pulse
        nLOAD: IN std_logic; -- In active LOW, loads I pins into output synchronously
        CLEAR: IN std_logic; -- Active LOW assynchronous clear
        I: IN std_logic_vector (3 downto 0); -- Parallel load;
        O: OUT std_logic_vector(3 downto 0); -- Counter output;
        RCO: OUT std_logic -- Ripple Carry Out. High when OUTPUT is "1001" enabling cascating
    );
end entity CI74160;

architecture BEHAVIOR of CI74160 is 
    signal EN: std_logic; -- To simplify 'enable' logic 
    signal count: unsigned(3 downto 0):= "0000"; -- To allow math operations on OUTPUT evaluation
begin
    EN <= ENP and ENT;
    counter: process(CLK, CLEAR)
    begin
        if CLEAR = '0' then 
            count <= "0000";
        elsif rising_edge(CLK) then
            if nLOAD = '0' then
                count <= unsigned(I);
            elsif EN = '1' then
                if count = "1001" then 
                    count <= "0000";
                else count <= count + 1;
                end if;
            end if; 
        end if;
    end process;

    RCO <= '1' when (count = "1001" and ENT = '1')
    else '0';
    O <= std_logic_vector(count);
end architecture BEHAVIOR;
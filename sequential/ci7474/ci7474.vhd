library ieee;
use ieee.std_logic_1164.all;

entity CI7474 is 
    port(
        CLEAR1:  IN std_logic; -- Active LOW assynchronous clear for FlipFlop 1
        PRESET1: IN std_logic; -- Active LOW assynchronous preset for FlipFlop 1
        CLK1: IN std_logic;    -- Clock input for FlipFlop 1
        D1: IN std_logic;      -- Input for FlipFlop 1
        Q1: OUT std_logic;     -- Output for FlipFlop 1
        nQ1: OUT std_logic;    -- not(Output) for FlipFlop 1

        CLEAR2:  IN std_logic; -- Active LOW assynchronous clear for FlipFlop 2
        PRESET2: IN std_logic; -- Active LOW assynchronous preset for FlipFlop 2
        CLK2: IN std_logic;    -- Clock input for FlipFlop 2
        D2: IN std_logic;      -- Input for FlipFlop 2
        Q2: OUT std_logic;     -- Output for for FlipFlop 2
        nQ2: OUT std_logic     -- not(Output) for FlipFlop 2
    );
end entity CI7474;

architecture BEHAVIOR of CI7474 is 
signal temp_q1: std_logic; 
signal temp_q2: std_logic;

begin
    dff1: process(CLK1, PRESET1, CLEAR1)
    begin
        if PRESET1 = '0' then
            temp_q1 <= '1';
        elsif CLEAR1 = '0' then
            temp_q1 <= '0';
        elsif rising_edge(CLK1) then
            temp_q1 <= D1;
        end if;
    end process;

    dff2: process(CLK2, PRESET2, CLEAR2)
    begin
        if PRESET2 = '0' then
            temp_q2 <= '1';
        elsif CLEAR2 = '0' then
            temp_q2 <= '0';
        elsif rising_edge(CLK2) then
            temp_q2 <= D2;
        end if;
    end process;
    Q1 <= temp_q1;
    nQ1 <= not(temp_q1);

    Q2 <= temp_q2;
    nQ2 <= not(temp_q2);
end architecture BEHAVIOR;
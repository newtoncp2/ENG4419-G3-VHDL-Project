library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Up/Down 4-bit binary counter (0..15) with active HIGH clear and active LOW load.
entity CI74193_tb is
end entity CI74193_tb;

architecture TB of CI74193_tb is
    signal t_D     : std_logic_vector(3 downto 0) := "0000";
    signal t_CLEAR : std_logic := '0';
    signal t_nLOAD : std_logic := '1';
    signal t_UP    : std_logic := '1';
    signal t_DOWN  : std_logic := '1';
    signal t_Q     : std_logic_vector(3 downto 0);
    signal t_BO    : std_logic;
    signal t_CO    : std_logic;
begin
    uut: entity work.CI74193(BEHAVIOR)
        port map (
            D     => t_D,
            CLEAR => t_CLEAR,
            nLOAD => t_nLOAD,
            UP    => t_UP,
            DOWN  => t_DOWN,
            Q     => t_Q,
            BO    => t_BO,
            CO    => t_CO
        );

    test: process
    begin
        -- Asynchronous CLEAR (active HIGH) -> Q = "0000"
        t_CLEAR <= '1';
        wait for 100 ns;
        t_CLEAR <= '0';
        wait for 100 ns;

        -- Asynchronous parallel load: load 14 ("1110")
        t_D     <= "1110";
        t_nLOAD <= '0';
        wait for 100 ns;
        t_nLOAD <= '1';
        wait for 100 ns;

        -- Count UP from 14 -> 15 (CO = '0' while UP = '0') -> 0
        for i in 0 to 1 loop
            t_UP <= '0'; wait for 50 ns;
            t_UP <= '1'; wait for 50 ns;
        end loop;

        -- Count DOWN from 0 (BO = '0' while DOWN = '0') -> 15 -> 14
        for i in 0 to 1 loop
            t_DOWN <= '0'; wait for 50 ns;
            t_DOWN <= '1'; wait for 50 ns;
        end loop;

        wait;
    end process;
end architecture TB;
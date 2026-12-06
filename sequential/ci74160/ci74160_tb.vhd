library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Synchronous 4-bit decade counter (0..9) with asynchronous clear and synchronous load.
entity CI74160_tb is
end entity CI74160_tb;

architecture TB of CI74160_tb is
    signal t_ENP   : std_logic := '0';
    signal t_ENT   : std_logic := '0';
    signal t_CLK   : std_logic := '0';
    signal t_nLOAD : std_logic := '1';
    signal t_CLEAR : std_logic := '1';
    signal t_I     : std_logic_vector(3 downto 0) := "0000";
    signal t_O     : std_logic_vector(3 downto 0);
    signal t_RCO   : std_logic;
    signal stop_sim : boolean := false;
begin
    uut: entity work.CI74160(BEHAVIOR)
        port map (
            ENP   => t_ENP,
            ENT   => t_ENT,
            CLK   => t_CLK,
            nLOAD => t_nLOAD,
            CLEAR => t_CLEAR,
            I     => t_I,
            O     => t_O,
            RCO   => t_RCO
        );

    -- Clock generator (period = 100 ns)
    t_CLK <= not t_CLK after 50 ns when not stop_sim else '0';

    test: process
    begin
        -- Asynchronous CLEAR -> O = "0000"
        t_CLEAR <= '0';
        wait for 60 ns;
        t_CLEAR <= '1';
        wait until falling_edge(t_CLK);

        -- Synchronous parallel load: load 7 ("0111")
        t_nLOAD <= '0';
        t_I     <= "0111";
        wait for 100 ns;
        t_nLOAD <= '1';

        -- Enable counting: 7 -> 8 -> 9 (RCO = '1') -> 0 (RCO = '0') -> 1
        t_ENP <= '1';
        t_ENT <= '1';
        wait for 400 ns;

        -- Inhibit counting via ENP = '0' -> O holds at 1
        t_ENP <= '0';
        wait for 200 ns;

        stop_sim <= true;
        wait;
    end process;
end architecture TB;
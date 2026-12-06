library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- 4 bits adder with carry in and carry out.
entity CI74283_tb is
end entity CI74283_tb;

architecture TB of CI74283_tb is
    signal t_A    : std_logic_vector(3 downto 0) := "0000";
    signal t_B    : std_logic_vector(3 downto 0) := "0000";
    signal t_SUM  : std_logic_vector(3 downto 0);
    signal t_CIN  : std_logic := '0';
    signal t_COUT : std_logic;
begin
    uut: entity work.CI74283(BEHAVIOR)
        port map (
            A    => t_A,
            B    => t_B,
            SUM  => t_SUM,
            CIN  => t_CIN,
            COUT => t_COUT
        );

    test: process
    begin
        -- Case 1: 0 + 0 + 0 = 0 (COUT = '0')
        t_A <= "0000"; t_B <= "0000"; t_CIN <= '0';
        wait for 100 ns;

        -- Case 2: 0 + 0 + 1 = 1 (COUT = '0')
        t_A <= "0000"; t_B <= "0000"; t_CIN <= '1';
        wait for 100 ns;

        -- Case 3: 5 + 3 + 0 = 8 (COUT = '0')
        t_A <= "0101"; t_B <= "0011"; t_CIN <= '0';
        wait for 100 ns;

        -- Case 4: 9 + 6 + 0 = 15 (COUT = '0')
        t_A <= "1001"; t_B <= "0110"; t_CIN <= '0';
        wait for 100 ns;

        -- Case 5: Full carry ripple 15 + 1 + 0 = 16 -> SUM = "0000", COUT = '1'
        t_A <= "1111"; t_B <= "0001"; t_CIN <= '0';
        wait for 100 ns;

        -- Case 6: Full carry ripple via CIN 15 + 0 + 1 = 16 -> SUM = "0000", COUT = '1'
        t_A <= "1111"; t_B <= "0000"; t_CIN <= '1';
        wait for 100 ns;

        -- Case 7: Maximum sum without CIN 15 + 15 + 0 = 30 -> SUM = "1110", COUT = '1'
        t_A <= "1111"; t_B <= "1111"; t_CIN <= '0';
        wait for 100 ns;

        -- Case 8: Maximum overflow 15 + 15 + 1 = 31 -> SUM = "1111", COUT = '1'
        t_A <= "1111"; t_B <= "1111"; t_CIN <= '1';
        wait for 100 ns;

        wait;
    end process;
end architecture TB;
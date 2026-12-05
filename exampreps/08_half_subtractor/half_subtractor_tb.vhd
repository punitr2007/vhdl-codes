library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_subtractor_tb is
end half_subtractor_tb;

architecture Behavioral of half_subtractor_tb is
    signal A, B                       : STD_LOGIC := '0';
    signal DIFF_df, BORR_df           : STD_LOGIC;
    signal DIFF_behav, BORR_behav     : STD_LOGIC;
    signal DIFF_struct, BORR_struct   : STD_LOGIC;
begin
    UUT_DF: entity work.half_subtractor
        port map (A => A, B => B, DIFF => DIFF_df, BORR => BORR_df);

    UUT_BEHAV: entity work.half_subtractor_behav
        port map (A => A, B => B, DIFF => DIFF_behav, BORR => BORR_behav);

    UUT_STRUCT: entity work.half_subtractor_struct
        port map (A => A, B => B, DIFF => DIFF_struct, BORR => BORR_struct);

    stim_proc: process
    begin
        A <= '0'; B <= '0'; wait for 10 ns;
        assert (DIFF_df = '0' and BORR_df = '0' and DIFF_behav = '0' and BORR_behav = '0' and DIFF_struct = '0' and BORR_struct = '0')
            report "Failed 0-0" severity error;

        A <= '0'; B <= '1'; wait for 10 ns;
        assert (DIFF_df = '1' and BORR_df = '1' and DIFF_behav = '1' and BORR_behav = '1' and DIFF_struct = '1' and BORR_struct = '1')
            report "Failed 0-1" severity error;

        A <= '1'; B <= '0'; wait for 10 ns;
        assert (DIFF_df = '1' and BORR_df = '0' and DIFF_behav = '1' and BORR_behav = '0' and DIFF_struct = '1' and BORR_struct = '0')
            report "Failed 1-0" severity error;

        A <= '1'; B <= '1'; wait for 10 ns;
        assert (DIFF_df = '0' and BORR_df = '0' and DIFF_behav = '0' and BORR_behav = '0' and DIFF_struct = '0' and BORR_struct = '0')
            report "Failed 1-1" severity error;

        report "Half Subtractor (Dataflow + Behavioral + Structural) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

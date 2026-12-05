library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_subtractor_4bit_tb is
end adder_subtractor_4bit_tb;

architecture Behavioral of adder_subtractor_4bit_tb is
    signal A, B                    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal M                       : STD_LOGIC := '0';
    signal SUM_struct, SUM_behav, SUM_df   : STD_LOGIC_VECTOR(3 downto 0);
    signal COUT_struct, COUT_behav, COUT_df : STD_LOGIC;
begin
    UUT_STRUCT: entity work.adder_subtractor_4bit
        port map (A => A, B => B, M => M, SUM => SUM_struct, COUT => COUT_struct);

    UUT_BEHAV: entity work.adder_subtractor_4bit_behav
        port map (A => A, B => B, M => M, SUM => SUM_behav, COUT => COUT_behav);

    UUT_DF: entity work.adder_subtractor_4bit_dataflow
        port map (A => A, B => B, M => M, SUM => SUM_df, COUT => COUT_df);

    stim_proc: process
    begin
        -- 5 + 3 = 8 (M=0)
        M <= '0'; A <= "0101"; B <= "0011"; wait for 10 ns;
        assert (SUM_struct = "1000" and COUT_struct = '0') report "5+3 struct failed" severity error;
        assert (SUM_behav  = "1000" and COUT_behav  = '0') report "5+3 behav failed" severity error;
        assert (SUM_df     = "1000" and COUT_df     = '0') report "5+3 dataflow failed" severity error;

        -- 9 + 8 = 17 -> SUM=0001, COUT=1 (M=0)
        M <= '0'; A <= "1001"; B <= "1000"; wait for 10 ns;
        assert (SUM_struct = "0001" and COUT_struct = '1') report "9+8 struct failed" severity error;
        assert (SUM_behav  = "0001" and COUT_behav  = '1') report "9+8 behav failed" severity error;
        assert (SUM_df     = "0001" and COUT_df     = '1') report "9+8 dataflow failed" severity error;

        -- 7 - 3 = 4 -> SUM=0100, COUT=1 (no borrow) (M=1)
        M <= '1'; A <= "0111"; B <= "0011"; wait for 10 ns;
        assert (SUM_struct = "0100" and COUT_struct = '1') report "7-3 struct failed" severity error;
        assert (SUM_behav  = "0100" and COUT_behav  = '1') report "7-3 behav failed" severity error;
        assert (SUM_df     = "0100" and COUT_df     = '1') report "7-3 dataflow failed" severity error;

        -- 3 - 5 = -2 (1110 in 2's comp), COUT=0 (M=1)
        M <= '1'; A <= "0011"; B <= "0101"; wait for 10 ns;
        assert (SUM_struct = "1110" and COUT_struct = '0') report "3-5 struct failed" severity error;
        assert (SUM_behav  = "1110" and COUT_behav  = '0') report "3-5 behav failed" severity error;
        assert (SUM_df     = "1110" and COUT_df     = '0') report "3-5 dataflow failed" severity error;

        report "4-bit Adder/Subtractor (Structural + Behavioral + Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

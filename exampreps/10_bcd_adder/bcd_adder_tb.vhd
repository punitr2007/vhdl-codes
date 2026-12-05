library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_adder_tb is
end bcd_adder_tb;

architecture Behavioral of bcd_adder_tb is
    signal A, B                    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal CIN                     : STD_LOGIC := '0';
    signal SUM_behav, SUM_struct, SUM_df   : STD_LOGIC_VECTOR(3 downto 0);
    signal COUT_behav, COUT_struct, COUT_df : STD_LOGIC;
begin
    UUT_BEHAV: entity work.bcd_adder
        port map (A => A, B => B, CIN => CIN, SUM => SUM_behav, COUT => COUT_behav);

    UUT_STRUCT: entity work.bcd_adder_struct
        port map (A => A, B => B, CIN => CIN, SUM => SUM_struct, COUT => COUT_struct);

    UUT_DATAFLOW: entity work.bcd_adder_dataflow
        port map (A => A, B => B, CIN => CIN, SUM => SUM_df, COUT => COUT_df);

    stim_proc: process
    begin
        -- 4 + 5 + 0 = 9 (COUT=0, SUM=1001)
        A <= "0100"; B <= "0101"; CIN <= '0'; wait for 10 ns;
        assert (COUT_behav = '0' and SUM_behav = "1001" and COUT_struct = '0' and SUM_struct = "1001" and COUT_df = '0' and SUM_df = "1001")
            report "Failed 4+5" severity error;

        -- 7 + 8 + 0 = 15 -> COUT=1, SUM=0101
        A <= "0111"; B <= "1000"; CIN <= '0'; wait for 10 ns;
        assert (COUT_behav = '1' and SUM_behav = "0101" and COUT_struct = '1' and SUM_struct = "0101" and COUT_df = '1' and SUM_df = "0101")
            report "Failed 7+8" severity error;

        -- 9 + 9 + 1 = 19 -> COUT=1, SUM=1001
        A <= "1001"; B <= "1001"; CIN <= '1'; wait for 10 ns;
        assert (COUT_behav = '1' and SUM_behav = "1001" and COUT_struct = '1' and SUM_struct = "1001" and COUT_df = '1' and SUM_df = "1001")
            report "Failed 9+9+1" severity error;

        report "BCD Adder (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

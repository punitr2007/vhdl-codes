library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity full_adder_struct_tb is
end full_adder_struct_tb;

architecture Behavioral of full_adder_struct_tb is
    signal A, B, CIN                : STD_LOGIC := '0';
    signal SUM_struct, COUT_struct  : STD_LOGIC;
    signal SUM_behav, COUT_behav    : STD_LOGIC;
    signal SUM_df, COUT_df          : STD_LOGIC;
begin
    UUT_STRUCT: entity work.full_adder_struct
        port map (A => A, B => B, CIN => CIN, SUM => SUM_struct, COUT => COUT_struct);

    UUT_BEHAV: entity work.full_adder_behav
        port map (A => A, B => B, CIN => CIN, SUM => SUM_behav, COUT => COUT_behav);

    UUT_DF: entity work.full_adder_dataflow
        port map (A => A, B => B, CIN => CIN, SUM => SUM_df, COUT => COUT_df);

    stim_proc: process
        variable vec   : unsigned(2 downto 0);
        variable total : integer;
    begin
        for i in 0 to 7 loop
            vec := to_unsigned(i, 3);
            A   <= vec(2);
            B   <= vec(1);
            CIN <= vec(0);
            wait for 10 ns;
            total := to_integer(unsigned'(0 => A)) + to_integer(unsigned'(0 => B)) + to_integer(unsigned'(0 => CIN));
            assert ((COUT_struct = '1' and total >= 2) or (COUT_struct = '0' and total < 2))
                report "Structural Full Adder COUT mismatch" severity error;
            assert ((SUM_struct = '1' and (total mod 2) = 1) or (SUM_struct = '0' and (total mod 2) = 0))
                report "Structural Full Adder SUM mismatch" severity error;
            assert (SUM_behav = SUM_struct and COUT_behav = COUT_struct)
                report "Behavioral vs Structural Full Adder mismatch" severity error;
            assert (SUM_df = SUM_struct and COUT_df = COUT_struct)
                report "Dataflow vs Structural Full Adder mismatch" severity error;
        end loop;
        report "Full Adder (Structural + Behavioral + Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

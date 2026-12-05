library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity full_adder_tb is
end full_adder_tb;

architecture Behavioral of full_adder_tb is
    signal A, B, CIN                 : STD_LOGIC := '0';
    signal SUM_df, COUT_df           : STD_LOGIC;
    signal SUM_behav, COUT_behav     : STD_LOGIC;
    signal SUM_struct, COUT_struct   : STD_LOGIC;
begin
    UUT_DF: entity work.full_adder
        port map (A => A, B => B, CIN => CIN, SUM => SUM_df, COUT => COUT_df);

    UUT_BEHAV: entity work.full_adder_behav
        port map (A => A, B => B, CIN => CIN, SUM => SUM_behav, COUT => COUT_behav);

    UUT_STRUCT: entity work.full_adder_struct
        port map (A => A, B => B, CIN => CIN, SUM => SUM_struct, COUT => COUT_struct);

    stim_proc: process
        variable vec       : unsigned(2 downto 0);
        variable total     : integer;
        variable exp_sum   : STD_LOGIC;
        variable exp_cout  : STD_LOGIC;
    begin
        for i in 0 to 7 loop
            vec := to_unsigned(i, 3);
            A   <= vec(2);
            B   <= vec(1);
            CIN <= vec(0);
            wait for 10 ns;
            total := (to_integer(unsigned'(0 => A))) + (to_integer(unsigned'(0 => B))) + (to_integer(unsigned'(0 => CIN)));
            if total >= 2 then exp_cout := '1'; else exp_cout := '0'; end if;
            if (total mod 2) = 1 then exp_sum := '1'; else exp_sum := '0'; end if;

            assert (COUT_df = exp_cout and COUT_behav = exp_cout and COUT_struct = exp_cout)
                report "Full Adder COUT mismatch" severity error;
            assert (SUM_df = exp_sum and SUM_behav = exp_sum and SUM_struct = exp_sum)
                report "Full Adder SUM mismatch" severity error;
        end loop;
        report "Full Adder (Dataflow + Behavioral + Structural) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

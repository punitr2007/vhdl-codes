library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity cla_adder_4bit_tb is
end cla_adder_4bit_tb;

architecture Behavioral of cla_adder_4bit_tb is
    signal A, B                    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal CIN                     : STD_LOGIC := '0';
    signal SUM_df, SUM_behav, SUM_struct     : STD_LOGIC_VECTOR(3 downto 0);
    signal COUT_df, COUT_behav, COUT_struct  : STD_LOGIC;
begin
    UUT_DF: entity work.cla_adder_4bit
        port map (A => A, B => B, CIN => CIN, SUM => SUM_df, COUT => COUT_df);

    UUT_BEHAV: entity work.cla_adder_4bit_behav
        port map (A => A, B => B, CIN => CIN, SUM => SUM_behav, COUT => COUT_behav);

    UUT_STRUCT: entity work.cla_adder_4bit_struct
        port map (A => A, B => B, CIN => CIN, SUM => SUM_struct, COUT => COUT_struct);

    stim_proc: process
        variable expected : unsigned(4 downto 0);
    begin
        for a_i in 0 to 15 loop
            for b_i in 0 to 15 loop
                A <= std_logic_vector(to_unsigned(a_i, 4));
                B <= std_logic_vector(to_unsigned(b_i, 4));
                CIN <= '0';
                wait for 5 ns;
                expected := to_unsigned(a_i + b_i, 5);
                assert (COUT_df = expected(4) and SUM_df = std_logic_vector(expected(3 downto 0))
                        and COUT_behav = expected(4) and SUM_behav = std_logic_vector(expected(3 downto 0))
                        and COUT_struct = expected(4) and SUM_struct = std_logic_vector(expected(3 downto 0)))
                    report "CLA mismatch (CIN=0)" severity error;

                CIN <= '1';
                wait for 5 ns;
                expected := to_unsigned(a_i + b_i + 1, 5);
                assert (COUT_df = expected(4) and SUM_df = std_logic_vector(expected(3 downto 0))
                        and COUT_behav = expected(4) and SUM_behav = std_logic_vector(expected(3 downto 0))
                        and COUT_struct = expected(4) and SUM_struct = std_logic_vector(expected(3 downto 0)))
                    report "CLA mismatch (CIN=1)" severity error;
            end loop;
        end loop;
        report "4-bit CLA Adder (Dataflow + Behavioral + Structural) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

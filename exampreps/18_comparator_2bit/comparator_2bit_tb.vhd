library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparator_2bit_tb is
end comparator_2bit_tb;

architecture Behavioral of comparator_2bit_tb is
    signal A, B             : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal GT_df, EQ_df, LT_df : STD_LOGIC;
    signal GT_bh, EQ_bh, LT_bh : STD_LOGIC;
    signal GT_st, EQ_st, LT_st : STD_LOGIC;
begin
    UUT_DF: entity work.comparator_2bit
        port map (A => A, B => B, GT => GT_df, EQ => EQ_df, LT => LT_df);
    UUT_BH: entity work.comparator_2bit_behav
        port map (A => A, B => B, GT => GT_bh, EQ => EQ_bh, LT => LT_bh);
    UUT_ST: entity work.comparator_2bit_struct
        port map (A => A, B => B, GT => GT_st, EQ => EQ_st, LT => LT_st);

    stim_proc: process
    begin
        for a_i in 0 to 3 loop
            for b_i in 0 to 3 loop
                A <= std_logic_vector(to_unsigned(a_i, 2));
                B <= std_logic_vector(to_unsigned(b_i, 2));
                wait for 10 ns;
                if a_i > b_i then
                    assert (GT_df = '1' and EQ_df = '0' and LT_df = '0') report "Dataflow failed A>B" severity error;
                    assert (GT_bh = '1' and EQ_bh = '0' and LT_bh = '0') report "Behavioral failed A>B" severity error;
                    assert (GT_st = '1' and EQ_st = '0' and LT_st = '0') report "Structural failed A>B" severity error;
                elsif a_i = b_i then
                    assert (GT_df = '0' and EQ_df = '1' and LT_df = '0') report "Dataflow failed A=B" severity error;
                    assert (GT_bh = '0' and EQ_bh = '1' and LT_bh = '0') report "Behavioral failed A=B" severity error;
                    assert (GT_st = '0' and EQ_st = '1' and LT_st = '0') report "Structural failed A=B" severity error;
                else
                    assert (GT_df = '0' and EQ_df = '0' and LT_df = '1') report "Dataflow failed A<B" severity error;
                    assert (GT_bh = '0' and EQ_bh = '0' and LT_bh = '1') report "Behavioral failed A<B" severity error;
                    assert (GT_st = '0' and EQ_st = '0' and LT_st = '1') report "Structural failed A<B" severity error;
                end if;
            end loop;
        end loop;
        report "2-bit Comparator testbench passed (Dataflow, Behavioral, Structural)!" severity note;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_to_7seg_tb is
end bcd_to_7seg_tb;

architecture Behavioral of bcd_to_7seg_tb is
    signal BCD              : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal SEG_bh, SEG_st, SEG_df : STD_LOGIC_VECTOR(6 downto 0);
begin
    UUT_BH: entity work.bcd_to_7seg
        port map (BCD => BCD, SEG => SEG_bh);
    UUT_ST: entity work.bcd_to_7seg_struct
        port map (BCD => BCD, SEG => SEG_st);
    UUT_DF: entity work.bcd_to_7seg_dataflow
        port map (BCD => BCD, SEG => SEG_df);

    stim_proc: process
    begin
        BCD <= "0000"; wait for 10 ns;
        assert (SEG_bh = "1111110" and SEG_st = "1111110" and SEG_df = "1111110") report "Failed 0" severity error;
        BCD <= "0001"; wait for 10 ns;
        assert (SEG_bh = "0110000" and SEG_st = "0110000" and SEG_df = "0110000") report "Failed 1" severity error;
        BCD <= "1000"; wait for 10 ns;
        assert (SEG_bh = "1111111" and SEG_st = "1111111" and SEG_df = "1111111") report "Failed 8" severity error;
        BCD <= "1001"; wait for 10 ns;
        assert (SEG_bh = "1111011" and SEG_st = "1111011" and SEG_df = "1111011") report "Failed 9" severity error;
        BCD <= "1111"; wait for 10 ns;
        assert (SEG_bh = "0000000" and SEG_st = "0000000" and SEG_df = "0000000") report "Failed invalid" severity error;

        -- Exhaustive equivalence check for all 16 BCD inputs
        for i in 0 to 15 loop
            BCD <= std_logic_vector(to_unsigned(i, 4));
            wait for 5 ns;
            assert (SEG_st = SEG_bh)
                report "Structural != Behavioral in BCD-to-7Seg exhaustive check" severity error;
            assert (SEG_df = SEG_bh)
                report "Dataflow != Behavioral in BCD-to-7Seg exhaustive check" severity error;
        end loop;

        report "BCD-to-7Seg testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

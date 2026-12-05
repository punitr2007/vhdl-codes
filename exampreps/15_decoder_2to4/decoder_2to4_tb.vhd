library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decoder_2to4_tb is
end decoder_2to4_tb;

architecture Behavioral of decoder_2to4_tb is
    signal EN         : STD_LOGIC := '0';
    signal A          : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal Y_bh, Y_st, Y_df : STD_LOGIC_VECTOR(3 downto 0);
begin
    UUT_BH: entity work.decoder_2to4
        port map (EN => EN, A => A, Y => Y_bh);
    UUT_ST: entity work.decoder_2to4_struct
        port map (EN => EN, A => A, Y => Y_st);
    UUT_DF: entity work.decoder_2to4_dataflow
        port map (EN => EN, A => A, Y => Y_df);

    stim_proc: process
        variable expected : STD_LOGIC_VECTOR(3 downto 0);
    begin
        EN <= '0'; A <= "10"; wait for 10 ns;
        assert (Y_bh = "0000") report "Behavioral failed EN='0'" severity error;
        assert (Y_st = "0000") report "Structural failed EN='0'" severity error;
        assert (Y_df = "0000") report "Dataflow failed EN='0'" severity error;

        EN <= '1';
        for idx in 0 to 3 loop
            A <= std_logic_vector(to_unsigned(idx, 2));
            wait for 10 ns;
            expected := (others => '0');
            expected(idx) := '1';
            assert (Y_bh = expected) report "2-to-4 Decoder Behavioral mismatch" severity error;
            assert (Y_st = expected) report "2-to-4 Decoder Structural mismatch" severity error;
            assert (Y_df = expected) report "2-to-4 Decoder Dataflow mismatch" severity error;
        end loop;
        report "2-to-4 Decoder testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

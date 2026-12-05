library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity excess3_to_bcd_tb is
end excess3_to_bcd_tb;

architecture Behavioral of excess3_to_bcd_tb is
    signal EX3, BCD_beh, BCD_str, BCD_df : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    UUT_BEH: entity work.excess3_to_bcd
        port map (EX3 => EX3, BCD => BCD_beh);

    UUT_STR: entity work.excess3_to_bcd_struct
        port map (EX3 => EX3, BCD => BCD_str);

    UUT_DF: entity work.excess3_to_bcd_dataflow
        port map (EX3 => EX3, BCD => BCD_df);

    stim_proc: process
    begin
        EX3 <= "0000"; wait for 10 ns;
        assert (BCD_beh = "1111" and BCD_str = "1111" and BCD_df = "1111") report "Failed invalid 0" severity error;

        EX3 <= "0011"; wait for 10 ns;
        assert (BCD_beh = "0000" and BCD_str = "0000" and BCD_df = "0000") report "Failed EX3=3 -> BCD=0" severity error;

        EX3 <= "1000"; wait for 10 ns;
        assert (BCD_beh = "0101" and BCD_str = "0101" and BCD_df = "0101") report "Failed EX3=8 -> BCD=5" severity error;

        EX3 <= "1100"; wait for 10 ns;
        assert (BCD_beh = "1001" and BCD_str = "1001" and BCD_df = "1001") report "Failed EX3=12 -> BCD=9" severity error;

        EX3 <= "1111"; wait for 10 ns;
        assert (BCD_beh = "1111" and BCD_str = "1111" and BCD_df = "1111") report "Failed invalid 15" severity error;

        for i in 0 to 15 loop
            EX3 <= std_logic_vector(to_unsigned(i, 4));
            wait for 10 ns;
            assert (BCD_beh = BCD_str) report "Behavioral vs Structural mismatch at " & integer'image(i) severity error;
            assert (BCD_beh = BCD_df)  report "Behavioral vs Dataflow mismatch at " & integer'image(i) severity error;
        end loop;

        report "Excess-3 to BCD testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

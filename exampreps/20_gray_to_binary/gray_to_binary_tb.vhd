library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gray_to_binary_tb is
end gray_to_binary_tb;

architecture Behavioral of gray_to_binary_tb is
    signal G                : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal B_df, B_bh, B_st : STD_LOGIC_VECTOR(3 downto 0);
begin
    UUT_DF: entity work.gray_to_binary
        port map (G => G, B => B_df);
    UUT_BH: entity work.gray_to_binary_behav
        port map (G => G, B => B_bh);
    UUT_ST: entity work.gray_to_binary_struct
        port map (G => G, B => B_st);

    stim_proc: process
    begin
        G <= "0000"; wait for 10 ns;
        assert (B_df = "0000" and B_bh = "0000" and B_st = "0000") report "Failed 0000" severity error;
        G <= "0001"; wait for 10 ns;
        assert (B_df = "0001" and B_bh = "0001" and B_st = "0001") report "Failed 0001" severity error;
        G <= "0011"; wait for 10 ns;
        assert (B_df = "0010" and B_bh = "0010" and B_st = "0010") report "Failed 0011" severity error;
        G <= "0110"; wait for 10 ns;
        assert (B_df = "0100" and B_bh = "0100" and B_st = "0100") report "Failed 0110" severity error;
        G <= "1111"; wait for 10 ns;
        assert (B_df = "1010" and B_bh = "1010" and B_st = "1010") report "Failed 1111" severity error;
        G <= "1000"; wait for 10 ns;
        assert (B_df = "1111" and B_bh = "1111" and B_st = "1111") report "Failed 1000" severity error;
        report "Gray-to-Binary testbench passed (Dataflow, Behavioral, Structural)!" severity note;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binary_to_gray_tb is
end binary_to_gray_tb;

architecture Behavioral of binary_to_gray_tb is
    signal B                : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal G_df, G_bh, G_st : STD_LOGIC_VECTOR(3 downto 0);
begin
    UUT_DF: entity work.binary_to_gray
        port map (B => B, G => G_df);
    UUT_BH: entity work.binary_to_gray_behav
        port map (B => B, G => G_bh);
    UUT_ST: entity work.binary_to_gray_struct
        port map (B => B, G => G_st);

    stim_proc: process
    begin
        B <= "0000"; wait for 10 ns;
        assert (G_df = "0000" and G_bh = "0000" and G_st = "0000") report "Failed 0000" severity error;
        B <= "0001"; wait for 10 ns;
        assert (G_df = "0001" and G_bh = "0001" and G_st = "0001") report "Failed 0001" severity error;
        B <= "0010"; wait for 10 ns;
        assert (G_df = "0011" and G_bh = "0011" and G_st = "0011") report "Failed 0010" severity error;
        B <= "0100"; wait for 10 ns;
        assert (G_df = "0110" and G_bh = "0110" and G_st = "0110") report "Failed 0100" severity error;
        B <= "1010"; wait for 10 ns;
        assert (G_df = "1111" and G_bh = "1111" and G_st = "1111") report "Failed 1010" severity error;
        B <= "1111"; wait for 10 ns;
        assert (G_df = "1000" and G_bh = "1000" and G_st = "1000") report "Failed 1111" severity error;
        report "Binary-to-Gray testbench passed (Dataflow, Behavioral, Structural)!" severity note;
        wait;
    end process;
end Behavioral;

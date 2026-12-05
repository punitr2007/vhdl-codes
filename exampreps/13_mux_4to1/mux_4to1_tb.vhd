library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mux_4to1_tb is
end mux_4to1_tb;

architecture Behavioral of mux_4to1_tb is
    signal I         : STD_LOGIC_VECTOR(3 downto 0) := "1010";
    signal S         : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal Y_bh, Y_st, Y_df : STD_LOGIC;
begin
    UUT_BH: entity work.mux_4to1
        port map (I => I, S => S, Y => Y_bh);
    UUT_ST: entity work.mux_4to1_struct
        port map (I => I, S => S, Y => Y_st);
    UUT_DF: entity work.mux_4to1_dataflow
        port map (I => I, S => S, Y => Y_df);

    stim_proc: process
    begin
        I <= "1010";
        for idx in 0 to 3 loop
            S <= std_logic_vector(to_unsigned(idx, 2));
            wait for 10 ns;
            assert (Y_bh = I(idx)) report "4:1 MUX Behavioral mismatch" severity error;
            assert (Y_st = I(idx)) report "4:1 MUX Structural mismatch" severity error;
            assert (Y_df = I(idx)) report "4:1 MUX Dataflow mismatch" severity error;
        end loop;

        I <= "0101";
        for idx in 0 to 3 loop
            S <= std_logic_vector(to_unsigned(idx, 2));
            wait for 10 ns;
            assert (Y_bh = I(idx)) report "4:1 MUX Behavioral mismatch (0101)" severity error;
            assert (Y_st = I(idx)) report "4:1 MUX Structural mismatch (0101)" severity error;
            assert (Y_df = I(idx)) report "4:1 MUX Dataflow mismatch (0101)" severity error;
        end loop;

        report "4-to-1 MUX testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

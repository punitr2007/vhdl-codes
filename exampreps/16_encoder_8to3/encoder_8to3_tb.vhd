library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity encoder_8to3_tb is
end encoder_8to3_tb;

architecture Behavioral of encoder_8to3_tb is
    signal D          : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal Y_bh, Y_st, Y_df : STD_LOGIC_VECTOR(2 downto 0);
begin
    UUT_BH: entity work.encoder_8to3
        port map (D => D, Y => Y_bh);
    UUT_ST: entity work.encoder_8to3_struct
        port map (D => D, Y => Y_st);
    UUT_DF: entity work.encoder_8to3_dataflow
        port map (D => D, Y => Y_df);

    stim_proc: process
        variable one_hot : STD_LOGIC_VECTOR(7 downto 0);
    begin
        for idx in 0 to 7 loop
            one_hot := (others => '0');
            one_hot(idx) := '1';
            D <= one_hot;
            wait for 10 ns;
            assert (Y_bh = std_logic_vector(to_unsigned(idx, 3)))
                report "8-to-3 Encoder Behavioral mismatch" severity error;
            assert (Y_st = std_logic_vector(to_unsigned(idx, 3)))
                report "8-to-3 Encoder Structural mismatch" severity error;
            assert (Y_df = std_logic_vector(to_unsigned(idx, 3)))
                report "8-to-3 Encoder Dataflow mismatch" severity error;
        end loop;
        report "8-to-3 Encoder testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

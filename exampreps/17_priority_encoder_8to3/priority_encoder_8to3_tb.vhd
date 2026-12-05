library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity priority_encoder_8to3_tb is
end priority_encoder_8to3_tb;

architecture Behavioral of priority_encoder_8to3_tb is
    signal D                 : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal Y_bh, Y_st, Y_df             : STD_LOGIC_VECTOR(2 downto 0);
    signal VALID_bh, VALID_st, VALID_df : STD_LOGIC;
begin
    UUT_BH: entity work.priority_encoder_8to3
        port map (D => D, Y => Y_bh, VALID => VALID_bh);
    UUT_ST: entity work.priority_encoder_8to3_struct
        port map (D => D, Y => Y_st, VALID => VALID_st);
    UUT_DF: entity work.priority_encoder_8to3_dataflow
        port map (D => D, Y => Y_df, VALID => VALID_df);

    stim_proc: process
    begin
        D <= "00000000"; wait for 10 ns;
        assert (VALID_bh = '0' and Y_bh = "000") report "Behavioral failed all zero" severity error;
        assert (VALID_st = '0' and Y_st = "000") report "Structural failed all zero" severity error;
        assert (VALID_df = '0' and Y_df = "000") report "Dataflow failed all zero" severity error;

        D <= "00000101"; wait for 10 ns; -- D(2) has higher priority than D(0)
        assert (VALID_bh = '1' and Y_bh = "010") report "Behavioral failed priority 2 over 0" severity error;
        assert (VALID_st = '1' and Y_st = "010") report "Structural failed priority 2 over 0" severity error;
        assert (VALID_df = '1' and Y_df = "010") report "Dataflow failed priority 2 over 0" severity error;

        D <= "10010010"; wait for 10 ns; -- D(7) highest
        assert (VALID_bh = '1' and Y_bh = "111") report "Behavioral failed priority 7" severity error;
        assert (VALID_st = '1' and Y_st = "111") report "Structural failed priority 7" severity error;
        assert (VALID_df = '1' and Y_df = "111") report "Dataflow failed priority 7" severity error;

        -- Exhaustive equivalence check across all 256 input vectors
        for i in 0 to 255 loop
            D <= std_logic_vector(to_unsigned(i, 8));
            wait for 5 ns;
            assert (VALID_st = VALID_bh and Y_st = Y_bh)
                report "Structural != Behavioral in exhaustive check" severity error;
            assert (VALID_df = VALID_bh and Y_df = Y_bh)
                report "Dataflow != Behavioral in exhaustive check" severity error;
        end loop;

        report "8-to-3 Priority Encoder testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

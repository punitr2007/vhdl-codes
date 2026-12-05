library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity demux_1to8_tb is
end demux_1to8_tb;

architecture Behavioral of demux_1to8_tb is
    signal DIN        : STD_LOGIC := '1';
    signal S          : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Y_bh, Y_st, Y_df : STD_LOGIC_VECTOR(7 downto 0);
begin
    UUT_BH: entity work.demux_1to8
        port map (DIN => DIN, S => S, Y => Y_bh);
    UUT_ST: entity work.demux_1to8_struct
        port map (DIN => DIN, S => S, Y => Y_st);
    UUT_DF: entity work.demux_1to8_dataflow
        port map (DIN => DIN, S => S, Y => Y_df);

    stim_proc: process
        variable expected : STD_LOGIC_VECTOR(7 downto 0);
    begin
        DIN <= '1';
        for idx in 0 to 7 loop
            S <= std_logic_vector(to_unsigned(idx, 3));
            wait for 10 ns;
            expected := (others => '0');
            expected(idx) := '1';
            assert (Y_bh = expected) report "DEMUX Behavioral mismatch (DIN=1)" severity error;
            assert (Y_st = expected) report "DEMUX Structural mismatch (DIN=1)" severity error;
            assert (Y_df = expected) report "DEMUX Dataflow mismatch (DIN=1)" severity error;
        end loop;

        DIN <= '0'; S <= "011"; wait for 10 ns;
        assert (Y_bh = "00000000") report "DEMUX Behavioral mismatch (DIN=0)" severity error;
        assert (Y_st = "00000000") report "DEMUX Structural mismatch (DIN=0)" severity error;
        assert (Y_df = "00000000") report "DEMUX Dataflow mismatch (DIN=0)" severity error;

        report "1-to-8 DEMUX testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decoder_3to8_tb is
end decoder_3to8_tb;

architecture Behavioral of decoder_3to8_tb is
    signal EN       : STD_LOGIC := '0';
    signal A        : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Y_behav  : STD_LOGIC_VECTOR(7 downto 0);
    signal Y_struct : STD_LOGIC_VECTOR(7 downto 0);
    signal Y_df     : STD_LOGIC_VECTOR(7 downto 0);
begin
    UUT_BEHAV: entity work.decoder_3to8
        port map (EN => EN, A => A, Y => Y_behav);

    UUT_STRUCT: entity work.decoder_3to8_struct
        port map (EN => EN, A => A, Y => Y_struct);

    UUT_DATAFLOW: entity work.decoder_3to8_dataflow
        port map (EN => EN, A => A, Y => Y_df);

    stim_proc: process
        variable expected : STD_LOGIC_VECTOR(7 downto 0);
    begin
        -- Disabled state
        EN <= '0';
        A  <= "101";
        wait for 10 ns;
        assert (Y_behav = "00000000" and Y_struct = "00000000" and Y_df = "00000000")
            report "Failed when EN='0'" severity error;

        -- Enabled state: test all 8 combinations
        EN <= '1';
        for i in 0 to 7 loop
            A <= std_logic_vector(to_unsigned(i, 3));
            wait for 10 ns;
            expected := (others => '0');
            expected(i) := '1';
            assert (Y_behav = expected and Y_struct = expected and Y_df = expected)
                report "Decoder mismatch at index " & integer'image(i) severity error;
        end loop;

        report "3-to-8 Decoder (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

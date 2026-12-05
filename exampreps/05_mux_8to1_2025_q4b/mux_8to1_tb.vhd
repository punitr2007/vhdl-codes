library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mux_8to1_tb is
end mux_8to1_tb;

architecture Behavioral of mux_8to1_tb is
    signal I        : STD_LOGIC_VECTOR(7 downto 0) := "10101100";
    signal S        : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Y_behav  : STD_LOGIC;
    signal Y_struct : STD_LOGIC;
    signal Y_df     : STD_LOGIC;
begin
    UUT_BEHAV: entity work.mux_8to1
        port map (I => I, S => S, Y => Y_behav);

    UUT_STRUCT: entity work.mux_8to1_struct
        port map (I => I, S => S, Y => Y_struct);

    UUT_DATAFLOW: entity work.mux_8to1_dataflow
        port map (I => I, S => S, Y => Y_df);

    stim_proc: process
    begin
        for idx in 0 to 7 loop
            S <= std_logic_vector(to_unsigned(idx, 3));
            wait for 10 ns;
            assert (Y_behav = I(idx) and Y_struct = I(idx) and Y_df = I(idx))
                report "MUX mismatch at select " & integer'image(idx) severity error;
        end loop;

        -- Flip input bits and re-verify
        I <= "01010011";
        for idx in 0 to 7 loop
            S <= std_logic_vector(to_unsigned(idx, 3));
            wait for 10 ns;
            assert (Y_behav = I(idx) and Y_struct = I(idx) and Y_df = I(idx))
                report "MUX mismatch (inverted pattern) at select " & integer'image(idx) severity error;
        end loop;

        report "8-to-1 Multiplexer (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

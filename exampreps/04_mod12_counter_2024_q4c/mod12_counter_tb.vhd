library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mod12_counter_tb is
end mod12_counter_tb;

architecture Behavioral of mod12_counter_tb is
    signal CLK      : STD_LOGIC := '0';
    signal RESET    : STD_LOGIC := '0';
    signal Q_behav  : STD_LOGIC_VECTOR(3 downto 0);
    signal Q_struct : STD_LOGIC_VECTOR(3 downto 0);
    signal Q_df     : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk : BOOLEAN := false;
    constant CLK_PERIOD : time := 10 ns;
begin
    UUT_BEHAV: entity work.mod12_counter
        port map (CLK => CLK, RESET => RESET, Q => Q_behav);

    UUT_STRUCT: entity work.mod12_counter_struct
        port map (CLK => CLK, RESET => RESET, Q => Q_struct);

    UUT_DATAFLOW: entity work.mod12_counter_dataflow
        port map (CLK => CLK, RESET => RESET, Q => Q_df);

    clk_proc: process
    begin
        while not stop_clk loop
            CLK <= '0'; wait for CLK_PERIOD / 2;
            CLK <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
    begin
        RESET <= '1'; wait for CLK_PERIOD;
        assert (Q_behav = "0000" and Q_struct = "0000" and Q_df = "0000") report "Reset failed" severity error;
        RESET <= '0';

        -- Count 1 through 11, then wrap to 0
        for i in 1 to 11 loop
            wait for CLK_PERIOD;
            assert (to_integer(unsigned(Q_behav)) = i and to_integer(unsigned(Q_struct)) = i and to_integer(unsigned(Q_df)) = i)
                report "Expected count " & integer'image(i)
                    & ", got behav=" & integer'image(to_integer(unsigned(Q_behav)))
                    & " struct=" & integer'image(to_integer(unsigned(Q_struct)))
                    & " dataflow=" & integer'image(to_integer(unsigned(Q_df)))
                severity error;
        end loop;

        -- 12th pulse should wrap back to 0
        wait for CLK_PERIOD;
        assert (Q_behav = "0000" and Q_struct = "0000" and Q_df = "0000")
            report "Expected wrap-around to 0000" severity error;

        report "Mod-12 Counter (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod3_up_down_counter_tb is
end mod3_up_down_counter_tb;

architecture Behavioral of mod3_up_down_counter_tb is
    signal CLK, RESET, UP : STD_LOGIC := '0';
    signal Q_bh, Q_st, Q_df : STD_LOGIC_VECTOR(1 downto 0);
    signal stop_clk       : BOOLEAN := false;
    constant CLK_PERIOD   : time := 10 ns;
begin
    UUT_BEHAV: entity work.mod3_up_down_counter
        port map (CLK => CLK, RESET => RESET, UP => UP, Q => Q_bh);

    UUT_STRUCT: entity work.mod3_up_down_counter_struct
        port map (CLK => CLK, RESET => RESET, UP => UP, Q => Q_st);

    UUT_DF: entity work.mod3_up_down_counter_dataflow
        port map (CLK => CLK, RESET => RESET, UP => UP, Q => Q_df);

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
        RESET <= '0';

        -- Up: 0 -> 1 -> 2 -> 0
        UP <= '1';
        wait for CLK_PERIOD; assert (Q_bh = "01" and Q_st = "01" and Q_df = "01") report "Up 1 failed" severity error;
        wait for CLK_PERIOD; assert (Q_bh = "10" and Q_st = "10" and Q_df = "10") report "Up 2 failed" severity error;
        wait for CLK_PERIOD; assert (Q_bh = "00" and Q_st = "00" and Q_df = "00") report "Up wrap 0 failed" severity error;

        -- Down: 0 -> 2 -> 1 -> 0
        UP <= '0';
        wait for CLK_PERIOD; assert (Q_bh = "10" and Q_st = "10" and Q_df = "10") report "Down 2 failed" severity error;
        wait for CLK_PERIOD; assert (Q_bh = "01" and Q_st = "01" and Q_df = "01") report "Down 1 failed" severity error;
        wait for CLK_PERIOD; assert (Q_bh = "00" and Q_st = "00" and Q_df = "00") report "Down 0 failed" severity error;

        report "Mod-3 Up/Down Counter (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

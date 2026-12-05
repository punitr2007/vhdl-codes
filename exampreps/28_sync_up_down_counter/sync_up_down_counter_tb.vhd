library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sync_up_down_counter_tb is
end sync_up_down_counter_tb;

architecture Behavioral of sync_up_down_counter_tb is
    signal CLK, RESET, UP : STD_LOGIC := '0';
    signal Q_beh, Q_str, Q_df : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk       : BOOLEAN := false;
    constant CLK_PERIOD   : time := 10 ns;
begin
    UUT_BEH: entity work.sync_up_down_counter
        port map (CLK => CLK, RESET => RESET, UP => UP, Q => Q_beh);

    UUT_STR: entity work.sync_up_down_counter_struct
        port map (CLK => CLK, RESET => RESET, UP => UP, Q => Q_str);

    UUT_DF: entity work.sync_up_down_counter_dataflow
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
        assert (Q_beh = "0000" and Q_str = "0000" and Q_df = "0000") report "Reset failed" severity error;
        RESET <= '0';

        UP <= '1';
        wait for CLK_PERIOD; assert (Q_beh = "0001" and Q_str = "0001" and Q_df = "0001") report "Up 1 failed" severity error;
        wait for CLK_PERIOD; assert (Q_beh = "0010" and Q_str = "0010" and Q_df = "0010") report "Up 2 failed" severity error;

        UP <= '0';
        wait for CLK_PERIOD; assert (Q_beh = "0001" and Q_str = "0001" and Q_df = "0001") report "Down 1 failed" severity error;
        wait for CLK_PERIOD; assert (Q_beh = "0000" and Q_str = "0000" and Q_df = "0000") report "Down 0 failed" severity error;
        wait for CLK_PERIOD; assert (Q_beh = "1111" and Q_str = "1111" and Q_df = "1111") report "Down wrap 15 failed" severity error;

        report "Synchronous Up/Down Counter testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

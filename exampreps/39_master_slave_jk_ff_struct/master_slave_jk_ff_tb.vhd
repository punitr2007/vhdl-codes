library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity master_slave_jk_ff_tb is
end master_slave_jk_ff_tb;

architecture Behavioral of master_slave_jk_ff_tb is
    signal J, K, CLK, RESET     : STD_LOGIC := '0';
    signal Q_st, Q_BAR_st       : STD_LOGIC;
    signal Q_bh, Q_BAR_bh       : STD_LOGIC;
    signal Q_df, Q_BAR_df       : STD_LOGIC;
    signal stop_clk             : BOOLEAN := false;
    constant CLK_PERIOD         : time := 10 ns;
begin
    UUT_STRUCT: entity work.master_slave_jk_ff
        port map (J => J, K => K, CLK => CLK, RESET => RESET, Q => Q_st, Q_BAR => Q_BAR_st);

    UUT_BEHAV: entity work.master_slave_jk_ff_behav
        port map (J => J, K => K, CLK => CLK, RESET => RESET, Q => Q_bh, Q_BAR => Q_BAR_bh);

    UUT_DF: entity work.master_slave_jk_ff_dataflow
        port map (J => J, K => K, CLK => CLK, RESET => RESET, Q => Q_df, Q_BAR => Q_BAR_df);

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
        assert (Q_st = '0' and Q_BAR_st = '1' and Q_bh = '0' and Q_BAR_bh = '1' and Q_df = '0' and Q_BAR_df = '1') report "Reset failed" severity error;
        RESET <= '0';

        -- Set (J=1, K=0) -> updates on falling edge of CLK
        J <= '1'; K <= '0'; wait for CLK_PERIOD; wait for 1 ns;
        assert (Q_st = '1' and Q_BAR_st = '0' and Q_bh = '1' and Q_BAR_bh = '0' and Q_df = '1' and Q_BAR_df = '0') report "Set failed" severity error;

        -- Hold (J=0, K=0)
        J <= '0'; K <= '0'; wait for CLK_PERIOD;
        assert (Q_st = '1' and Q_bh = '1' and Q_df = '1') report "Hold failed" severity error;

        -- Toggle (J=1, K=1) -> 1 to 0
        J <= '1'; K <= '1'; wait for CLK_PERIOD;
        assert (Q_st = '0' and Q_bh = '0' and Q_df = '0') report "Toggle 1->0 failed" severity error;

        -- Toggle (J=1, K=1) -> 0 to 1
        J <= '1'; K <= '1'; wait for CLK_PERIOD;
        assert (Q_st = '1' and Q_bh = '1' and Q_df = '1') report "Toggle 0->1 failed" severity error;

        -- Reset (J=0, K=1)
        J <= '0'; K <= '1'; wait for CLK_PERIOD;
        assert (Q_st = '0' and Q_bh = '0' and Q_df = '0') report "Reset (01) failed" severity error;

        report "Master-Slave JK Flip-Flop (Structural + Behavioral + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

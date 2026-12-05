library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_flipflop_tb is
end jk_flipflop_tb;

architecture Behavioral of jk_flipflop_tb is
    signal J, K, CLK, RESET         : STD_LOGIC := '0';
    signal Q_behav, Q_BAR_behav     : STD_LOGIC;
    signal Q_struct, Q_BAR_struct   : STD_LOGIC;
    signal Q_df, Q_BAR_df           : STD_LOGIC;
    signal stop_clk                 : BOOLEAN := false;
    constant CLK_PERIOD             : time := 10 ns;
begin
    UUT_BEHAV: entity work.jk_flipflop
        port map (J => J, K => K, CLK => CLK, RESET => RESET, Q => Q_behav, Q_BAR => Q_BAR_behav);

    UUT_STRUCT: entity work.jk_flipflop_struct
        port map (J => J, K => K, CLK => CLK, RESET => RESET, Q => Q_struct, Q_BAR => Q_BAR_struct);

    UUT_DATAFLOW: entity work.jk_flipflop_dataflow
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
        -- Async reset
        RESET <= '1'; wait for CLK_PERIOD;
        assert (Q_behav = '0' and Q_BAR_behav = '1' and Q_struct = '0' and Q_BAR_struct = '1' and Q_df = '0' and Q_BAR_df = '1')
            report "Reset failed" severity error;
        RESET <= '0';

        -- Set (J=1, K=0) -> Q=1
        J <= '1'; K <= '0'; wait for CLK_PERIOD;
        assert (Q_behav = '1' and Q_BAR_behav = '0' and Q_struct = '1' and Q_BAR_struct = '0' and Q_df = '1' and Q_BAR_df = '0')
            report "Set (10) failed" severity error;

        -- Hold (J=0, K=0) -> Q=1
        J <= '0'; K <= '0'; wait for CLK_PERIOD;
        assert (Q_behav = '1' and Q_BAR_behav = '0' and Q_struct = '1' and Q_BAR_struct = '0' and Q_df = '1' and Q_BAR_df = '0')
            report "Hold (00) failed" severity error;

        -- Toggle (J=1, K=1) -> Q=0
        J <= '1'; K <= '1'; wait for CLK_PERIOD;
        assert (Q_behav = '0' and Q_BAR_behav = '1' and Q_struct = '0' and Q_BAR_struct = '1' and Q_df = '0' and Q_BAR_df = '1')
            report "Toggle 1->0 (11) failed" severity error;

        -- Toggle (J=1, K=1) -> Q=1
        J <= '1'; K <= '1'; wait for CLK_PERIOD;
        assert (Q_behav = '1' and Q_BAR_behav = '0' and Q_struct = '1' and Q_BAR_struct = '0' and Q_df = '1' and Q_BAR_df = '0')
            report "Toggle 0->1 (11) failed" severity error;

        -- Reset (J=0, K=1) -> Q=0
        J <= '0'; K <= '1'; wait for CLK_PERIOD;
        assert (Q_behav = '0' and Q_BAR_behav = '1' and Q_struct = '0' and Q_BAR_struct = '1' and Q_df = '0' and Q_BAR_df = '1')
            report "Reset (01) failed" severity error;

        report "JK Flip-Flop (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

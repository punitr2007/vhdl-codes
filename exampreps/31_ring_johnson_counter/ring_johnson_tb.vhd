library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ring_johnson_tb is
end ring_johnson_tb;

architecture Behavioral of ring_johnson_tb is
    signal CLK, RESET               : STD_LOGIC := '0';
    signal Q_ring, Q_ring_s, Q_ring_df : STD_LOGIC_VECTOR(3 downto 0);
    signal Q_jh, Q_jh_s, Q_jh_df       : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk                 : BOOLEAN := false;
    constant CLK_PERIOD             : time := 10 ns;
begin
    U_RING:     entity work.ring_counter           port map (CLK => CLK, RESET => RESET, Q => Q_ring);
    U_RING_STR: entity work.ring_counter_struct    port map (CLK => CLK, RESET => RESET, Q => Q_ring_s);
    U_RING_DF:  entity work.ring_counter_dataflow  port map (CLK => CLK, RESET => RESET, Q => Q_ring_df);
    U_JH:       entity work.johnson_counter        port map (CLK => CLK, RESET => RESET, Q => Q_jh);
    U_JH_STR:   entity work.johnson_counter_struct port map (CLK => CLK, RESET => RESET, Q => Q_jh_s);
    U_JH_DF:    entity work.johnson_counter_dataflow port map (CLK => CLK, RESET => RESET, Q => Q_jh_df);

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
        assert (Q_ring = "1000" and Q_ring_s = "1000" and Q_ring_df = "1000" and Q_jh = "0000" and Q_jh_s = "0000" and Q_jh_df = "0000")
            report "Reset failed" severity error;
        RESET <= '0';

        wait for CLK_PERIOD;
        assert (Q_ring = "0100" and Q_ring_s = "0100" and Q_ring_df = "0100" and Q_jh = "1000" and Q_jh_s = "1000" and Q_jh_df = "1000")
            report "Step 1 failed" severity error;

        wait for CLK_PERIOD;
        assert (Q_ring = "0010" and Q_ring_s = "0010" and Q_ring_df = "0010" and Q_jh = "1100" and Q_jh_s = "1100" and Q_jh_df = "1100")
            report "Step 2 failed" severity error;

        wait for CLK_PERIOD;
        assert (Q_ring = "0001" and Q_ring_s = "0001" and Q_ring_df = "0001" and Q_jh = "1110" and Q_jh_s = "1110" and Q_jh_df = "1110")
            report "Step 3 failed" severity error;

        wait for CLK_PERIOD;
        assert (Q_ring = "1000" and Q_ring_s = "1000" and Q_ring_df = "1000" and Q_jh = "1111" and Q_jh_s = "1111" and Q_jh_df = "1111")
            report "Step 4 failed" severity error;

        wait for CLK_PERIOD;
        assert (Q_jh = "0111" and Q_jh_s = "0111" and Q_jh_df = "0111")
            report "Johnson step 5 failed" severity error;

        report "Ring & Johnson Counters testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

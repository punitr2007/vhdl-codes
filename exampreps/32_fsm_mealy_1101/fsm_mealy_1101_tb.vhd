library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_mealy_1101_tb is
end fsm_mealy_1101_tb;

architecture Behavioral of fsm_mealy_1101_tb is
    signal CLK, RESET, X         : STD_LOGIC := '0';
    signal Z_behav, Z_struct, Z_df : STD_LOGIC;
    signal stop_clk              : BOOLEAN := false;
    constant CLK_PERIOD          : time := 10 ns;
begin
    UUT_BEHAV: entity work.fsm_mealy_1101
        port map (CLK => CLK, RESET => RESET, X => X, Z => Z_behav);

    UUT_STRUCT: entity work.fsm_mealy_1101_struct
        port map (CLK => CLK, RESET => RESET, X => X, Z => Z_struct);

    UUT_DF: entity work.fsm_mealy_1101_dataflow
        port map (CLK => CLK, RESET => RESET, X => X, Z => Z_df);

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

        -- Feed "1 1 0 1" -> Z should assert '1' when last '1' is present in S3
        X <= '1'; wait for CLK_PERIOD;
        assert (Z_behav = '0' and Z_struct = '0' and Z_df = '0') report "Unexpected Z at 1" severity error;

        X <= '1'; wait for CLK_PERIOD;
        assert (Z_behav = '0' and Z_struct = '0' and Z_df = '0') report "Unexpected Z at 11" severity error;

        X <= '0'; wait for CLK_PERIOD;
        assert (Z_behav = '0' and Z_struct = '0' and Z_df = '0') report "Unexpected Z at 110" severity error;

        X <= '1'; wait for 1 ns;
        assert (Z_behav = '1' and Z_struct = '1' and Z_df = '1') report "Expected Mealy Z='1' on 1101" severity error;
        wait for CLK_PERIOD - 1 ns;

        -- Overlapping "1 0 1" -> Z='1' again
        X <= '1'; wait for CLK_PERIOD;
        X <= '0'; wait for CLK_PERIOD;
        X <= '1'; wait for 1 ns;
        assert (Z_behav = '1' and Z_struct = '1' and Z_df = '1') report "Expected Mealy Z='1' on overlap 1101" severity error;
        wait for CLK_PERIOD - 1 ns;

        report "Mealy 1101 FSM (Behavioral + Structural) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

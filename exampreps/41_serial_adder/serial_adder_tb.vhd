library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity serial_adder_tb is
end serial_adder_tb;

architecture Behavioral of serial_adder_tb is
    signal CLK, RESET, A_IN, B_IN : STD_LOGIC := '0';
    signal SUM_bh, COUT_bh        : STD_LOGIC;
    signal SUM_st, COUT_st        : STD_LOGIC;
    signal SUM_df, COUT_df        : STD_LOGIC;
    signal stop_clk               : BOOLEAN := false;
    constant CLK_PERIOD           : time := 10 ns;
begin
    UUT_BEHAV: entity work.serial_adder
        port map (CLK => CLK, RESET => RESET, A_IN => A_IN, B_IN => B_IN, SUM => SUM_bh, COUT => COUT_bh);

    UUT_STRUCT: entity work.serial_adder_struct
        port map (CLK => CLK, RESET => RESET, A_IN => A_IN, B_IN => B_IN, SUM => SUM_st, COUT => COUT_st);

    UUT_DF: entity work.serial_adder_dataflow
        port map (CLK => CLK, RESET => RESET, A_IN => A_IN, B_IN => B_IN, SUM => SUM_df, COUT => COUT_df);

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
        -- Add A = 0101 (5) + B = 0011 (3) = 1000 (8), LSB first
        RESET <= '1'; wait for CLK_PERIOD;
        RESET <= '0';

        -- Bit 0: 1 + 1 + 0 = 0, carry=1
        A_IN <= '1'; B_IN <= '1'; wait for 1 ns;
        assert (SUM_bh = '0' and SUM_st = '0' and SUM_df = '0') report "Bit 0 sum failed" severity error;
        wait for CLK_PERIOD - 1 ns;

        -- Bit 1: 0 + 1 + 1 = 0, carry=1
        A_IN <= '0'; B_IN <= '1'; wait for 1 ns;
        assert (SUM_bh = '0' and SUM_st = '0' and SUM_df = '0') report "Bit 1 sum failed" severity error;
        wait for CLK_PERIOD - 1 ns;

        -- Bit 2: 1 + 0 + 1 = 0, carry=1
        A_IN <= '1'; B_IN <= '0'; wait for 1 ns;
        assert (SUM_bh = '0' and SUM_st = '0' and SUM_df = '0') report "Bit 2 sum failed" severity error;
        wait for CLK_PERIOD - 1 ns;

        -- Bit 3: 0 + 0 + 1 = 1, carry=0
        A_IN <= '0'; B_IN <= '0'; wait for 1 ns;
        assert (SUM_bh = '1' and SUM_st = '1' and SUM_df = '1') report "Bit 3 sum failed" severity error;
        wait for CLK_PERIOD - 1 ns;

        assert (COUT_bh = '0' and COUT_st = '0' and COUT_df = '0') report "Final carry failed" severity error;

        report "Serial Adder (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity siso_4bit_tb is
end siso_4bit_tb;

architecture Behavioral of siso_4bit_tb is
    signal CLK         : STD_LOGIC := '0';
    signal RESET       : STD_LOGIC := '0';
    signal SIN         : STD_LOGIC := '0';
    signal SOUT_behav  : STD_LOGIC;
    signal SOUT_struct : STD_LOGIC;
    signal SOUT_df     : STD_LOGIC;
    signal stop_clk    : BOOLEAN := false;
    constant CLK_PERIOD : time := 10 ns;
begin
    UUT_BEHAV: entity work.siso_4bit
        port map (CLK => CLK, RESET => RESET, SIN => SIN, SOUT => SOUT_behav);

    UUT_STRUCT: entity work.siso_4bit_struct
        port map (CLK => CLK, RESET => RESET, SIN => SIN, SOUT => SOUT_struct);

    UUT_DATAFLOW: entity work.siso_4bit_dataflow
        port map (CLK => CLK, RESET => RESET, SIN => SIN, SOUT => SOUT_df);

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
        -- Reset
        RESET <= '1'; wait for CLK_PERIOD;
        assert (SOUT_behav = '0' and SOUT_struct = '0' and SOUT_df = '0') report "Reset failed" severity error;
        RESET <= '0';

        -- Shift in "1011" LSB first (1, 1, 0, 1)
        SIN <= '1'; wait for CLK_PERIOD; -- reg = 1000
        SIN <= '1'; wait for CLK_PERIOD; -- reg = 1100
        SIN <= '0'; wait for CLK_PERIOD; -- reg = 0110
        SIN <= '1'; wait for CLK_PERIOD; -- reg = 1011, SOUT = 1

        assert (SOUT_behav = '1' and SOUT_struct = '1' and SOUT_df = '1') report "Expected SOUT='1' (bit 0)" severity error;
        SIN <= '0'; wait for CLK_PERIOD; -- reg = 0101, SOUT = 1
        assert (SOUT_behav = '1' and SOUT_struct = '1' and SOUT_df = '1') report "Expected SOUT='1' (bit 1)" severity error;
        wait for CLK_PERIOD;             -- reg = 0010, SOUT = 0
        assert (SOUT_behav = '0' and SOUT_struct = '0' and SOUT_df = '0') report "Expected SOUT='0' (bit 2)" severity error;
        wait for CLK_PERIOD;             -- reg = 0001, SOUT = 1
        assert (SOUT_behav = '1' and SOUT_struct = '1' and SOUT_df = '1') report "Expected SOUT='1' (bit 3)" severity error;

        report "4-bit SISO Shift Register (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bidir_shift_reg_tb is
end bidir_shift_reg_tb;

architecture Behavioral of bidir_shift_reg_tb is
    signal CLK, RESET, DIR, SIN : STD_LOGIC := '0';
    signal Q_beh, Q_str, Q_df   : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk             : BOOLEAN := false;
    constant CLK_PERIOD         : time := 10 ns;
begin
    UUT_BEH: entity work.bidir_shift_reg
        port map (CLK => CLK, RESET => RESET, DIR => DIR, SIN => SIN, Q => Q_beh);

    UUT_STR: entity work.bidir_shift_reg_struct
        port map (CLK => CLK, RESET => RESET, DIR => DIR, SIN => SIN, Q => Q_str);

    UUT_DF: entity work.bidir_shift_reg_dataflow
        port map (CLK => CLK, RESET => RESET, DIR => DIR, SIN => SIN, Q => Q_df);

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

        -- Shift right two 1s: 0000 -> 1000 -> 1100
        DIR <= '1'; SIN <= '1'; wait for CLK_PERIOD;
        assert (Q_beh = "1000" and Q_str = "1000" and Q_df = "1000") report "Shift right 1 failed" severity error;
        wait for CLK_PERIOD;
        assert (Q_beh = "1100" and Q_str = "1100" and Q_df = "1100") report "Shift right 2 failed" severity error;

        -- Shift left a 0: 1100 -> 1000
        DIR <= '0'; SIN <= '0'; wait for CLK_PERIOD;
        assert (Q_beh = "1000" and Q_str = "1000" and Q_df = "1000") report "Shift left failed" severity error;

        report "Bidirectional Shift Register testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity piso_4bit_tb is
end piso_4bit_tb;

architecture Behavioral of piso_4bit_tb is
    signal CLK, RESET, LOAD        : STD_LOGIC := '0';
    signal SOUT_beh, SOUT_str, SOUT_df : STD_LOGIC;
    signal PIN                     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal stop_clk                : BOOLEAN := false;
    constant CLK_PERIOD            : time := 10 ns;
begin
    UUT_BEH: entity work.piso_4bit
        port map (CLK => CLK, RESET => RESET, LOAD => LOAD, PIN => PIN, SOUT => SOUT_beh);

    UUT_STR: entity work.piso_4bit_struct
        port map (CLK => CLK, RESET => RESET, LOAD => LOAD, PIN => PIN, SOUT => SOUT_str);

    UUT_DF: entity work.piso_4bit_dataflow
        port map (CLK => CLK, RESET => RESET, LOAD => LOAD, PIN => PIN, SOUT => SOUT_df);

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
        assert (SOUT_beh = '0' and SOUT_str = '0' and SOUT_df = '0') report "Reset failed" severity error;
        RESET <= '0';

        LOAD <= '1'; PIN <= "1010"; wait for CLK_PERIOD;
        assert (SOUT_beh = '0' and SOUT_str = '0' and SOUT_df = '0') report "Expected bit 0 = '0'" severity error;

        LOAD <= '0';
        wait for CLK_PERIOD; assert (SOUT_beh = '1' and SOUT_str = '1' and SOUT_df = '1') report "Expected bit 1 = '1'" severity error;
        wait for CLK_PERIOD; assert (SOUT_beh = '0' and SOUT_str = '0' and SOUT_df = '0') report "Expected bit 2 = '0'" severity error;
        wait for CLK_PERIOD; assert (SOUT_beh = '1' and SOUT_str = '1' and SOUT_df = '1') report "Expected bit 3 = '1'" severity error;

        report "4-bit PISO Shift Register testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

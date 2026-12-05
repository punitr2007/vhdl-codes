library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sipo_4bit_tb is
end sipo_4bit_tb;

architecture Behavioral of sipo_4bit_tb is
    signal CLK, RESET, SIN  : STD_LOGIC := '0';
    signal POUT_beh         : STD_LOGIC_VECTOR(3 downto 0);
    signal POUT_str         : STD_LOGIC_VECTOR(3 downto 0);
    signal POUT_df          : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk         : BOOLEAN := false;
    constant CLK_PERIOD     : time := 10 ns;
begin
    UUT_BEH: entity work.sipo_4bit
        port map (CLK => CLK, RESET => RESET, SIN => SIN, POUT => POUT_beh);

    UUT_STR: entity work.sipo_4bit_struct
        port map (CLK => CLK, RESET => RESET, SIN => SIN, POUT => POUT_str);

    UUT_DF: entity work.sipo_4bit_dataflow
        port map (CLK => CLK, RESET => RESET, SIN => SIN, POUT => POUT_df);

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
        assert (POUT_beh = "0000" and POUT_str = "0000" and POUT_df = "0000") report "Reset failed" severity error;
        RESET <= '0';

        -- Shift in 1, 0, 1, 1 -> final POUT = "1101"
        SIN <= '1'; wait for CLK_PERIOD;
        SIN <= '0'; wait for CLK_PERIOD;
        SIN <= '1'; wait for CLK_PERIOD;
        SIN <= '1'; wait for CLK_PERIOD;
        assert (POUT_beh = "1101" and POUT_str = "1101" and POUT_df = "1101") report "SIPO output mismatch" severity error;

        report "4-bit SIPO Shift Register testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

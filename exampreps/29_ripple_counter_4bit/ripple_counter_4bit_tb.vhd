library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ripple_counter_4bit_tb is
end ripple_counter_4bit_tb;

architecture Behavioral of ripple_counter_4bit_tb is
    signal CLK, RESET   : STD_LOGIC := '0';
    signal Q_beh, Q_str, Q_df : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk     : BOOLEAN := false;
    constant CLK_PERIOD : time := 10 ns;
begin
    UUT_BEH: entity work.ripple_counter_4bit
        port map (CLK => CLK, RESET => RESET, Q => Q_beh);

    UUT_STR: entity work.ripple_counter_4bit_struct
        port map (CLK => CLK, RESET => RESET, Q => Q_str);

    UUT_DF: entity work.ripple_counter_4bit_dataflow
        port map (CLK => CLK, RESET => RESET, Q => Q_df);

    clk_proc: process
    begin
        while not stop_clk loop
            CLK <= '1'; wait for CLK_PERIOD / 2;
            CLK <= '0'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
    begin
        RESET <= '1'; wait for CLK_PERIOD;
        assert (Q_beh = "0000" and Q_str = "0000" and Q_df = "0000") report "Reset failed" severity error;
        RESET <= '0';

        for i in 1 to 15 loop
            wait for CLK_PERIOD;
            assert (to_integer(unsigned(Q_beh)) = i and to_integer(unsigned(Q_str)) = i and to_integer(unsigned(Q_df)) = i)
                report "Ripple counter mismatch at " & integer'image(i) severity error;
        end loop;

        wait for CLK_PERIOD;
        assert (Q_beh = "0000" and Q_str = "0000" and Q_df = "0000") report "Wrap to 0000 failed" severity error;

        report "4-bit Ripple Counter testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

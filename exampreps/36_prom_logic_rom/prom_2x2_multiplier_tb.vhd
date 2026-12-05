library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity prom_2x2_multiplier_tb is
end prom_2x2_multiplier_tb;

architecture Behavioral of prom_2x2_multiplier_tb is
    signal ADDR                     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal DOUT_behav, DOUT_struct, DOUT_df : STD_LOGIC_VECTOR(3 downto 0);
begin
    UUT_BEHAV: entity work.prom_2x2_multiplier
        port map (ADDR => ADDR, DOUT => DOUT_behav);

    UUT_STRUCT: entity work.prom_2x2_multiplier_struct
        port map (ADDR => ADDR, DOUT => DOUT_struct);

    UUT_DF: entity work.prom_2x2_multiplier_dataflow
        port map (ADDR => ADDR, DOUT => DOUT_df);

    stim_proc: process
    begin
        for a_i in 0 to 3 loop
            for b_i in 0 to 3 loop
                ADDR <= std_logic_vector(to_unsigned(a_i * 4 + b_i, 4));
                wait for 10 ns;
                assert (to_integer(unsigned(DOUT_behav)) = a_i * b_i)
                    report "PROM 2x2 multiplier (behav) mismatch" severity error;
                assert (to_integer(unsigned(DOUT_struct)) = a_i * b_i)
                    report "PROM 2x2 multiplier (struct) mismatch" severity error;
                assert (to_integer(unsigned(DOUT_df)) = a_i * b_i)
                    report "PROM 2x2 multiplier (dataflow) mismatch" severity error;
            end loop;
        end loop;
        report "PROM 2x2 Multiplier (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

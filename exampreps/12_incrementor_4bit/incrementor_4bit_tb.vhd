library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity incrementor_4bit_tb is
end incrementor_4bit_tb;

architecture Behavioral of incrementor_4bit_tb is
    signal A           : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal INC         : STD_LOGIC := '0';
    signal S_df, S_bh, S_st       : STD_LOGIC_VECTOR(3 downto 0);
    signal COUT_df, COUT_bh, COUT_st : STD_LOGIC;
begin
    UUT_DF: entity work.incrementor_4bit
        port map (A => A, INC => INC, S => S_df, COUT => COUT_df);
    UUT_BH: entity work.incrementor_4bit_behav
        port map (A => A, INC => INC, S => S_bh, COUT => COUT_bh);
    UUT_ST: entity work.incrementor_4bit_struct
        port map (A => A, INC => INC, S => S_st, COUT => COUT_st);

    stim_proc: process
        variable expected : unsigned(4 downto 0);
    begin
        for i in 0 to 15 loop
            A <= std_logic_vector(to_unsigned(i, 4));
            INC <= '0'; wait for 5 ns;
            assert (S_df = A and COUT_df = '0') report "Dataflow pass-through failed" severity error;
            assert (S_bh = A and COUT_bh = '0') report "Behavioral pass-through failed" severity error;
            assert (S_st = A and COUT_st = '0') report "Structural pass-through failed" severity error;

            INC <= '1'; wait for 5 ns;
            expected := to_unsigned(i + 1, 5);
            assert (COUT_df = expected(4) and S_df = std_logic_vector(expected(3 downto 0)))
                report "Dataflow increment failed" severity error;
            assert (COUT_bh = expected(4) and S_bh = std_logic_vector(expected(3 downto 0)))
                report "Behavioral increment failed" severity error;
            assert (COUT_st = expected(4) and S_st = std_logic_vector(expected(3 downto 0)))
                report "Structural increment failed" severity error;
        end loop;
        report "4-bit Incrementor testbench passed (Dataflow, Behavioral, Structural)!" severity note;
        wait;
    end process;
end Behavioral;

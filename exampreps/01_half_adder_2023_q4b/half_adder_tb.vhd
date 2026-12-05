library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder_tb is
end half_adder_tb;

architecture Behavioral of half_adder_tb is
    signal A, B           : STD_LOGIC := '0';
    signal S_beh, C_beh   : STD_LOGIC;
    signal S_str, C_str   : STD_LOGIC;
    signal S_df, C_df     : STD_LOGIC;
begin
    UUT_BEHAV: entity work.half_adder_behav
        port map (A => A, B => B, S => S_beh, C => C_beh);

    UUT_STRUCT: entity work.half_adder_struct
        port map (A => A, B => B, S => S_str, C => C_str);

    UUT_DATAFLOW: entity work.half_adder_dataflow
        port map (A => A, B => B, S => S_df, C => C_df);

    stim_proc: process
    begin
        A <= '0'; B <= '0'; wait for 10 ns;
        assert (S_beh = '0' and C_beh = '0' and S_str = '0' and C_str = '0' and S_df = '0' and C_df = '0')
            report "Failed for A=0, B=0" severity error;

        A <= '0'; B <= '1'; wait for 10 ns;
        assert (S_beh = '1' and C_beh = '0' and S_str = '1' and C_str = '0' and S_df = '1' and C_df = '0')
            report "Failed for A=0, B=1" severity error;

        A <= '1'; B <= '0'; wait for 10 ns;
        assert (S_beh = '1' and C_beh = '0' and S_str = '1' and C_str = '0' and S_df = '1' and C_df = '0')
            report "Failed for A=1, B=0" severity error;

        A <= '1'; B <= '1'; wait for 10 ns;
        assert (S_beh = '0' and C_beh = '1' and S_str = '0' and C_str = '1' and S_df = '0' and C_df = '1')
            report "Failed for A=1, B=1" severity error;

        report "Half Adder (Behavioral, Structural & Dataflow) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

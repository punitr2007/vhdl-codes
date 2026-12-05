library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity latches_tb is
end latches_tb;

architecture Behavioral of latches_tb is
    component sr_latch
        Port (S, R, EN : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component sr_latch_struct
        Port (S, R, EN : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component sr_latch_dataflow
        Port (S, R, EN : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component d_latch
        Port (D, EN : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component d_latch_struct
        Port (D, EN : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component d_latch_dataflow
        Port (D, EN : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    signal S, R, D, EN         : STD_LOGIC := '0';
    signal Q_sr, QB_sr         : STD_LOGIC;
    signal Q_sr_str, QB_sr_str : STD_LOGIC;
    signal Q_sr_df, QB_sr_df   : STD_LOGIC;
    signal Q_d, QB_d           : STD_LOGIC;
    signal Q_d_str, QB_d_str   : STD_LOGIC;
    signal Q_d_df, QB_d_df     : STD_LOGIC;
begin
    U_SR:     sr_latch          port map (S => S, R => R, EN => EN, Q => Q_sr,     Q_BAR => QB_sr);
    U_SR_STR: sr_latch_struct   port map (S => S, R => R, EN => EN, Q => Q_sr_str, Q_BAR => QB_sr_str);
    U_SR_DF:  sr_latch_dataflow port map (S => S, R => R, EN => EN, Q => Q_sr_df,  Q_BAR => QB_sr_df);
    U_D:      d_latch           port map (D => D, EN => EN, Q => Q_d,     Q_BAR => QB_d);
    U_D_STR:  d_latch_struct    port map (D => D, EN => EN, Q => Q_d_str, Q_BAR => QB_d_str);
    U_D_DF:   d_latch_dataflow  port map (D => D, EN => EN, Q => Q_d_df,  Q_BAR => QB_d_df);

    stim_proc: process
    begin
        -- SR Latch tests
        EN <= '1'; S <= '1'; R <= '0'; wait for 10 ns;
        assert (Q_sr = '1' and QB_sr = '0' and Q_sr_str = '1' and QB_sr_str = '0' and Q_sr_df = '1' and QB_sr_df = '0')
            report "SR Latch Set failed" severity error;

        EN <= '0'; S <= '0'; R <= '1'; wait for 10 ns; -- Hold when EN=0
        assert (Q_sr = '1' and Q_sr_str = '1' and QB_sr_str = '0' and Q_sr_df = '1' and QB_sr_df = '0')
            report "SR Latch Hold failed" severity error;

        EN <= '1'; S <= '0'; R <= '1'; wait for 10 ns;
        assert (Q_sr = '0' and QB_sr = '1' and Q_sr_str = '0' and QB_sr_str = '1' and Q_sr_df = '0' and QB_sr_df = '1')
            report "SR Latch Reset failed" severity error;

        -- D Latch tests
        EN <= '1'; D <= '1'; wait for 10 ns;
        assert (Q_d = '1' and QB_d = '0' and Q_d_str = '1' and QB_d_str = '0' and Q_d_df = '1' and QB_d_df = '0')
            report "D Latch Transparent 1 failed" severity error;

        EN <= '0'; D <= '0'; wait for 10 ns;
        assert (Q_d = '1' and Q_d_str = '1' and QB_d_str = '0' and Q_d_df = '1' and QB_d_df = '0')
            report "D Latch Hold failed" severity error;

        EN <= '1'; wait for 10 ns;
        assert (Q_d = '0' and QB_d = '1' and Q_d_str = '0' and QB_d_str = '1' and Q_d_df = '0' and QB_d_df = '1')
            report "D Latch Transparent 0 failed" severity error;

        report "SR & D Latches testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        wait;
    end process;
end Behavioral;

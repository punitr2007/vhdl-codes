library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flipflops_tb is
end flipflops_tb;

architecture Behavioral of flipflops_tb is
    component d_flipflop
        Port (D, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component d_flipflop_struct
        Port (D, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component d_flipflop_dataflow
        Port (D, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component sr_flipflop
        Port (S, R, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component sr_flipflop_struct
        Port (S, R, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component sr_flipflop_dataflow
        Port (S, R, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component t_flipflop
        Port (T, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component t_flipflop_struct
        Port (T, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component t_flipflop_dataflow
        Port (T, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    signal CLK, RESET, D, S, R, T                  : STD_LOGIC := '0';
    signal Qd, Qdb, Qsr, Qsrb, Qt, Qtb             : STD_LOGIC;
    signal Qd_s, Qdb_s, Qsr_s, Qsrb_s, Qt_s, Qtb_s : STD_LOGIC;
    signal Qd_d, Qdb_d, Qsr_d, Qsrb_d, Qt_d, Qtb_d : STD_LOGIC;
    signal stop_clk                                : BOOLEAN := false;
    constant CLK_PERIOD                            : time := 10 ns;
begin
    U_D:      d_flipflop           port map (D => D, CLK => CLK, RESET => RESET, Q => Qd,    Q_BAR => Qdb);
    U_D_STR:  d_flipflop_struct    port map (D => D, CLK => CLK, RESET => RESET, Q => Qd_s,  Q_BAR => Qdb_s);
    U_D_DF:   d_flipflop_dataflow  port map (D => D, CLK => CLK, RESET => RESET, Q => Qd_d,  Q_BAR => Qdb_d);
    U_SR:     sr_flipflop          port map (S => S, R => R, CLK => CLK, RESET => RESET, Q => Qsr,   Q_BAR => Qsrb);
    U_SR_STR: sr_flipflop_struct   port map (S => S, R => R, CLK => CLK, RESET => RESET, Q => Qsr_s, Q_BAR => Qsrb_s);
    U_SR_DF:  sr_flipflop_dataflow port map (S => S, R => R, CLK => CLK, RESET => RESET, Q => Qsr_d, Q_BAR => Qsrb_d);
    U_T:      t_flipflop           port map (T => T, CLK => CLK, RESET => RESET, Q => Qt,    Q_BAR => Qtb);
    U_T_STR:  t_flipflop_struct    port map (T => T, CLK => CLK, RESET => RESET, Q => Qt_s,  Q_BAR => Qtb_s);
    U_T_DF:   t_flipflop_dataflow  port map (T => T, CLK => CLK, RESET => RESET, Q => Qt_d,  Q_BAR => Qtb_d);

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
        assert (Qd = '0' and Qd_s = '0' and Qd_d = '0' and Qsr = '0' and Qsr_s = '0' and Qsr_d = '0' and Qt = '0' and Qt_s = '0' and Qt_d = '0')
            report "Reset failed" severity error;
        RESET <= '0';

        D <= '1'; S <= '1'; R <= '0'; T <= '1'; wait for CLK_PERIOD;
        assert (Qd = '1' and Qd_s = '1' and Qd_d = '1' and Qsr = '1' and Qsr_s = '1' and Qsr_d = '1' and Qt = '1' and Qt_s = '1' and Qt_d = '1')
            report "Cycle 1 failed" severity error;

        D <= '0'; S <= '0'; R <= '0'; T <= '1'; wait for CLK_PERIOD;
        assert (Qd = '0' and Qd_s = '0' and Qd_d = '0' and Qsr = '1' and Qsr_s = '1' and Qsr_d = '1' and Qt = '0' and Qt_s = '0' and Qt_d = '0')
            report "Cycle 2 failed" severity error;

        S <= '0'; R <= '1'; T <= '0'; wait for CLK_PERIOD;
        assert (Qsr = '0' and Qsr_s = '0' and Qsr_d = '0' and Qt = '0' and Qt_s = '0' and Qt_d = '0')
            report "Cycle 3 failed" severity error;

        report "D, SR, and T Flip-Flops testbench passed (Behavioral, Structural, Dataflow)!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

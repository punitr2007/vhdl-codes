library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pipo_universal_tb is
end pipo_universal_tb;

architecture Behavioral of pipo_universal_tb is
    component pipo_4bit
        Port (
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
            POUT  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component pipo_4bit_struct
        Port (
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
            POUT  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component universal_shift_reg_4bit
        Port (
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            SEL   : in  STD_LOGIC_VECTOR(1 downto 0);
            SIN_R : in  STD_LOGIC;
            SIN_L : in  STD_LOGIC;
            PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
            Q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component universal_shift_reg_4bit_struct
        Port (
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            SEL   : in  STD_LOGIC_VECTOR(1 downto 0);
            SIN_R : in  STD_LOGIC;
            SIN_L : in  STD_LOGIC;
            PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
            Q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component pipo_4bit_dataflow
        Port (
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
            POUT  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component universal_shift_reg_4bit_dataflow
        Port (
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            SEL   : in  STD_LOGIC_VECTOR(1 downto 0);
            SIN_R : in  STD_LOGIC;
            SIN_L : in  STD_LOGIC;
            PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
            Q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal CLK, RESET, SIN_R, SIN_L : STD_LOGIC := '0';
    signal SEL                      : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal PIN                      : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal POUT_bh, POUT_st, POUT_df : STD_LOGIC_VECTOR(3 downto 0);
    signal Q_uni_bh, Q_uni_st, Q_uni_df : STD_LOGIC_VECTOR(3 downto 0);
    signal stop_clk                 : BOOLEAN := false;
    constant CLK_PERIOD             : time := 10 ns;
begin
    U_PIPO_BH: pipo_4bit
        port map (CLK => CLK, RESET => RESET, PIN => PIN, POUT => POUT_bh);
    U_PIPO_ST: pipo_4bit_struct
        port map (CLK => CLK, RESET => RESET, PIN => PIN, POUT => POUT_st);
    U_PIPO_DF: pipo_4bit_dataflow
        port map (CLK => CLK, RESET => RESET, PIN => PIN, POUT => POUT_df);

    U_UNI_BH: universal_shift_reg_4bit
        port map (CLK => CLK, RESET => RESET, SEL => SEL, SIN_R => SIN_R, SIN_L => SIN_L, PIN => PIN, Q => Q_uni_bh);
    U_UNI_ST: universal_shift_reg_4bit_struct
        port map (CLK => CLK, RESET => RESET, SEL => SEL, SIN_R => SIN_R, SIN_L => SIN_L, PIN => PIN, Q => Q_uni_st);
    U_UNI_DF: universal_shift_reg_4bit_dataflow
        port map (CLK => CLK, RESET => RESET, SEL => SEL, SIN_R => SIN_R, SIN_L => SIN_L, PIN => PIN, Q => Q_uni_df);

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
        assert (POUT_bh = "0000" and POUT_st = "0000" and POUT_df = "0000" and
                Q_uni_bh = "0000" and Q_uni_st = "0000" and Q_uni_df = "0000")
            report "Reset failed" severity error;
        RESET <= '0';

        -- Parallel load "1010"
        SEL <= "11"; PIN <= "1010"; wait for CLK_PERIOD;
        assert (POUT_bh = "1010" and POUT_st = "1010" and POUT_df = "1010" and
                Q_uni_bh = "1010" and Q_uni_st = "1010" and Q_uni_df = "1010")
            report "Parallel load failed" severity error;

        -- Hold
        SEL <= "00"; PIN <= "0101"; wait for CLK_PERIOD;
        assert (Q_uni_bh = "1010" and Q_uni_st = "1010" and Q_uni_df = "1010") report "Hold failed" severity error;

        -- Shift Right with SIN_R='1': 1010 -> 1101
        SEL <= "01"; SIN_R <= '1'; wait for CLK_PERIOD;
        assert (Q_uni_bh = "1101" and Q_uni_st = "1101" and Q_uni_df = "1101") report "Shift right failed" severity error;

        -- Shift Left with SIN_L='0': 1101 -> 1010
        SEL <= "10"; SIN_L <= '0'; wait for CLK_PERIOD;
        assert (Q_uni_bh = "1010" and Q_uni_st = "1010" and Q_uni_df = "1010") report "Shift left failed" severity error;

        report "PIPO & Universal Shift Register (Behavioral + Structural + Dataflow) testbench passed!" severity note;
        stop_clk <= true;
        wait;
    end process;
end Behavioral;

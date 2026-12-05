library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parity_gen_checker_4bit_tb is
end parity_gen_checker_4bit_tb;

architecture Behavioral of parity_gen_checker_4bit_tb is
    signal D                                 : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal P_IN                              : STD_LOGIC := '0';
    signal P_EVEN_df, P_ODD_df, ERR_EV_df    : STD_LOGIC;
    signal P_EVEN_bh, P_ODD_bh, ERR_EV_bh    : STD_LOGIC;
    signal P_EVEN_st, P_ODD_st, ERR_EV_st    : STD_LOGIC;
begin
    UUT_DF: entity work.parity_gen_checker_4bit
        port map (D => D, P_IN => P_IN, P_EVEN => P_EVEN_df, P_ODD => P_ODD_df, ERR_EV => ERR_EV_df);

    UUT_BEHAV: entity work.parity_gen_checker_4bit_behav
        port map (D => D, P_IN => P_IN, P_EVEN => P_EVEN_bh, P_ODD => P_ODD_bh, ERR_EV => ERR_EV_bh);

    UUT_STRUCT: entity work.parity_gen_checker_4bit_struct
        port map (D => D, P_IN => P_IN, P_EVEN => P_EVEN_st, P_ODD => P_ODD_st, ERR_EV => ERR_EV_st);

    stim_proc: process
    begin
        -- "1010" has two 1s -> P_EVEN=0, P_ODD=1
        D <= "1010"; P_IN <= '0'; wait for 10 ns;
        assert (P_EVEN_df = '0' and P_ODD_df = '1' and ERR_EV_df = '0') report "Dataflow 1010 no error failed" severity error;
        assert (P_EVEN_bh = '0' and P_ODD_bh = '1' and ERR_EV_bh = '0') report "Behavioral 1010 no error failed" severity error;
        assert (P_EVEN_st = '0' and P_ODD_st = '1' and ERR_EV_st = '0') report "Structural 1010 no error failed" severity error;

        -- Inject parity error
        P_IN <= '1'; wait for 10 ns;
        assert (ERR_EV_df = '1' and ERR_EV_bh = '1' and ERR_EV_st = '1') report "Failed error detection" severity error;

        -- "1011" has three 1s -> P_EVEN=1, P_ODD=0
        D <= "1011"; P_IN <= '1'; wait for 10 ns;
        assert (P_EVEN_df = '1' and P_ODD_df = '0' and ERR_EV_df = '0') report "Dataflow 1011 no error failed" severity error;
        assert (P_EVEN_bh = '1' and P_ODD_bh = '0' and ERR_EV_bh = '0') report "Behavioral 1011 no error failed" severity error;
        assert (P_EVEN_st = '1' and P_ODD_st = '0' and ERR_EV_st = '0') report "Structural 1011 no error failed" severity error;

        report "4-bit Parity Generator & Checker (Dataflow + Behavioral + Structural) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

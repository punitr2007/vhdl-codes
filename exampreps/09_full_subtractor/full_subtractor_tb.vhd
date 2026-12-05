library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity full_subtractor_tb is
end full_subtractor_tb;

architecture Behavioral of full_subtractor_tb is
    signal A, B, BIN                  : STD_LOGIC := '0';
    signal DIFF_df, BOUT_df           : STD_LOGIC;
    signal DIFF_behav, BOUT_behav     : STD_LOGIC;
    signal DIFF_struct, BOUT_struct   : STD_LOGIC;
begin
    UUT_DF: entity work.full_subtractor
        port map (A => A, B => B, BIN => BIN, DIFF => DIFF_df, BOUT => BOUT_df);

    UUT_BEHAV: entity work.full_subtractor_behav
        port map (A => A, B => B, BIN => BIN, DIFF => DIFF_behav, BOUT => BOUT_behav);

    UUT_STRUCT: entity work.full_subtractor_struct
        port map (A => A, B => B, BIN => BIN, DIFF => DIFF_struct, BOUT => BOUT_struct);

    stim_proc: process
        variable vec      : unsigned(2 downto 0);
        variable res      : integer;
        variable exp_diff : STD_LOGIC;
        variable exp_bout : STD_LOGIC;
    begin
        for i in 0 to 7 loop
            vec := to_unsigned(i, 3);
            A   <= vec(2);
            B   <= vec(1);
            BIN <= vec(0);
            wait for 10 ns;
            res := to_integer(unsigned'(0 => A)) - to_integer(unsigned'(0 => B)) - to_integer(unsigned'(0 => BIN));
            if res < 0 then
                exp_bout := '1';
                res := res + 2;
            else
                exp_bout := '0';
            end if;
            if (res mod 2) = 1 then
                exp_diff := '1';
            else
                exp_diff := '0';
            end if;

            assert (BOUT_df = exp_bout and BOUT_behav = exp_bout and BOUT_struct = exp_bout)
                report "BOUT mismatch" severity error;
            assert (DIFF_df = exp_diff and DIFF_behav = exp_diff and DIFF_struct = exp_diff)
                report "DIFF mismatch" severity error;
        end loop;
        report "Full Subtractor (Dataflow + Behavioral + Structural) testbench passed!" severity note;
        wait;
    end process;
end Behavioral;

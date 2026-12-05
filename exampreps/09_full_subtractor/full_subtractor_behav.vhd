library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity full_subtractor_behav is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        BIN  : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BOUT : out STD_LOGIC
    );
end full_subtractor_behav;

architecture Behavioral of full_subtractor_behav is
begin
    process(A, B, BIN)
        variable diff_v : integer;
    begin
        diff_v := to_integer(unsigned'(0 => A)) - to_integer(unsigned'(0 => B)) - to_integer(unsigned'(0 => BIN));
        if diff_v < 0 then
            BOUT <= '1';
            diff_v := diff_v + 2;
        else
            BOUT <= '0';
        end if;
        if (diff_v mod 2) = 1 then
            DIFF <= '1';
        else
            DIFF <= '0';
        end if;
    end process;
end Behavioral;

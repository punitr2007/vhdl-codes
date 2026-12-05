library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_subtractor_behav is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BORR : out STD_LOGIC
    );
end half_subtractor_behav;

architecture Behavioral of half_subtractor_behav is
begin
    process(A, B)
    begin
        if (A = '0' and B = '0') then
            DIFF <= '0'; BORR <= '0';
        elsif (A = '0' and B = '1') then
            DIFF <= '1'; BORR <= '1';
        elsif (A = '1' and B = '0') then
            DIFF <= '1'; BORR <= '0';
        else
            DIFF <= '0'; BORR <= '0';
        end if;
    end process;
end Behavioral;

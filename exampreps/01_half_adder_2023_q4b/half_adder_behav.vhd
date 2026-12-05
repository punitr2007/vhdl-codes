-- 2023 Paper Q4(b) - Half Adder (Behavioral Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder_behav is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        S : out STD_LOGIC;
        C : out STD_LOGIC
    );
end half_adder_behav;

architecture Behavioral of half_adder_behav is
begin
    process(A, B)
    begin
        if (A = '0' and B = '0') then
            S <= '0';
            C <= '0';
        elsif (A = '0' and B = '1') then
            S <= '1';
            C <= '0';
        elsif (A = '1' and B = '0') then
            S <= '1';
            C <= '0';
        else
            S <= '0';
            C <= '1';
        end if;
    end process;
end Behavioral;

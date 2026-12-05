-- Full Adder using Behavioral Modeling
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_behav is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC;
        COUT : out STD_LOGIC
    );
end full_adder_behav;

architecture Behavioral of full_adder_behav is
begin
    process(A, B, CIN)
    begin
        SUM  <= A xor B xor CIN;
        COUT <= (A and B) or (B and CIN) or (A and CIN);
    end process;
end Behavioral;

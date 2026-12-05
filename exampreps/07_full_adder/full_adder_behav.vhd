library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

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
        variable res : unsigned(1 downto 0);
    begin
        res := ('0' & A) + ('0' & B) + ('0' & CIN);
        SUM  <= res(0);
        COUT <= res(1);
    end process;
end Behavioral;

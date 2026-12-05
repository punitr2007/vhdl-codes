-- 4-bit Parallel Adder/Subtractor (Behavioral Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity adder_subtractor_4bit_behav is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        M    : in  STD_LOGIC; -- '0' = Add, '1' = Subtract
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end adder_subtractor_4bit_behav;

architecture Behavioral of adder_subtractor_4bit_behav is
begin
    process(A, B, M)
        variable res : unsigned(4 downto 0);
    begin
        if (M = '0') then
            res := resize(unsigned(A), 5) + resize(unsigned(B), 5);
        else
            res := resize(unsigned(A), 5) + resize(unsigned(not B), 5) + 1;
        end if;
        SUM  <= std_logic_vector(res(3 downto 0));
        COUT <= res(4);
    end process;
end Behavioral;

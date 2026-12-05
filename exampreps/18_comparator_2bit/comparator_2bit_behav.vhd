library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparator_2bit_behav is
    Port (
        A  : in  STD_LOGIC_VECTOR(1 downto 0);
        B  : in  STD_LOGIC_VECTOR(1 downto 0);
        GT : out STD_LOGIC; -- A > B
        EQ : out STD_LOGIC; -- A = B
        LT : out STD_LOGIC  -- A < B
    );
end comparator_2bit_behav;

architecture Behavioral of comparator_2bit_behav is
begin
    process(A, B)
    begin
        GT <= '0';
        EQ <= '0';
        LT <= '0';
        if unsigned(A) > unsigned(B) then
            GT <= '1';
        elsif unsigned(A) = unsigned(B) then
            EQ <= '1';
        else
            LT <= '1';
        end if;
    end process;
end Behavioral;

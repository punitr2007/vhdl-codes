library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity incrementor_4bit_behav is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        INC  : in  STD_LOGIC; -- '1' to increment by 1
        S    : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end incrementor_4bit_behav;

architecture Behavioral of incrementor_4bit_behav is
begin
    process(A, INC)
        variable res : unsigned(4 downto 0);
    begin
        if INC = '1' then
            res := ('0' & unsigned(A)) + 1;
        else
            res := '0' & unsigned(A);
        end if;
        COUT <= res(4);
        S    <= std_logic_vector(res(3 downto 0));
    end process;
end Behavioral;

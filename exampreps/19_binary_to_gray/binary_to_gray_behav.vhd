library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binary_to_gray_behav is
    Port (
        B : in  STD_LOGIC_VECTOR(3 downto 0);
        G : out STD_LOGIC_VECTOR(3 downto 0)
    );
end binary_to_gray_behav;

architecture Behavioral of binary_to_gray_behav is
begin
    process(B)
    begin
        G(3) <= B(3);
        for i in 2 downto 0 loop
            G(i) <= B(i + 1) xor B(i);
        end loop;
    end process;
end Behavioral;

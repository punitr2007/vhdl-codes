library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gray_to_binary_behav is
    Port (
        G : in  STD_LOGIC_VECTOR(3 downto 0);
        B : out STD_LOGIC_VECTOR(3 downto 0)
    );
end gray_to_binary_behav;

architecture Behavioral of gray_to_binary_behav is
begin
    process(G)
        variable b_tmp : STD_LOGIC_VECTOR(3 downto 0);
    begin
        b_tmp(3) := G(3);
        for i in 2 downto 0 loop
            b_tmp(i) := b_tmp(i + 1) xor G(i);
        end loop;
        B <= b_tmp;
    end process;
end Behavioral;

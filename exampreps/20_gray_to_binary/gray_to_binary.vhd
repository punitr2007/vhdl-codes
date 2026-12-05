library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gray_to_binary is
    Port (
        G : in  STD_LOGIC_VECTOR(3 downto 0);
        B : out STD_LOGIC_VECTOR(3 downto 0)
    );
end gray_to_binary;

architecture Dataflow of gray_to_binary is
    signal b_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    b_int(3) <= G(3);
    b_int(2) <= b_int(3) xor G(2);
    b_int(1) <= b_int(2) xor G(1);
    b_int(0) <= b_int(1) xor G(0);
    B <= b_int;
end Dataflow;

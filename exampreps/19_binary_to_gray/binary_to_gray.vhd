library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binary_to_gray is
    Port (
        B : in  STD_LOGIC_VECTOR(3 downto 0);
        G : out STD_LOGIC_VECTOR(3 downto 0)
    );
end binary_to_gray;

architecture Dataflow of binary_to_gray is
begin
    G(3) <= B(3);
    G(2) <= B(3) xor B(2);
    G(1) <= B(2) xor B(1);
    G(0) <= B(1) xor B(0);
end Dataflow;

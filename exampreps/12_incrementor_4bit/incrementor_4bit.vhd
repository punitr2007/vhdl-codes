library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity incrementor_4bit is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        INC  : in  STD_LOGIC; -- '1' to increment by 1
        S    : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end incrementor_4bit;

architecture Dataflow of incrementor_4bit is
    signal C : STD_LOGIC_VECTOR(4 downto 0);
begin
    C(0) <= INC;
    S(0) <= A(0) xor C(0); C(1) <= A(0) and C(0);
    S(1) <= A(1) xor C(1); C(2) <= A(1) and C(1);
    S(2) <= A(2) xor C(2); C(3) <= A(2) and C(2);
    S(3) <= A(3) xor C(3); C(4) <= A(3) and C(3);
    COUT <= C(4);
end Dataflow;

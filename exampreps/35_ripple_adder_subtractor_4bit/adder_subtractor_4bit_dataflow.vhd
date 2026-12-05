-- 4-bit Parallel Adder/Subtractor (M=0 -> A+B, M=1 -> A-B via 2's complement) - Dataflow Modeling
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_subtractor_4bit_dataflow is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        M    : in  STD_LOGIC; -- '0' = Add, '1' = Subtract
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end adder_subtractor_4bit_dataflow;

architecture Dataflow of adder_subtractor_4bit_dataflow is
    signal b_mod : STD_LOGIC_VECTOR(3 downto 0);
    signal c     : STD_LOGIC_VECTOR(4 downto 0);
begin
    b_mod         <= B xor (M & M & M & M);
    c(0)          <= M;
    SUM           <= A xor b_mod xor c(3 downto 0);
    c(4 downto 1) <= (A and b_mod) or (b_mod and c(3 downto 0)) or (A and c(3 downto 0));
    COUT          <= c(4);
end Dataflow;

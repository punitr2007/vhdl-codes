-- 2023 Paper Q4(b) - Half Adder (Dataflow Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder_dataflow is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        S : out STD_LOGIC;
        C : out STD_LOGIC
    );
end half_adder_dataflow;

architecture Dataflow of half_adder_dataflow is
begin
    S <= A xor B;
    C <= A and B;
end Dataflow;

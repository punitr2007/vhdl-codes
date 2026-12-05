-- 2-bit Magnitude Comparator (also 2025 Q1c)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator_2bit is
    Port (
        A  : in  STD_LOGIC_VECTOR(1 downto 0);
        B  : in  STD_LOGIC_VECTOR(1 downto 0);
        GT : out STD_LOGIC; -- A > B
        EQ : out STD_LOGIC; -- A = B
        LT : out STD_LOGIC  -- A < B
    );
end comparator_2bit;

architecture Dataflow of comparator_2bit is
begin
    EQ <= (A(1) xnor B(1)) and (A(0) xnor B(0));
    GT <= (A(1) and (not B(1))) or ((A(1) xnor B(1)) and A(0) and (not B(0)));
    LT <= ((not A(1)) and B(1)) or ((A(1) xnor B(1)) and (not A(0)) and B(0));
end Dataflow;

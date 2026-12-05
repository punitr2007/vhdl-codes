library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_subtractor is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BORR : out STD_LOGIC
    );
end half_subtractor;

architecture Dataflow of half_subtractor is
begin
    DIFF <= A xor B;
    BORR <= (not A) and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_subtractor is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        BIN  : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BOUT : out STD_LOGIC
    );
end full_subtractor;

architecture Dataflow of full_subtractor is
begin
    DIFF <= A xor B xor BIN;
    BOUT <= ((not A) and B) or ((not (A xor B)) and BIN);
end Dataflow;

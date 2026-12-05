-- ==============================================================================
-- 02_full_adder.vhd
-- This file demonstrates a simple combinational circuit: A Full Adder.
-- It adds two bits (A, B) and a Carry-In (Cin) to produce a Sum and Carry-Out (Cout).
--
-- C++ Equivalent:
-- void full_adder(bool a, bool b, bool cin, bool &sum, bool &cout) {
--     sum = a ^ b ^ cin;  // ^ is XOR in C++
--     cout = (a & b) | (b & cin) | (a & cin);
-- }
-- ==============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FullAdder is
    Port ( 
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        Cin  : in  STD_LOGIC;
        Sum  : out STD_LOGIC;
        Cout : out STD_LOGIC
    );
end FullAdder;

architecture Dataflow of FullAdder is
begin

    -- XOR gates are used for the Sum
    Sum <= A xor B xor Cin;
    
    -- AND/OR gates are used for the Carry Out
    Cout <= (A and B) or (B and Cin) or (A and Cin);

end Dataflow;

-- ==============================================================================
-- 01_logic_gates.vhd
-- This file demonstrates basic boolean logic in VHDL.
--
-- C++ Equivalent:
-- void logic_gates(bool a, bool b, bool c, bool &y_and, bool &y_or, bool &y_complex) {
--     y_and = a & b;
--     y_or = a | b;
--     y_complex = (a & b) | (!c);
-- }
-- ==============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 1. The Entity: Defining the inputs and outputs
entity BasicGates is
    Port ( 
        a         : in  STD_LOGIC;
        b         : in  STD_LOGIC;
        c         : in  STD_LOGIC;
        y_and     : out STD_LOGIC;
        y_or      : out STD_LOGIC;
        y_complex : out STD_LOGIC
    );
end BasicGates;

-- 2. The Architecture: Defining the logic
architecture Dataflow of BasicGates is
begin

    -- In VHDL, these assignments happen CONCURRENTLY.
    -- It's like wiring up physical chips on a breadboard.
    
    y_and <= a and b;
    
    y_or  <= a or b;
    
    y_complex <= (a and b) or (not c);

end Dataflow;

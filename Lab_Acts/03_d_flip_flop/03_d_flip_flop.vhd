-- ==============================================================================
-- 03_d_flip_flop.vhd
-- This file introduces SEQUENTIAL logic using a "process" block.
-- Sequential logic depends on a clock signal. Things only happen on the 
-- rising (or falling) edge of a clock.
--
-- Python Equivalent (using a class to maintain state):
-- class DFlipFlop:
--     def __init__(self):
--         self.q = False
--
--     def clock_tick(self, d, reset):
--         if reset:
--             self.q = False
--         else:
--             self.q = d  # Q takes the value of D only on the clock tick
-- ==============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFlipFlop is
    Port ( 
        clk   : in  STD_LOGIC;  -- The clock signal (heartbeat)
        reset : in  STD_LOGIC;  -- Asynchronous reset
        D     : in  STD_LOGIC;  -- Data input
        Q     : out STD_LOGIC   -- Data output
    );
end DFlipFlop;

architecture Behavioral of DFlipFlop is
begin

    -- A process block is used for sequential logic.
    -- The sensitivity list (clk, reset) tells the simulator to "wake up" 
    -- this process whenever 'clk' or 'reset' changes.
    process(clk, reset)
    begin
        if reset = '1' then
            -- Asynchronous reset: if reset goes high, immediately clear Q
            Q <= '0';
        elsif rising_edge(clk) then
            -- Synchronous action: only on the rising edge of the clock (0 -> 1 transition)
            -- does the output Q get updated with the input D.
            Q <= D;
        end if;
    end process;

end Behavioral;

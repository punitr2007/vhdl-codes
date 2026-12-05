-- Moore FSM Sequence Detector for "101" (Overlapping) - Dataflow Modeling
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_moore_101_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        X     : in  STD_LOGIC;
        Z     : out STD_LOGIC
    );
end fsm_moore_101_dataflow;

architecture Dataflow of fsm_moore_101_dataflow is
    type state_type is (S0, S1, S2, S3);
    signal state, next_state : state_type := S0;
begin
    next_state <= S1 when (state = S0 and X = '1') else
                  S0 when (state = S0 and X = '0') else
                  S2 when (state = S1 and X = '0') else
                  S1 when (state = S1 and X = '1') else
                  S3 when (state = S2 and X = '1') else
                  S0 when (state = S2 and X = '0') else
                  S1 when (state = S3 and X = '1') else
                  S2; -- state = S3 and X = '0' (overlapping "10")

    state <= S0         when RESET = '1' else
             next_state when rising_edge(CLK);

    -- Moore output depends only on current state
    Z <= '1' when state = S3 else '0';
end Dataflow;

-- Mealy FSM Sequence Detector for "1101" (Overlapping)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_mealy_1101_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        X     : in  STD_LOGIC;
        Z     : out STD_LOGIC
    );
end fsm_mealy_1101_dataflow;

architecture Dataflow of fsm_mealy_1101_dataflow is
    type state_type is (S0, S1, S2, S3);
    signal state, next_state                  : state_type := S0;
    signal s0_next, s1_next, s2_next, s3_next : state_type;
begin
    -- State register
    state <= S0         when RESET = '1' else
             next_state when rising_edge(CLK);

    -- Next-state logic
    s0_next <= S1 when X = '1' else S0;
    s1_next <= S2 when X = '1' else S0;
    s2_next <= S3 when X = '0' else S2;
    s3_next <= S1 when X = '1' else S0;

    with state select
        next_state <= s0_next when S0,
                      s1_next when S1,
                      s2_next when S2,
                      s3_next when S3;

    -- Mealy output logic
    Z <= '1' when (state = S3 and X = '1') else '0';
end Dataflow;

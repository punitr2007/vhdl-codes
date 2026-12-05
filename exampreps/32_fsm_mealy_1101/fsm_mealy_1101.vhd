-- Mealy FSM Sequence Detector for "1101" (Overlapping)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_mealy_1101 is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        X     : in  STD_LOGIC;
        Z     : out STD_LOGIC
    );
end fsm_mealy_1101;

architecture Behavioral of fsm_mealy_1101 is
    type state_type is (S0, S1, S2, S3);
    signal state, next_state : state_type := S0;
begin
    -- State register
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            state <= S0;
        elsif rising_edge(CLK) then
            state <= next_state;
        end if;
    end process;

    -- Next-state and Mealy output logic
    process(state, X)
    begin
        Z <= '0';
        case state is
            when S0 =>
                if X = '1' then next_state <= S1;
                else            next_state <= S0;
                end if;
            when S1 =>
                if X = '1' then next_state <= S2;
                else            next_state <= S0;
                end if;
            when S2 =>
                if X = '0' then next_state <= S3;
                else            next_state <= S2;
                end if;
            when S3 =>
                if X = '1' then
                    Z <= '1';
                    next_state <= S1; -- Overlapping
                else
                    next_state <= S0;
                end if;
        end case;
    end process;
end Behavioral;

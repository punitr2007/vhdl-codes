-- Moore FSM Sequence Detector for "101" (Overlapping)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_moore_101 is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        X     : in  STD_LOGIC;
        Z     : out STD_LOGIC
    );
end fsm_moore_101;

architecture Behavioral of fsm_moore_101 is
    type state_type is (S0, S1, S2, S3);
    signal state, next_state : state_type := S0;
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            state <= S0;
        elsif rising_edge(CLK) then
            state <= next_state;
        end if;
    end process;

    process(state, X)
    begin
        case state is
            when S0 =>
                if X = '1' then next_state <= S1;
                else            next_state <= S0;
                end if;
            when S1 =>
                if X = '0' then next_state <= S2;
                else            next_state <= S1;
                end if;
            when S2 =>
                if X = '1' then next_state <= S3;
                else            next_state <= S0;
                end if;
            when S3 =>
                if X = '1' then next_state <= S1;
                else            next_state <= S2; -- Overlapping "10"
                end if;
        end case;
    end process;

    -- Moore output depends only on current state
    Z <= '1' when state = S3 else '0';
end Behavioral;

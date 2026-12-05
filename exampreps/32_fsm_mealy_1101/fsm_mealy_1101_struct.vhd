-- Mealy FSM Sequence Detector for "1101" (Overlapping) - Structural Modeling
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_mealy is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end dff_mealy;

architecture Behavioral of dff_mealy is
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            Q <= '0';
        elsif rising_edge(CLK) then
            Q <= D;
        end if;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mealy_1101_logic is
    Port (
        Q1, Q0, X : in  STD_LOGIC;
        D1, D0, Z : out STD_LOGIC
    );
end mealy_1101_logic;

architecture Dataflow of mealy_1101_logic is
begin
    D1 <= ((not Q1) and Q0 and X) or (Q1 and (not Q0));
    D0 <= ((not Q1) and (not Q0) and X) or (Q1 and (not Q0) and (not X)) or (Q1 and Q0 and X);
    Z  <= Q1 and Q0 and X;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_mealy_1101_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        X     : in  STD_LOGIC;
        Z     : out STD_LOGIC
    );
end fsm_mealy_1101_struct;

architecture Structural of fsm_mealy_1101_struct is
    component dff_mealy
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;
    component mealy_1101_logic
        Port (Q1, Q0, X : in STD_LOGIC; D1, D0, Z : out STD_LOGIC);
    end component;

    signal q1, q0, d1, d0 : STD_LOGIC := '0';
begin
    COMB: mealy_1101_logic port map (Q1 => q1, Q0 => q0, X => X, D1 => d1, D0 => d0, Z => Z);
    FF1:  dff_mealy        port map (CLK => CLK, RESET => RESET, D => d1, Q => q1);
    FF0:  dff_mealy        port map (CLK => CLK, RESET => RESET, D => d0, Q => q0);
end Structural;

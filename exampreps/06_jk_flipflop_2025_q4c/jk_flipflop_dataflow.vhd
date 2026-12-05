-- 2025 Paper Q4(c) - JK Flip-Flop (Dataflow Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_flipflop_dataflow is
    Port (
        J     : in  STD_LOGIC;
        K     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end jk_flipflop_dataflow;

architecture Dataflow of jk_flipflop_dataflow is
    signal q_reg  : STD_LOGIC := '0';
    signal q_next : STD_LOGIC;
begin
    q_next <= (J and (not q_reg)) or ((not K) and q_reg);

    q_reg <= '0' when RESET = '1' else
             q_next when rising_edge(CLK);

    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

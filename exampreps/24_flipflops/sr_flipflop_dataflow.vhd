library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_flipflop_dataflow is
    Port (
        S     : in  STD_LOGIC;
        R     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end sr_flipflop_dataflow;

architecture Dataflow of sr_flipflop_dataflow is
    signal q_reg : STD_LOGIC := '0';
begin
    q_reg <= '0' when (RESET = '1') else
             '1' when (rising_edge(CLK) and S = '1' and R = '0') else
             '0' when (rising_edge(CLK) and S = '0' and R = '1') else
             'X' when (rising_edge(CLK) and S = '1' and R = '1') else
             q_reg;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

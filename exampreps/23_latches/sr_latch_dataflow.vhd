library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_latch_dataflow is
    Port (
        S     : in  STD_LOGIC;
        R     : in  STD_LOGIC;
        EN    : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end sr_latch_dataflow;

architecture Dataflow of sr_latch_dataflow is
    signal q_reg : STD_LOGIC := '0';
begin
    q_reg <= '1' when (EN = '1' and S = '1' and R = '0') else
             '0' when (EN = '1' and S = '0' and R = '1') else
             'X' when (EN = '1' and S = '1' and R = '1') else
             q_reg;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

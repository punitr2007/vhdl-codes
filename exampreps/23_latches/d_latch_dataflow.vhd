library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_latch_dataflow is
    Port (
        D     : in  STD_LOGIC;
        EN    : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end d_latch_dataflow;

architecture Dataflow of d_latch_dataflow is
    signal q_reg : STD_LOGIC := '0';
begin
    q_reg <= D when (EN = '1') else q_reg;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

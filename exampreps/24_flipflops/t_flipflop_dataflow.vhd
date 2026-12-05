library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity t_flipflop_dataflow is
    Port (
        T     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end t_flipflop_dataflow;

architecture Dataflow of t_flipflop_dataflow is
    signal q_reg : STD_LOGIC := '0';
begin
    q_reg <= '0'       when (RESET = '1') else
             not q_reg when (rising_edge(CLK) and T = '1') else
             q_reg;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

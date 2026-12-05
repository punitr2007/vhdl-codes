library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_flipflop_dataflow is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end d_flipflop_dataflow;

architecture Dataflow of d_flipflop_dataflow is
    signal q_reg : STD_LOGIC := '0';
begin
    q_reg <= '0' when (RESET = '1') else
             D   when rising_edge(CLK) else
             q_reg;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sipo_4bit_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        POUT  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end sipo_4bit_dataflow;

architecture Dataflow of sipo_4bit_dataflow is
    signal shift_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    shift_reg <= "0000" when RESET = '1' else
                 SIN & shift_reg(3 downto 1) when rising_edge(CLK);

    POUT <= shift_reg;
end Dataflow;

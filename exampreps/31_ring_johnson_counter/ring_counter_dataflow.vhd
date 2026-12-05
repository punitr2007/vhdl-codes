-- 4-bit Ring Counter (Preset to "1000" on RESET)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ring_counter_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ring_counter_dataflow;

architecture Dataflow of ring_counter_dataflow is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "1000";
begin
    reg <= "1000"                   when RESET = '1' else
           reg(0) & reg(3 downto 1) when rising_edge(CLK);

    Q <= reg;
end Dataflow;

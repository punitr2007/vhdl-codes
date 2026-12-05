-- 4-bit Parallel-In Parallel-Out (PIPO) Register - Dataflow Modeling
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pipo_4bit_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        POUT  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end pipo_4bit_dataflow;

architecture Dataflow of pipo_4bit_dataflow is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    reg  <= "0000" when RESET = '1' else
            PIN    when rising_edge(CLK);
    POUT <= reg;
end Dataflow;

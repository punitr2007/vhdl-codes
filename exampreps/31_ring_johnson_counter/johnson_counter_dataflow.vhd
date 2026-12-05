-- 4-bit Johnson (Twisted Ring) Counter
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity johnson_counter_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end johnson_counter_dataflow;

architecture Dataflow of johnson_counter_dataflow is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    reg <= "0000"                         when RESET = '1' else
           (not reg(0)) & reg(3 downto 1) when rising_edge(CLK);

    Q <= reg;
end Dataflow;

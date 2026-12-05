-- Mod-3 Up/Down Synchronous Counter - Dataflow Modeling
-- Counts 0 -> 1 -> 2 -> 0 when UP='1', and 0 -> 2 -> 1 -> 0 when UP='0'
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod3_up_down_counter_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        UP    : in  STD_LOGIC; -- '1' = Up, '0' = Down
        Q     : out STD_LOGIC_VECTOR(1 downto 0)
    );
end mod3_up_down_counter_dataflow;

architecture Dataflow of mod3_up_down_counter_dataflow is
    signal cnt      : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal next_cnt : STD_LOGIC_VECTOR(1 downto 0);
begin
    next_cnt <= "01" when (UP = '1' and cnt = "00") else
                "10" when (UP = '1' and cnt = "01") else
                "00" when (UP = '1' and cnt = "10") else
                "10" when (UP = '0' and cnt = "00") else
                "00" when (UP = '0' and cnt = "01") else
                "01" when (UP = '0' and cnt = "10") else
                "00";

    cnt <= "00"     when RESET = '1' else
           next_cnt when rising_edge(CLK);

    Q <= cnt;
end Dataflow;

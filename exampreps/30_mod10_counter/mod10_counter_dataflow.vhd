-- Mod-10 (BCD / Decade) Up Counter
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mod10_counter_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end mod10_counter_dataflow;

architecture Dataflow of mod10_counter_dataflow is
    signal cnt      : unsigned(3 downto 0) := "0000";
    signal next_cnt : unsigned(3 downto 0);
begin
    next_cnt <= "0000" when cnt = "1001" else
                cnt + 1;

    cnt <= "0000"   when RESET = '1' else
           next_cnt when rising_edge(CLK);

    Q <= std_logic_vector(cnt);
end Dataflow;

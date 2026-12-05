-- 2024 Paper Q4(c) - Synchronous Mod-12 Up Counter (Dataflow Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mod12_counter_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end mod12_counter_dataflow;

architecture Dataflow of mod12_counter_dataflow is
    signal count      : unsigned(3 downto 0) := "0000";
    signal next_count : unsigned(3 downto 0);
begin
    next_count <= "0000" when count = "1011" else (count + 1);

    count <= "0000" when RESET = '1' else
             next_count when rising_edge(CLK);

    Q <= std_logic_vector(count);
end Dataflow;

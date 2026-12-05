library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sync_up_down_counter_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        UP    : in  STD_LOGIC; -- '1' = Up, '0' = Down
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end sync_up_down_counter_dataflow;

architecture Dataflow of sync_up_down_counter_dataflow is
    signal cnt      : unsigned(3 downto 0) := "0000";
    signal next_cnt : unsigned(3 downto 0);
begin
    with UP select
        next_cnt <= cnt + 1 when '1',
                    cnt - 1 when others;

    cnt <= "0000"   when RESET = '1' else
           next_cnt when rising_edge(CLK);

    Q <= std_logic_vector(cnt);
end Dataflow;

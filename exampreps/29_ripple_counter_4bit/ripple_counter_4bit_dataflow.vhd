-- 4-bit Asynchronous (Ripple) Up Counter
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_counter_4bit_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ripple_counter_4bit_dataflow;

architecture Dataflow of ripple_counter_4bit_dataflow is
    signal q_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    -- Stage 0 clocked by external CLK
    q_reg(0) <= '0'          when RESET = '1' else
                not q_reg(0) when falling_edge(CLK);

    -- Stages 1..3 clocked by falling edge of previous Q
    gen_stages: for i in 1 to 3 generate
        q_reg(i) <= '0'          when RESET = '1' else
                    not q_reg(i) when falling_edge(q_reg(i - 1));
    end generate;

    Q <= q_reg;
end Dataflow;

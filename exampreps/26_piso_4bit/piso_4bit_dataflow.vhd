library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity piso_4bit_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        LOAD  : in  STD_LOGIC; -- '1' = parallel load, '0' = shift right
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        SOUT  : out STD_LOGIC
    );
end piso_4bit_dataflow;

architecture Dataflow of piso_4bit_dataflow is
    signal shift_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal next_reg  : STD_LOGIC_VECTOR(3 downto 0);
begin
    with LOAD select
        next_reg <= PIN                         when '1',
                    '0' & shift_reg(3 downto 1) when others;

    shift_reg <= "0000"   when RESET = '1' else
                 next_reg when rising_edge(CLK);

    SOUT <= shift_reg(0);
end Dataflow;

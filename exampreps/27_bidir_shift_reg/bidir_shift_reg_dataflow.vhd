-- 4-bit Bidirectional Shift Register (DIR='1' -> Shift Right, DIR='0' -> Shift Left)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bidir_shift_reg_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        DIR   : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end bidir_shift_reg_dataflow;

architecture Dataflow of bidir_shift_reg_dataflow is
    signal reg      : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal next_reg : STD_LOGIC_VECTOR(3 downto 0);
begin
    with DIR select
        next_reg <= SIN & reg(3 downto 1) when '1',
                    reg(2 downto 0) & SIN when others;

    reg <= "0000"   when RESET = '1' else
           next_reg when rising_edge(CLK);

    Q <= reg;
end Dataflow;

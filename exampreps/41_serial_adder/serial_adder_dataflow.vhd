-- Serial Adder - Dataflow Modeling
-- Adds two serial bit streams A_IN and B_IN (LSB first)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity serial_adder_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        A_IN  : in  STD_LOGIC;
        B_IN  : in  STD_LOGIC;
        SUM   : out STD_LOGIC;
        COUT  : out STD_LOGIC
    );
end serial_adder_dataflow;

architecture Dataflow of serial_adder_dataflow is
    signal carry_reg  : STD_LOGIC := '0';
    signal next_carry : STD_LOGIC;
begin
    SUM        <= A_IN xor B_IN xor carry_reg;
    next_carry <= (A_IN and B_IN) or (B_IN and carry_reg) or (A_IN and carry_reg);
    COUT       <= carry_reg;

    carry_reg  <= '0'        when RESET = '1' else
                  next_carry when rising_edge(CLK);
end Dataflow;

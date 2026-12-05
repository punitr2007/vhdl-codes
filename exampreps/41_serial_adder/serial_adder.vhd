-- Serial Adder (Hybrid Combinational + Sequential from 2023 Q5a)
-- Adds two serial bit streams A_IN and B_IN (LSB first) using a Full Adder + Carry D Flip-Flop
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity serial_adder is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        A_IN  : in  STD_LOGIC;
        B_IN  : in  STD_LOGIC;
        SUM   : out STD_LOGIC;
        COUT  : out STD_LOGIC
    );
end serial_adder;

architecture Behavioral of serial_adder is
    signal carry_reg  : STD_LOGIC := '0';
    signal next_carry : STD_LOGIC;
begin
    -- Combinational Full Adder
    SUM        <= A_IN xor B_IN xor carry_reg;
    next_carry <= (A_IN and B_IN) or (B_IN and carry_reg) or (A_IN and carry_reg);
    COUT       <= carry_reg;

    -- Carry D Flip-Flop
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            carry_reg <= '0';
        elsif rising_edge(CLK) then
            carry_reg <= next_carry;
        end if;
    end process;
end Behavioral;

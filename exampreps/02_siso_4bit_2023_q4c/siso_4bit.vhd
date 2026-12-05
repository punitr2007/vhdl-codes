-- 2023 Paper Q4(c) - 4-Bit SISO Shift Register
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity siso_4bit is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        SOUT  : out STD_LOGIC
    );
end siso_4bit;

architecture Behavioral of siso_4bit is
    signal shift_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            shift_reg <= "0000";
        elsif rising_edge(CLK) then
            shift_reg <= SIN & shift_reg(3 downto 1);
        end if;
    end process;

    SOUT <= shift_reg(0);
end Behavioral;

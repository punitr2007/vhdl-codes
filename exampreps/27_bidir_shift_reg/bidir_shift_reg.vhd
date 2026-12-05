-- 4-bit Bidirectional Shift Register (DIR='1' -> Shift Right, DIR='0' -> Shift Left)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bidir_shift_reg is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        DIR   : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end bidir_shift_reg;

architecture Behavioral of bidir_shift_reg is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            reg <= "0000";
        elsif rising_edge(CLK) then
            if (DIR = '1') then
                reg <= SIN & reg(3 downto 1); -- Shift Right
            else
                reg <= reg(2 downto 0) & SIN; -- Shift Left
            end if;
        end if;
    end process;
    Q <= reg;
end Behavioral;

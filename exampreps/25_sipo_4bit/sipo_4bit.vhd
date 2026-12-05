library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sipo_4bit is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        POUT  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end sipo_4bit;

architecture Behavioral of sipo_4bit is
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
    POUT <= shift_reg;
end Behavioral;

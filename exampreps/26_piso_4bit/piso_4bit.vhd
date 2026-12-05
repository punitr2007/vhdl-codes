library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity piso_4bit is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        LOAD  : in  STD_LOGIC; -- '1' = parallel load, '0' = shift right
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        SOUT  : out STD_LOGIC
    );
end piso_4bit;

architecture Behavioral of piso_4bit is
    signal shift_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            shift_reg <= "0000";
        elsif rising_edge(CLK) then
            if (LOAD = '1') then
                shift_reg <= PIN;
            else
                shift_reg <= '0' & shift_reg(3 downto 1);
            end if;
        end if;
    end process;
    SOUT <= shift_reg(0);
end Behavioral;

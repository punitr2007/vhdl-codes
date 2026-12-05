-- 4-bit Parallel-In Parallel-Out (PIPO) Register
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pipo_4bit is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        POUT  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end pipo_4bit;

architecture Behavioral of pipo_4bit is
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            POUT <= "0000";
        elsif rising_edge(CLK) then
            POUT <= PIN;
        end if;
    end process;
end Behavioral;

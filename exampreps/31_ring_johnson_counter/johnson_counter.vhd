-- 4-bit Johnson (Twisted Ring) Counter
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity johnson_counter is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end johnson_counter;

architecture Behavioral of johnson_counter is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            reg <= "0000";
        elsif rising_edge(CLK) then
            reg <= (not reg(0)) & reg(3 downto 1);
        end if;
    end process;
    Q <= reg;
end Behavioral;

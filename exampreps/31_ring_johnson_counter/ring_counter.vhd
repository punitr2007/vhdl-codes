-- 4-bit Ring Counter (Preset to "1000" on RESET)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ring_counter is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ring_counter;

architecture Behavioral of ring_counter is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "1000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            reg <= "1000";
        elsif rising_edge(CLK) then
            reg <= reg(0) & reg(3 downto 1);
        end if;
    end process;
    Q <= reg;
end Behavioral;

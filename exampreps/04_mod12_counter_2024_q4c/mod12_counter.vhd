-- 2024 Paper Q4(c) - Synchronous Mod-12 Up Counter
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mod12_counter is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end mod12_counter;

architecture Behavioral of mod12_counter is
    signal count : unsigned(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            count <= "0000";
        elsif rising_edge(CLK) then
            if (count = "1011") then
                count <= "0000";
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    Q <= std_logic_vector(count);
end Behavioral;

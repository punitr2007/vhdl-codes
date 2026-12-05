-- Mod-3 Up/Down Synchronous Counter (from 2023 Q3c)
-- Counts 0 -> 1 -> 2 -> 0 when UP='1', and 0 -> 2 -> 1 -> 0 when UP='0'
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mod3_up_down_counter is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        UP    : in  STD_LOGIC; -- '1' = Up, '0' = Down
        Q     : out STD_LOGIC_VECTOR(1 downto 0)
    );
end mod3_up_down_counter;

architecture Behavioral of mod3_up_down_counter is
    signal cnt : unsigned(1 downto 0) := "00";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            cnt <= "00";
        elsif rising_edge(CLK) then
            if (UP = '1') then
                if cnt = "10" then
                    cnt <= "00";
                else
                    cnt <= cnt + 1;
                end if;
            else
                if cnt = "00" then
                    cnt <= "10";
                else
                    cnt <= cnt - 1;
                end if;
            end if;
        end if;
    end process;
    Q <= std_logic_vector(cnt);
end Behavioral;

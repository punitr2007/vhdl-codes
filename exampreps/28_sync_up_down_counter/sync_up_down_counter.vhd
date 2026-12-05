library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sync_up_down_counter is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        UP    : in  STD_LOGIC; -- '1' = Up, '0' = Down
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end sync_up_down_counter;

architecture Behavioral of sync_up_down_counter is
    signal cnt : unsigned(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            cnt <= "0000";
        elsif rising_edge(CLK) then
            if (UP = '1') then
                cnt <= cnt + 1;
            else
                cnt <= cnt - 1;
            end if;
        end if;
    end process;
    Q <= std_logic_vector(cnt);
end Behavioral;

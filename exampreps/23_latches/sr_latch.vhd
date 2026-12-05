library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_latch is
    Port (
        S     : in  STD_LOGIC;
        R     : in  STD_LOGIC;
        EN    : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end sr_latch;

architecture Behavioral of sr_latch is
    signal q_reg : STD_LOGIC := '0';
begin
    process(S, R, EN)
    begin
        if (EN = '1') then
            if (S = '1' and R = '0') then
                q_reg <= '1';
            elsif (S = '0' and R = '1') then
                q_reg <= '0';
            elsif (S = '1' and R = '1') then
                q_reg <= 'X'; -- Invalid state
            end if;
        end if;
    end process;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

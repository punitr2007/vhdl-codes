library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity t_flipflop is
    Port (
        T     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end t_flipflop;

architecture Behavioral of t_flipflop is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif rising_edge(CLK) then
            if (T = '1') then
                q_reg <= not q_reg;
            end if;
        end if;
    end process;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

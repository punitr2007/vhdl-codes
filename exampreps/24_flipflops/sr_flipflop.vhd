library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_flipflop is
    Port (
        S     : in  STD_LOGIC;
        R     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end sr_flipflop;

architecture Behavioral of sr_flipflop is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
        variable sr_in : STD_LOGIC_VECTOR(1 downto 0);
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif rising_edge(CLK) then
            sr_in := S & R;
            case sr_in is
                when "00"   => q_reg <= q_reg;
                when "01"   => q_reg <= '0';
                when "10"   => q_reg <= '1';
                when "11"   => q_reg <= 'X';
                when others => q_reg <= q_reg;
            end case;
        end if;
    end process;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

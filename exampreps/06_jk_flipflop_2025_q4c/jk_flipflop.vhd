-- 2025 Paper Q4(c) - JK Flip-Flop
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_flipflop is
    Port (
        J     : in  STD_LOGIC;
        K     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end jk_flipflop;

architecture Behavioral of jk_flipflop is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
        variable jk_in : STD_LOGIC_VECTOR(1 downto 0);
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif rising_edge(CLK) then
            jk_in := J & K;
            case jk_in is
                when "00"   => q_reg <= q_reg;
                when "01"   => q_reg <= '0';
                when "10"   => q_reg <= '1';
                when "11"   => q_reg <= not q_reg;
                when others => q_reg <= q_reg;
            end case;
        end if;
    end process;

    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

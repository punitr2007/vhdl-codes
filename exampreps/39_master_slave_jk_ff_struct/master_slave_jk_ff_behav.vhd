-- Master-Slave JK Flip-Flop (Behavioral Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity master_slave_jk_ff_behav is
    Port (
        J, K, CLK, RESET : in  STD_LOGIC;
        Q, Q_BAR         : out STD_LOGIC
    );
end master_slave_jk_ff_behav;

architecture Behavioral of master_slave_jk_ff_behav is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif falling_edge(CLK) then
            if (J = '0' and K = '0') then
                q_reg <= q_reg;
            elsif (J = '0' and K = '1') then
                q_reg <= '0';
            elsif (J = '1' and K = '0') then
                q_reg <= '1';
            elsif (J = '1' and K = '1') then
                q_reg <= not q_reg;
            end if;
        end if;
    end process;

    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

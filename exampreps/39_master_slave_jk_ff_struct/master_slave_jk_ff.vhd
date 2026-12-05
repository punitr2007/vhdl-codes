-- Master-Slave JK Flip-Flop (Structural VHDL using two Gated SR Latches)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gated_sr_latch is
    Port (
        S, R, EN, RESET : in  STD_LOGIC;
        Q, Q_BAR        : out STD_LOGIC
    );
end gated_sr_latch;

architecture Behavioral of gated_sr_latch is
    signal q_reg : STD_LOGIC := '0';
begin
    process(S, R, EN, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif (EN = '1') then
            if (S = '1' and R = '0') then
                q_reg <= '1';
            elsif (S = '0' and R = '1') then
                q_reg <= '0';
            end if;
        end if;
    end process;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity master_slave_jk_ff is
    Port (
        J, K, CLK, RESET : in  STD_LOGIC;
        Q, Q_BAR         : out STD_LOGIC
    );
end master_slave_jk_ff;

architecture Structural of master_slave_jk_ff is
    component gated_sr_latch
        Port (S, R, EN, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    signal s_m, r_m   : STD_LOGIC;
    signal q_m, qb_m  : STD_LOGIC;
    signal q_s, qb_s  : STD_LOGIC;
    signal clk_n      : STD_LOGIC;
begin
    s_m   <= J and qb_s;
    r_m   <= K and q_s;
    clk_n <= not CLK;

    MASTER: gated_sr_latch port map (S => s_m, R => r_m,  EN => CLK,   RESET => RESET, Q => q_m, Q_BAR => qb_m);
    SLAVE:  gated_sr_latch port map (S => q_m, R => qb_m, EN => clk_n, RESET => RESET, Q => q_s, Q_BAR => qb_s);

    Q     <= q_s;
    Q_BAR <= qb_s;
end Structural;

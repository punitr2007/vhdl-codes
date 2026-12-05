-- D Flip-Flop (Structural Modeling: Master-Slave D-Latches with Async Reset)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_not1 is
    Port (
        A : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end dff_not1;

architecture Dataflow of dff_not1 is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_dlatch_rst is
    Port (
        D     : in  STD_LOGIC;
        EN    : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end dff_dlatch_rst;

architecture Behavioral of dff_dlatch_rst is
    signal q_reg : STD_LOGIC := '0';
begin
    process(D, EN, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif (EN = '1') then
            q_reg <= D;
        end if;
    end process;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_flipflop_struct is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end d_flipflop_struct;

architecture Structural of d_flipflop_struct is
    component dff_not1
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component dff_dlatch_rst
        Port (D, EN, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    signal clk_n   : STD_LOGIC;
    signal q_m     : STD_LOGIC;
    signal qb_m    : STD_LOGIC;
begin
    INV_CLK: dff_not1       port map (A => CLK, Y => clk_n);
    MASTER:  dff_dlatch_rst port map (D => D,   EN => clk_n, RESET => RESET, Q => q_m, Q_BAR => qb_m);
    SLAVE:   dff_dlatch_rst port map (D => q_m, EN => CLK,   RESET => RESET, Q => Q,   Q_BAR => Q_BAR);
end Structural;

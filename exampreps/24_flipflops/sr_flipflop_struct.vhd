-- SR Flip-Flop (Structural Modeling using D Flip-Flop + Gates)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity srf_not1 is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end srf_not1;

architecture Dataflow of srf_not1 is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity srf_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end srf_and2;

architecture Dataflow of srf_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity srf_or2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end srf_or2;

architecture Dataflow of srf_or2 is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity srf_dff is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end srf_dff;

architecture Behavioral of srf_dff is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif rising_edge(CLK) then
            q_reg <= D;
        end if;
    end process;
    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_flipflop_struct is
    Port (
        S     : in  STD_LOGIC;
        R     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end sr_flipflop_struct;

architecture Structural of sr_flipflop_struct is
    component srf_not1
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component srf_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component srf_or2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component srf_dff
        Port (D, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    signal r_bar, rq_and, d_in : STD_LOGIC;
    signal q_int, qb_int       : STD_LOGIC;
begin
    U_INV: srf_not1 port map (A => R,     Y => r_bar);
    U_AND: srf_and2 port map (A => r_bar, B => q_int,  Y => rq_and);
    U_OR:  srf_or2  port map (A => S,     B => rq_and, Y => d_in);
    U_DFF: srf_dff  port map (D => d_in,  CLK => CLK,  RESET => RESET, Q => q_int, Q_BAR => qb_int);

    Q     <= q_int;
    Q_BAR <= qb_int;
end Structural;

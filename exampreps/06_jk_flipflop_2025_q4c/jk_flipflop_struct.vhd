-- 2025 Paper Q4(c) - JK Flip-Flop (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_dff is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end jk_dff;

architecture Behavioral of jk_dff is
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

entity jk_inv is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end jk_inv;

architecture Dataflow of jk_inv is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end jk_and2;

architecture Dataflow of jk_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_or2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end jk_or2;

architecture Dataflow of jk_or2 is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jk_flipflop_struct is
    Port (
        J     : in  STD_LOGIC;
        K     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end jk_flipflop_struct;

architecture Structural of jk_flipflop_struct is
    component jk_dff
        Port (D, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    component jk_inv
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component jk_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component jk_or2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal nK, t1, t2, d_in : STD_LOGIC;
    signal q_int, q_bar_int : STD_LOGIC;
begin
    -- D = (J and Q_BAR) or ((not K) and Q)
    INV_K: jk_inv  port map (A => K, Y => nK);
    AND_1: jk_and2 port map (A => J, B => q_bar_int, Y => t1);
    AND_2: jk_and2 port map (A => nK, B => q_int,    Y => t2);
    OR_1:  jk_or2  port map (A => t1, B => t2,       Y => d_in);

    FF0: jk_dff port map (
        D => d_in, CLK => CLK, RESET => RESET,
        Q => q_int, Q_BAR => q_bar_int
    );

    Q     <= q_int;
    Q_BAR <= q_bar_int;
end Structural;

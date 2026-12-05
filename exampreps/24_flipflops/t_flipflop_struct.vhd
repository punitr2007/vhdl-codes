-- T Flip-Flop (Structural Modeling using D Flip-Flop + XOR Gate)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tf_xor2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end tf_xor2;

architecture Dataflow of tf_xor2 is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tf_dff is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end tf_dff;

architecture Behavioral of tf_dff is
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

entity t_flipflop_struct is
    Port (
        T     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end t_flipflop_struct;

architecture Structural of t_flipflop_struct is
    component tf_xor2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component tf_dff
        Port (D, CLK, RESET : in STD_LOGIC; Q, Q_BAR : out STD_LOGIC);
    end component;

    signal d_in          : STD_LOGIC;
    signal q_int, qb_int : STD_LOGIC;
begin
    U_XOR: tf_xor2 port map (A => T, B => q_int, Y => d_in);
    U_DFF: tf_dff  port map (D => d_in, CLK => CLK, RESET => RESET, Q => q_int, Q_BAR => qb_int);

    Q     <= q_int;
    Q_BAR <= qb_int;
end Structural;

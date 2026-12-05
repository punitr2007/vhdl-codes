-- 4-bit Bidirectional Shift Register (Structural Modeling using 4 MUX2 + 4 D Flip-Flops)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bidir_mux2 is
    Port (
        I0  : in  STD_LOGIC;
        I1  : in  STD_LOGIC;
        SEL : in  STD_LOGIC;
        Y   : out STD_LOGIC
    );
end bidir_mux2;

architecture Dataflow of bidir_mux2 is
begin
    Y <= I1 when SEL = '1' else I0;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bidir_dff is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end bidir_dff;

architecture Behavioral of bidir_dff is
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
    Q <= q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bidir_shift_reg_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        DIR   : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end bidir_shift_reg_struct;

architecture Structural of bidir_shift_reg_struct is
    component bidir_mux2
        Port (I0, I1, SEL : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component bidir_dff
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal d_in  : STD_LOGIC_VECTOR(3 downto 0);
    signal q_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    -- DIR='1' -> Shift Right (I1), DIR='0' -> Shift Left (I0)
    M3: bidir_mux2 port map (I0 => q_int(2), I1 => SIN,      SEL => DIR, Y => d_in(3));
    M2: bidir_mux2 port map (I0 => q_int(1), I1 => q_int(3), SEL => DIR, Y => d_in(2));
    M1: bidir_mux2 port map (I0 => q_int(0), I1 => q_int(2), SEL => DIR, Y => d_in(1));
    M0: bidir_mux2 port map (I0 => SIN,      I1 => q_int(1), SEL => DIR, Y => d_in(0));

    FF3: bidir_dff port map (CLK => CLK, RESET => RESET, D => d_in(3), Q => q_int(3));
    FF2: bidir_dff port map (CLK => CLK, RESET => RESET, D => d_in(2), Q => q_int(2));
    FF1: bidir_dff port map (CLK => CLK, RESET => RESET, D => d_in(1), Q => q_int(1));
    FF0: bidir_dff port map (CLK => CLK, RESET => RESET, D => d_in(0), Q => q_int(0));

    Q <= q_int;
end Structural;

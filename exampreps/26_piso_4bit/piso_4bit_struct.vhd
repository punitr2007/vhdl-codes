-- 4-bit PISO Shift Register (Structural Modeling using 4 MUX2 + 4 D Flip-Flops)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity piso_mux2 is
    Port (
        I0  : in  STD_LOGIC;
        I1  : in  STD_LOGIC;
        SEL : in  STD_LOGIC;
        Y   : out STD_LOGIC
    );
end piso_mux2;

architecture Dataflow of piso_mux2 is
begin
    Y <= I1 when SEL = '1' else I0;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity piso_dff is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end piso_dff;

architecture Behavioral of piso_dff is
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

entity piso_4bit_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        LOAD  : in  STD_LOGIC; -- '1' = parallel load, '0' = shift right
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        SOUT  : out STD_LOGIC
    );
end piso_4bit_struct;

architecture Structural of piso_4bit_struct is
    component piso_mux2
        Port (I0, I1, SEL : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component piso_dff
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal d_in  : STD_LOGIC_VECTOR(3 downto 0);
    signal q_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    M3: piso_mux2 port map (I0 => '0',      I1 => PIN(3), SEL => LOAD, Y => d_in(3));
    M2: piso_mux2 port map (I0 => q_int(3), I1 => PIN(2), SEL => LOAD, Y => d_in(2));
    M1: piso_mux2 port map (I0 => q_int(2), I1 => PIN(1), SEL => LOAD, Y => d_in(1));
    M0: piso_mux2 port map (I0 => q_int(1), I1 => PIN(0), SEL => LOAD, Y => d_in(0));

    FF3: piso_dff port map (CLK => CLK, RESET => RESET, D => d_in(3), Q => q_int(3));
    FF2: piso_dff port map (CLK => CLK, RESET => RESET, D => d_in(2), Q => q_int(2));
    FF1: piso_dff port map (CLK => CLK, RESET => RESET, D => d_in(1), Q => q_int(1));
    FF0: piso_dff port map (CLK => CLK, RESET => RESET, D => d_in(0), Q => q_int(0));

    SOUT <= q_int(0);
end Structural;

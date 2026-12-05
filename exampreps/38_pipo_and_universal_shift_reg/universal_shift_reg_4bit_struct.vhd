-- 4-bit Universal Shift Register (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4to1_usr is
    Port (
        I0, I1, I2, I3 : in  STD_LOGIC;
        SEL            : in  STD_LOGIC_VECTOR(1 downto 0);
        Y              : out STD_LOGIC
    );
end mux4to1_usr;

architecture Dataflow of mux4to1_usr is
begin
    with SEL select
        Y <= I0 when "00",
             I1 when "01",
             I2 when "10",
             I3 when others;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_usr is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end dff_usr;

architecture Behavioral of dff_usr is
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            Q <= '0';
        elsif rising_edge(CLK) then
            Q <= D;
        end if;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity universal_shift_reg_4bit_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SEL   : in  STD_LOGIC_VECTOR(1 downto 0);
        SIN_R : in  STD_LOGIC;
        SIN_L : in  STD_LOGIC;
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end universal_shift_reg_4bit_struct;

architecture Structural of universal_shift_reg_4bit_struct is
    component mux4to1_usr
        Port (I0, I1, I2, I3 : in STD_LOGIC; SEL : in STD_LOGIC_VECTOR(1 downto 0); Y : out STD_LOGIC);
    end component;
    component dff_usr
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal d_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    -- Bit 3 (MSB): Hold=q(3), ShiftRight=SIN_R, ShiftLeft=q(2), Load=PIN(3)
    M3: mux4to1_usr port map (I0 => q_int(3), I1 => SIN_R,    I2 => q_int(2), I3 => PIN(3), SEL => SEL, Y => d_int(3));
    -- Bit 2: Hold=q(2), ShiftRight=q(3), ShiftLeft=q(1), Load=PIN(2)
    M2: mux4to1_usr port map (I0 => q_int(2), I1 => q_int(3), I2 => q_int(1), I3 => PIN(2), SEL => SEL, Y => d_int(2));
    -- Bit 1: Hold=q(1), ShiftRight=q(2), ShiftLeft=q(0), Load=PIN(1)
    M1: mux4to1_usr port map (I0 => q_int(1), I1 => q_int(2), I2 => q_int(0), I3 => PIN(1), SEL => SEL, Y => d_int(1));
    -- Bit 0 (LSB): Hold=q(0), ShiftRight=q(1), ShiftLeft=SIN_L, Load=PIN(0)
    M0: mux4to1_usr port map (I0 => q_int(0), I1 => q_int(1), I2 => SIN_L,    I3 => PIN(0), SEL => SEL, Y => d_int(0));

    gen_ff: for i in 0 to 3 generate
        FF_I: dff_usr port map (CLK => CLK, RESET => RESET, D => d_int(i), Q => q_int(i));
    end generate;

    Q <= q_int;
end Structural;

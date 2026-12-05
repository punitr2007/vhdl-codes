-- Serial Adder (Structural Modeling: Full Adder + Carry D Flip-Flop)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fa_serial is
    Port (
        A, B, CIN : in  STD_LOGIC;
        SUM, COUT : out STD_LOGIC
    );
end fa_serial;

architecture Dataflow of fa_serial is
begin
    SUM  <= A xor B xor CIN;
    COUT <= (A and B) or (B and CIN) or (A and CIN);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_serial is
    Port (
        CLK, RESET, D : in  STD_LOGIC;
        Q             : out STD_LOGIC
    );
end dff_serial;

architecture Behavioral of dff_serial is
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

entity serial_adder_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        A_IN  : in  STD_LOGIC;
        B_IN  : in  STD_LOGIC;
        SUM   : out STD_LOGIC;
        COUT  : out STD_LOGIC
    );
end serial_adder_struct;

architecture Structural of serial_adder_struct is
    component fa_serial
        Port (A, B, CIN : in STD_LOGIC; SUM, COUT : out STD_LOGIC);
    end component;
    component dff_serial
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal carry_reg, next_carry : STD_LOGIC := '0';
begin
    FA1:  fa_serial  port map (A => A_IN, B => B_IN, CIN => carry_reg, SUM => SUM, COUT => next_carry);
    DFF1: dff_serial port map (CLK => CLK, RESET => RESET, D => next_carry, Q => carry_reg);
    COUT <= carry_reg;
end Structural;

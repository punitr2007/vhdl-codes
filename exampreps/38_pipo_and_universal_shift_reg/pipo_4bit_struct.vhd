-- 4-bit Parallel-In Parallel-Out (PIPO) Register (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_pipo is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end dff_pipo;

architecture Behavioral of dff_pipo is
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

entity pipo_4bit_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        POUT  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end pipo_4bit_struct;

architecture Structural of pipo_4bit_struct is
    component dff_pipo
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;
begin
    gen_dff: for i in 0 to 3 generate
        FF_I: dff_pipo port map (CLK => CLK, RESET => RESET, D => PIN(i), Q => POUT(i));
    end generate;
end Structural;

-- 4-bit Ring Counter (Structural Modeling using 4 D Flip-Flops)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ring_dff_init is
    Generic (
        INIT_VAL : STD_LOGIC := '0'
    );
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end ring_dff_init;

architecture Behavioral of ring_dff_init is
    signal q_reg : STD_LOGIC := INIT_VAL;
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= INIT_VAL;
        elsif rising_edge(CLK) then
            q_reg <= D;
        end if;
    end process;
    Q <= q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ring_counter_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ring_counter_struct;

architecture Structural of ring_counter_struct is
    component ring_dff_init
        Generic (INIT_VAL : STD_LOGIC := '0');
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    FF3: ring_dff_init generic map (INIT_VAL => '1') port map (CLK => CLK, RESET => RESET, D => q_int(0), Q => q_int(3));
    FF2: ring_dff_init generic map (INIT_VAL => '0') port map (CLK => CLK, RESET => RESET, D => q_int(3), Q => q_int(2));
    FF1: ring_dff_init generic map (INIT_VAL => '0') port map (CLK => CLK, RESET => RESET, D => q_int(2), Q => q_int(1));
    FF0: ring_dff_init generic map (INIT_VAL => '0') port map (CLK => CLK, RESET => RESET, D => q_int(1), Q => q_int(0));

    Q <= q_int;
end Structural;

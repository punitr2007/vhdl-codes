-- 4-bit Johnson (Twisted Ring) Counter (Structural Modeling using 4 D Flip-Flops + NOT Gate)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jc_not1 is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end jc_not1;

architecture Dataflow of jc_not1 is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity jc_dff is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end jc_dff;

architecture Behavioral of jc_dff is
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

entity johnson_counter_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end johnson_counter_struct;

architecture Structural of johnson_counter_struct is
    component jc_not1
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component jc_dff
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int  : STD_LOGIC_VECTOR(3 downto 0);
    signal q0_bar : STD_LOGIC;
begin
    INV0: jc_not1 port map (A => q_int(0), Y => q0_bar);

    FF3: jc_dff port map (CLK => CLK, RESET => RESET, D => q0_bar,   Q => q_int(3));
    FF2: jc_dff port map (CLK => CLK, RESET => RESET, D => q_int(3), Q => q_int(2));
    FF1: jc_dff port map (CLK => CLK, RESET => RESET, D => q_int(2), Q => q_int(1));
    FF0: jc_dff port map (CLK => CLK, RESET => RESET, D => q_int(1), Q => q_int(0));

    Q <= q_int;
end Structural;

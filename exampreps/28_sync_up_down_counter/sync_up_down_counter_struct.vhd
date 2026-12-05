-- 4-bit Synchronous Up/Down Counter (Structural Modeling using 4 T Flip-Flops + Gates)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sud_not1 is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end sud_not1;

architecture Dataflow of sud_not1 is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sud_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end sud_and2;

architecture Dataflow of sud_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sud_or2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end sud_or2;

architecture Dataflow of sud_or2 is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sud_tff is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        T     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end sud_tff;

architecture Behavioral of sud_tff is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif rising_edge(CLK) then
            if (T = '1') then
                q_reg <= not q_reg;
            end if;
        end if;
    end process;
    Q <= q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sync_up_down_counter_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        UP    : in  STD_LOGIC; -- '1' = Up, '0' = Down
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end sync_up_down_counter_struct;

architecture Structural of sync_up_down_counter_struct is
    component sud_not1
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component sud_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component sud_or2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component sud_tff
        Port (CLK, RESET, T : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int, q_bar  : STD_LOGIC_VECTOR(3 downto 0);
    signal up_bar        : STD_LOGIC;
    signal up_c, dn_c    : STD_LOGIC_VECTOR(2 downto 0);
    signal up_t, dn_t    : STD_LOGIC_VECTOR(3 downto 1);
    signal t_in          : STD_LOGIC_VECTOR(3 downto 0);
begin
    INV_UP: sud_not1 port map (A => UP, Y => up_bar);

    gen_qbar: for i in 0 to 3 generate
        INV_Q: sud_not1 port map (A => q_int(i), Y => q_bar(i));
    end generate;

    t_in(0) <= '1';

    -- Up/Down carry chains
    up_c(0) <= q_int(0);
    dn_c(0) <= q_bar(0);
    AND_UC1: sud_and2 port map (A => up_c(0), B => q_int(1), Y => up_c(1));
    AND_DC1: sud_and2 port map (A => dn_c(0), B => q_bar(1), Y => dn_c(1));
    AND_UC2: sud_and2 port map (A => up_c(1), B => q_int(2), Y => up_c(2));
    AND_DC2: sud_and2 port map (A => dn_c(1), B => q_bar(2), Y => dn_c(2));

    gen_t: for i in 1 to 3 generate
        AND_UT: sud_and2 port map (A => UP,     B => up_c(i - 1), Y => up_t(i));
        AND_DT: sud_and2 port map (A => up_bar, B => dn_c(i - 1), Y => dn_t(i));
        OR_T:   sud_or2  port map (A => up_t(i), B => dn_t(i),    Y => t_in(i));
    end generate;

    gen_ff: for i in 0 to 3 generate
        TFF_i: sud_tff port map (CLK => CLK, RESET => RESET, T => t_in(i), Q => q_int(i));
    end generate;

    Q <= q_int;
end Structural;

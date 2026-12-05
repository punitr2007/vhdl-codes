-- Mod-10 (BCD / Decade) Up Counter (Structural Modeling using 4 D Flip-Flops + Gates)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity m10_not1 is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end m10_not1;

architecture Dataflow of m10_not1 is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity m10_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end m10_and2;

architecture Dataflow of m10_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity m10_or2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end m10_or2;

architecture Dataflow of m10_or2 is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity m10_xor2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end m10_xor2;

architecture Dataflow of m10_xor2 is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity m10_dff is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end m10_dff;

architecture Behavioral of m10_dff is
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

entity mod10_counter_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end mod10_counter_struct;

architecture Structural of mod10_counter_struct is
    component m10_not1
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component m10_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component m10_or2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component m10_xor2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component m10_dff
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int            : STD_LOGIC_VECTOR(3 downto 0);
    signal d_in             : STD_LOGIC_VECTOR(3 downto 0);
    signal q0_bar, q3_bar   : STD_LOGIC;
    signal q1_xor_q0        : STD_LOGIC;
    signal q1_and_q0        : STD_LOGIC;
    signal q3_and_q0b       : STD_LOGIC;
    signal q2_and_q10       : STD_LOGIC;
begin
    -- D0 = not Q0
    INV0: m10_not1 port map (A => q_int(0), Y => q0_bar);
    d_in(0) <= q0_bar;

    -- D1 = (Q1 xor Q0) and (not Q3)
    INV3: m10_not1 port map (A => q_int(3),  Y => q3_bar);
    XOR1: m10_xor2 port map (A => q_int(1),  B => q_int(0), Y => q1_xor_q0);
    AND1: m10_and2 port map (A => q1_xor_q0, B => q3_bar,   Y => d_in(1));

    -- D2 = Q2 xor (Q1 and Q0)
    AND2: m10_and2 port map (A => q_int(1), B => q_int(0),  Y => q1_and_q0);
    XOR2: m10_xor2 port map (A => q_int(2), B => q1_and_q0, Y => d_in(2));

    -- D3 = (Q3 and (not Q0)) or (Q2 and Q1 and Q0)
    AND3: m10_and2 port map (A => q_int(3),  B => q0_bar,     Y => q3_and_q0b);
    AND4: m10_and2 port map (A => q_int(2),  B => q1_and_q0,  Y => q2_and_q10);
    OR1:  m10_or2  port map (A => q3_and_q0b, B => q2_and_q10, Y => d_in(3));

    gen_ff: for i in 0 to 3 generate
        DFF_i: m10_dff port map (CLK => CLK, RESET => RESET, D => d_in(i), Q => q_int(i));
    end generate;

    Q <= q_int;
end Structural;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cla_pg_gen is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        P : out STD_LOGIC;
        G : out STD_LOGIC
    );
end cla_pg_gen;

architecture Dataflow of cla_pg_gen is
begin
    P <= A xor B;
    G <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cla_lookahead_unit is
    Port (
        P   : in  STD_LOGIC_VECTOR(3 downto 0);
        G   : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN : in  STD_LOGIC;
        C   : out STD_LOGIC_VECTOR(4 downto 1)
    );
end cla_lookahead_unit;

architecture Dataflow of cla_lookahead_unit is
begin
    C(1) <= G(0) or (P(0) and CIN);
    C(2) <= G(1) or (P(1) and G(0)) or (P(1) and P(0) and CIN);
    C(3) <= G(2) or (P(2) and G(1)) or (P(2) and P(1) and G(0)) or (P(2) and P(1) and P(0) and CIN);
    C(4) <= G(3) or (P(3) and G(2)) or (P(3) and P(2) and G(1)) or (P(3) and P(2) and P(1) and G(0))
            or (P(3) and P(2) and P(1) and P(0) and CIN);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cla_xor2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end cla_xor2;

architecture Dataflow of cla_xor2 is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cla_adder_4bit_struct is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end cla_adder_4bit_struct;

architecture Structural of cla_adder_4bit_struct is
    component cla_pg_gen
        Port (A, B : in STD_LOGIC; P, G : out STD_LOGIC);
    end component;

    component cla_lookahead_unit
        Port (
            P, G : in  STD_LOGIC_VECTOR(3 downto 0);
            CIN  : in  STD_LOGIC;
            C    : out STD_LOGIC_VECTOR(4 downto 1)
        );
    end component;

    component cla_xor2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal P, G : STD_LOGIC_VECTOR(3 downto 0);
    signal C    : STD_LOGIC_VECTOR(4 downto 1);
begin
    PG0: cla_pg_gen port map (A => A(0), B => B(0), P => P(0), G => G(0));
    PG1: cla_pg_gen port map (A => A(1), B => B(1), P => P(1), G => G(1));
    PG2: cla_pg_gen port map (A => A(2), B => B(2), P => P(2), G => G(2));
    PG3: cla_pg_gen port map (A => A(3), B => B(3), P => P(3), G => G(3));

    CLU: cla_lookahead_unit port map (P => P, G => G, CIN => CIN, C => C);

    S0: cla_xor2 port map (A => P(0), B => CIN,  Y => SUM(0));
    S1: cla_xor2 port map (A => P(1), B => C(1), Y => SUM(1));
    S2: cla_xor2 port map (A => P(2), B => C(2), Y => SUM(2));
    S3: cla_xor2 port map (A => P(3), B => C(3), Y => SUM(3));

    COUT <= C(4);
end Structural;

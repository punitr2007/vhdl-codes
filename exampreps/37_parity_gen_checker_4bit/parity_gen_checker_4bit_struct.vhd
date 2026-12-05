-- 4-bit Even/Odd Parity Generator & Checker (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xor2_parity is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end xor2_parity;

architecture Dataflow of xor2_parity is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity inv_parity is
    Port (
        A : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end inv_parity;

architecture Dataflow of inv_parity is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parity_gen_checker_4bit_struct is
    Port (
        D      : in  STD_LOGIC_VECTOR(3 downto 0);
        P_IN   : in  STD_LOGIC;
        P_EVEN : out STD_LOGIC;
        P_ODD  : out STD_LOGIC;
        ERR_EV : out STD_LOGIC
    );
end parity_gen_checker_4bit_struct;

architecture Structural of parity_gen_checker_4bit_struct is
    component xor2_parity
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component inv_parity
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal x01, x23, p_ev : STD_LOGIC;
begin
    X1: xor2_parity port map (A => D(0), B => D(1), Y => x01);
    X2: xor2_parity port map (A => D(2), B => D(3), Y => x23);
    X3: xor2_parity port map (A => x01,  B => x23,  Y => p_ev);
    I1: inv_parity  port map (A => p_ev, Y => P_ODD);
    X4: xor2_parity port map (A => p_ev, B => P_IN, Y => ERR_EV);
    P_EVEN <= p_ev;
end Structural;

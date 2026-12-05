library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity buf_gate is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end buf_gate;

architecture Dataflow of buf_gate is
begin
    Y <= A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xor2_gate is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end xor2_gate;

architecture Dataflow of xor2_gate is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binary_to_gray_struct is
    Port (
        B : in  STD_LOGIC_VECTOR(3 downto 0);
        G : out STD_LOGIC_VECTOR(3 downto 0)
    );
end binary_to_gray_struct;

architecture Structural of binary_to_gray_struct is
    component buf_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component xor2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
begin
    BUF3: buf_gate  port map (A => B(3), Y => G(3));
    XOR2: xor2_gate port map (A => B(3), B => B(2), Y => G(2));
    XOR1: xor2_gate port map (A => B(2), B => B(1), Y => G(1));
    XOR0: xor2_gate port map (A => B(1), B => B(0), Y => G(0));
end Structural;

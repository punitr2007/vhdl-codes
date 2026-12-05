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

entity gray_to_binary_struct is
    Port (
        G : in  STD_LOGIC_VECTOR(3 downto 0);
        B : out STD_LOGIC_VECTOR(3 downto 0)
    );
end gray_to_binary_struct;

architecture Structural of gray_to_binary_struct is
    component buf_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component xor2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal b3, b2, b1, b0 : STD_LOGIC;
begin
    BUF3: buf_gate  port map (A => G(3), Y => b3);
    XOR2: xor2_gate port map (A => b3, B => G(2), Y => b2);
    XOR1: xor2_gate port map (A => b2, B => G(1), Y => b1);
    XOR0: xor2_gate port map (A => b1, B => G(0), Y => b0);

    B <= b3 & b2 & b1 & b0;
end Structural;

-- Master-Slave JK Flip-Flop - Dataflow Modeling (falling-edge triggered)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity master_slave_jk_ff_dataflow is
    Port (
        J, K, CLK, RESET : in  STD_LOGIC;
        Q, Q_BAR         : out STD_LOGIC
    );
end master_slave_jk_ff_dataflow;

architecture Dataflow of master_slave_jk_ff_dataflow is
    signal q_reg  : STD_LOGIC := '0';
    signal next_q : STD_LOGIC;
    signal jk     : STD_LOGIC_VECTOR(1 downto 0);
begin
    jk <= J & K;

    with jk select
        next_q <= q_reg     when "00",
                  '0'       when "01",
                  '1'       when "10",
                  not q_reg when "11",
                  q_reg     when others;

    q_reg <= '0'    when RESET = '1' else
             next_q when falling_edge(CLK);

    Q     <= q_reg;
    Q_BAR <= not q_reg;
end Dataflow;

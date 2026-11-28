library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity RCANbit is
    generic(N : integer := 9); -- facciamo in modo che sia di default a 8, in caso di necessità verrà ridefinito
    port(A,B: in std_logic_vector(N-1 downto 0);
        Cin: in std_logic;
        S: out std_logic_vector(N downto 0));
end RCANbit;

architecture Behavioral of RCANbit is
signal p: std_logic_vector(N-1 downto 0);
signal c: std_logic_vector(N downto 0);
begin
    p <= A xor B;
    S(N-1 downto 0) <= p xor c(N-1 downto 0);
    -- c(i+1) <= p(i) • c(i) + A(i) • B(i)
    c(N downto 1) <= (p and c(N-1 downto 0)) or (A and B);
    c(0) <= Cin;
    S(N) <= p(N-1) xor c(N); -- comportamento del MSB per somma in complemento a 2
end Behavioral;
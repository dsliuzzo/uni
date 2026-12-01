library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AddSub is
    generic (n: integer := 8);
    Port ( clk : in STD_LOGIC;
           C : in STD_LOGIC;
           A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           Ris : out STD_LOGIC_VECTOR (n downto 0));
end AddSub;

architecture Behavioral of AddSub is

signal RA,RB: std_logic_vector(n-1 downto 0);
signal S,p,g,MXB: std_logic_vector(n downto 0);
signal carry: std_logic_vector(n+1 downto 0);
signal RC: std_logic;

begin
-- sensibile ai segnali di salita
-- un unico process per tutti i segnali influenzati dal clk
process(clk) begin
    if rising_edge(clk) then
        RA <= A; RB <= B; RC <= C; -- serve un FF anche per C
        Ris <= S;
    end if;
end process;

MXB <= RB(n-1) & RB when RC = '0' else not(RB(n-1) & RB);
p <= RA(n-1) & RA xor MXB;
g <= RA(n-1) & RA and MXB;
carry(n+1 downto 1) <= g or (p and carry(n downto 0));
carry(0) <= RC;
S <= p xor carry(n downto 0);

end Behavioral;

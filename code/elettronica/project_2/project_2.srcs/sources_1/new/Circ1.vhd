library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Circ1 is
    port(A,B: in std_logic_vector(7 downto 0);
        C0, C1: in std_logic;
        S: out std_logic_vector(10 downto 0));
end Circ1;

architecture Structural of Circ1 is
-- 1) dichiarazione del component
component RCANbit is 
    generic(N : integer := 9);
        port(A,B: in std_logic_vector(N-1 downto 0);
            Cin: in std_logic;
            S: out std_logic_vector(N-1 downto 0);
            Cout: out std_logic);
end component;

-- 2) dichiarazione dei segnali
signal A9, dueA, notB, B9: std_logic_vector(8 downto 0);
signal AA, BB: std_logic_vector(8 downto 0);

-- 3) descrizione dell'architecture
begin
    -- segnali in ingresso ai MUX
    A9 <= A(7) & A;
    B9 <= B(7) & B;
    dueA(0) <= '0';
    dueA(8 downto 1) <= A;
    notB <= not B9;
    
    -- segnali in ingresso al sommatore
    AA <= A9 when C1 = '0' else dueA;
    BB <= B9 when C0 = '0' else notB;
    
    -- sommatore
    adder: RCANbit port map(AA, BB, C0, S);

end Structural;

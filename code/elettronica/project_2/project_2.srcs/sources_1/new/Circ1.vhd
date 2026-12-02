library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Circ1 is
    port(A,B: in std_logic_vector(7 downto 0);
        C0, C1: in std_logic;
        clk: in std_logic;
        S: out std_logic_vector(9 downto 0));
end Circ1;

architecture Structural of Circ1 is
-- 1) dichiarazione del component
component RCANbit is 
    generic(N : integer := 9);
        port(A,B: in std_logic_vector(N-1 downto 0);
            Cin: in std_logic;
            S: out std_logic_vector(N downto 0));
end component;

-- 2) dichiarazione dei segnali
signal A9, dueA, notB, B9: std_logic_vector(8 downto 0);
signal AA, BB: std_logic_vector(8 downto 0);

-- 3) registri
signal RA, RB: std_logic_vector(7 downto 0);
signal RC0, RC1: std_logic;
signal RS: std_logic_vector(9 downto 0);

-- 4) descrizione dell'architecture
begin
    -- parte sequenziale
    process(clk) begin
        if rising_edge(clk) then
            RA <= A; RB <= B;
            RC0 <= C0; RC1 <= C1;
            S <= RS;
        end if;        
    end process;
    
    -- segnali in ingresso ai MUX
    A9 <= RA(7) & RA;
    B9 <= RB(7) & RB;
    dueA(0) <= '0';
    dueA(8 downto 1) <= RA;
    notB <= not B9;
    
    -- segnali in ingresso al sommatore
    AA <= A9 when RC1 = '0' else dueA;
    BB <= B9 when RC0 = '0' else notB;
    
    -- sommatore
    adder: RCANbit
        generic map(9)        
        port map(AA, BB, RC0, RS);

end Structural;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Circ3 is
    port(
        clk: in std_logic;
        A,B,C,D,E,F : in std_logic_vector(15 downto 0);
        S : out std_logic_vector(18 downto 0)
    );
end Circ3;

architecture myCirc3 of Circ3 is

-- component
component RCANbit is
    generic(N : integer := 16);
    port(
        A, B : in std_logic_vector(N-1 downto 0);
        Cin : in std_logic;
        S : out std_logic_vector(N downto 0)
    );
end component;

-- signal
signal RA, RB, RC, RD, RE, RF : std_logic_vector(15 downto 0);
signal RAB, RRC, RDE, RRF : std_logic_vector(16 downto 0);
signal RABC, RDEF : std_logic_vector(17 downto 0);
signal RS : std_logic_vector(18 downto 0);
signal AB, DE : std_logic_vector(16 downto 0);
signal ABC, DEF : std_logic_vector(17 downto 0);

begin
    process(clk) begin
        if rising_edge(clk) then
            RA <= A; RB <= B; RC <= C; RD <= D; RE <= E; RF <= F;
            RAB <= AB; RDE <= DE; RRC <= RC(15) & RC; RRF <= RF(15) & RF;
            RABC <= ABC; RDEF <= DEF;
            S <= RS;
        end if;
    end process;
    
    add11 : RCANbit
        generic map(16)
        port map(RA, RB, '0', AB);
    add12 : RCANbit
        generic map(16)
        port map(RD, RE, '0', DE);
    add21 : RCANbit
        generic map(17)
        port map(RAB, RRC, '0', ABC);
    add22 : RCANbit
        generic map(17)
        port map(RDE, RRF, '0', DEF);
    addSum : RCANbit
        generic map(18)
        port map(RABC, RDEF, '0', RS);
end myCirc3;

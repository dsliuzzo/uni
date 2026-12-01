library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_arith.ALL;

entity TestAddSub is
generic(n: integer := 8);
end TestAddSub;

architecture Behavioral of TestAddSub is

component AddSub
    -- generic (n: integer := 8);
    Port ( clk : in STD_LOGIC := '0';
           C : in STD_LOGIC;
           A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           Ris : out STD_LOGIC_VECTOR (n downto 0));
end component;

signal clk: std_logic := '0';
signal C: std_logic;
signal A,B: std_logic_vector(n-1 downto 0);
signal Ris: std_logic_vector(n downto 0);

constant T: time := 10 ns;

begin
myCirc: AddSub port map(clk, C, A, B, Ris);
process begin
    wait for T/2;
    clk <= not clk;
end process;

process begin
    wait for 100 ns;
    wait until falling_edge(clk);
    wait for T/2 - 2 ns;
    C <= '0';
    for i in -2**(n-1) to 2**(n-1)-1 loop
        A <= conv_std_logic_vector(i,8);
        for j in -2**(n-1) to 2**(n-1)-1 loop
            B <= conv_std_logic_vector(j,8);
            wait for T;
        end loop;
    end loop;
    C <= '1';
    for i in -2**(n-1) to 2**(n-1)-1 loop
        A <= conv_std_logic_vector(i,8);
        for j in -2**(n-1) to 2**(n-1)-1 loop
            B <= conv_std_logic_vector(j,8);
            wait for T;
        end loop;
    end loop;          
end process;


end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity testb is
end testb;

architecture mySim of testb is

component Circ1
    port(A,B: in std_logic_vector(7 downto 0);
        C0, C1: in std_logic;
        clk: in std_logic;
        S: out std_logic_vector(9 downto 0)
    );
end component;

signal A, B: std_logic_vector(7 downto 0);
signal C0, C1: std_logic;
signal clk: std_logic := '0';
signal S: std_logic_vector(9 downto 0);

constant T: time := 10 ns;

begin
    myCirc: Circ1 port map(A, B, C0, C1, clk, S);
    process begin
        wait for T/2;
        clk <= not(clk);
    end process;
    
    process begin
        wait for 100 ns;
        wait until falling_edge(clk);
        wait for T/2 - 2 ns;
        
        for c in 0 to 3 loop
            if c >= 2      then C1 <= '1'; else C1 <= '0'; end if;
            if c mod 2 = 1 then C0 <= '1'; else C0 <= '0'; end if;
            
            for i in -128 to 127 loop
                A <= std_logic_vector(to_signed(i, 8));
                for j in -128 to 127 loop
                    B <= std_logic_vector(to_signed(j, 8));
                    wait for T; -- cambio ingressi ogni ciclo di clock
                end loop;
            end loop;
        end loop;
        wait; -- fine del test
    end process;
        
end mySim;

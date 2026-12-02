library IEEE;
use IEEE.numeric_bit.all;

entity SimCSA is
end SimCSA;

architecture MySimCSA of SimCSA is

component CSA
    port(
        A, B    : in bit_vector(15 downto 0);
        Cin     : in bit;
        S       : out bit_vector(16 downto 0)
    );
end component;

signal A, B : bit_vector(15 downto 0);
signal Cin  : bit;
signal S    : bit_vector(16 downto 0);

signal sommaAttesa, Cint : integer := 0;
signal err : bit_vector(16 downto 0);

begin
    circ: CSA port map(A,B,Cin,S);
    err <= S xor bit_vector(to_unsigned(sommaAttesa,17)); 
    sommaAttesa <= to_integer(unsigned(A)) + to_integer(unsigned(B)) + Cint;
    process begin
        Cin <= '0';
        for offset in 0 to 3 loop -- 4 slot distribuiti sui 2^16 interi possibili
            for i in (0 + (2**14)*offset) to (255 + (2**14)*offset) loop
                A <= bit_vector(to_unsigned(i, 16));
                for j in (0 + (2**14)*offset) to (255 + (2**14)*offset) loop
                    B <= bit_vector(to_unsigned(j, 16));
                    wait for 50 ns;
                end loop;
            end loop;
            wait for 1000 ns;
        end loop;
        wait;
    end process;
end MySimCSA;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;        -- to_unsigned

entity testb is                  -- il testbench non ha porte
end testb;

architecture Behavioral of testb is

component Circ3
    port (
        clk : in std_logic ;
        A, B, C, D, E, F : in std_logic_vector (15 downto 0);
        S : out std_logic_vector (18 downto 0)
    );
end component ;

signal A, B, C, D, E, F : std_logic_vector (15 downto 0) ;
signal clk : std_logic := '0';   -- inizializzato: not 'U' resterebbe 'U'
signal S : std_logic_vector (18 downto 0);

constant T : time := 5 ns;       -- periodo di clock

begin
myCirc : Circ3 port map(clk, A, B, C, D, E, F, S);

    -- generazione del clock
    process begin
        wait for T/2;
        clk <= not clk;
    end process;

    -- generazione degli ingressi
    process begin
        wait for 100 ns;                 -- reset globale (GSR)
        wait until falling_edge(clk);
        wait for T/2 - 2 ns;             -- 2 ns prima del prossimo fronte di salita
        for kA in -4 to 3 loop           -- 8 valori per operando
            for kB in -4 to 3 loop
                for kC in -4 to 3 loop
                    for kD in -4 to 3 loop
                        for kE in -4 to 3 loop
                            for kF in -4 to 3 loop
                                for i in 0 to 3 loop  -- 4 intervalli: base 2^14 * i
                                    -- (base + k) mod 2^16: bit in complemento a 2
                                    A <= std_logic_vector(to_unsigned((2**14 * i + kA) mod 2**16, 16));
                                    B <= std_logic_vector(to_unsigned((2**14 * i + kB) mod 2**16, 16));
                                    C <= std_logic_vector(to_unsigned((2**14 * i + kC) mod 2**16, 16));
                                    D <= std_logic_vector(to_unsigned((2**14 * i + kD) mod 2**16, 16));
                                    E <= std_logic_vector(to_unsigned((2**14 * i + kE) mod 2**16, 16));
                                    F <= std_logic_vector(to_unsigned((2**14 * i + kF) mod 2**16, 16));
                                    wait for T;  -- un vettore per ciclo di clock
                                end loop;
                            end loop;
                        end loop;
                    end loop;
                end loop;
            end loop;
        end loop;
        wait;                            -- fine del test
    end process;
end Behavioral;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity testb is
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
signal clk : std_logic := '0';
signal S : std_logic_vector (18 downto 0);

constant T : time := 5 ns;

begin
myCirc : Circ3 port map(clk, A, B, C, D, E, F, S);

    process begin
        wait for T/2;
        clk <= not clk;
    end process;

    process begin
        wait for 100 ns;
        wait until falling_edge(clk);
        wait for T/2 - 2 ns;
        for i in 0 to 3 loop
            for iA in ((2^^14 * i) - 256) % 2^^16) to ((2^^14 * i) + 256) % 2^^16) loop
                for iB in ((2^^14 * i) - 256) % 2^^16) to ((2^^14 * i) + 256) % 2^^16) loop
                    for iC in ((2^^14 * i) - 256) % 2^^16) to ((2^^14 * i) + 256) % 2^^16) loop
                        for iD in ((2^^14 * i) - 256) % 2^^16) to ((2^^14 * i) + 256) % 2^^16) loop
                            for iE in ((2^^14 * i) - 256) % 2^^16) to ((2^^14 * i) + 256) % 2^^16) loop
                                for iF in ((2^^14 * i) - 256) % 2^^16) to ((2^^14 * i) + 256) % 2^^16) loop
                                    
                                end loop;
                            end loop;
                        end loop;
                    end loop;
                end loop;
            end loop;
        end loop;                            
end Behavioral;

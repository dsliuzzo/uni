#elettronica_digitale 
#appunti 
# VHDL
## Introduzione
- **VHDL** = _Very High Speed Integrated Circuits Hardware Description Language_
- linguaggio per **descrivere sistemi hardware**, usabile per **sintesi** e/o **simulazione** (sviluppato dal DoD USA)
- vantaggi:
    - indipendente dal tool CAD (cosa impossibile con gli schematici)
    - indipendente dall'architettura di implementazione → codice riutilizzabile su piattaforme diverse (attenzione se si usano risorse specifiche del dispositivo)
    - stesso linguaggio per simulazione e sintesi
    - modellabile a qualunque livello gerarchico (chip, scheda, sistema)

### Sintesi
- processo di conversione del codice VHDL in **elementi fisici** specifici dell'hardware scelto
- il tool deve conoscere l'architettura del dispositivo per generare una **netlist** (EDIF) → richiede una libreria di primitive (`unisim`)
- oltre a tradurre fa riduzione logica, ottimizzazione e usa risorse specifiche della tecnologia target (clock globali, set/reset globali, registri nelle celle di I/O)

|Termine|Significato|
|---|---|
|**Netlist**|descrizione testuale della connettività del circuito: lista di connettori, di istanze e, per ogni istanza, dei segnali collegati ai suoi terminali (+ attributi)|
|**EDIF**|_Electronic Data Interchange Format_, formato standard per specificare una netlist|
|**EDN**|_Electronic Data Netlist_|
|**NGC**|netlist che contiene sia dati logici che _constraints_, sostituisce EDIF + NCF|

### Elementi strutturali

| Elemento       | Cos'è                                                  |
| -------------- | ------------------------------------------------------ |
| `entity`       | interfaccia                                            |
| `architecture` | implementazione / funzione / comportamento             |
| `package`      | insieme di dichiarazioni (tipi, costanti, funzioni)    |
| `library`      | collezione di oggetti VHDL compilati                   |

## Entity

Descrive **solo l'interfaccia** (nessun comportamento): nome, porte, per ogni porta direzione, tipo e dimensione.

```vhdl
entity FullAdd is
	port(
		A, B, C : in bit;
		S, Co   : out bit
	);
end FullAdd;
```

- `bit` è un tipo standard: viene riconosciuto senza includere librerie, e ne sono sottintesi range e operatori

### Modi delle porte

| Modo     | Significato                                                                     |
| -------- | ------------------------------------------------------------------------------- |
| `in`     | sola lettura                                                                    |
| `out`    | sola scrittura (**non** si può leggere dentro l'architecture), drivers multipli |
| `inout`  | bidirezionale                                                                   |

- capita di dover usare un segnale di output **all'interno** del circuito stesso (leggerlo) → uso `inout`
- alternativa più pulita: segnale interno letto internamente e poi assegnato all'`out`

## Architecture
- è obbligatorio descrivere **prima la Entity** e poi l'architecture
- è **sempre legata a una specifica entity**
- le porte della entity sono visibili come segnali dentro l'architecture
- contiene istruzioni **concorrenti**

```vhdl
architecture MyFA of FullAdd is
	-- parte DICHIARATIVA
begin
	-- parte DESCRITTIVA
end MyFA;
```

| Parte                                  | Contenuto                                                                        |
| -------------------------------------- | -------------------------------------------------------------------------------- |
| tra `is` e `begin` (**dichiarazioni**) | tipi, subtype, costanti, segnali, componenti                                     |
| tra `begin` e `end` (**definizioni**)  | assegnazioni di segnali, processi, istanze di componenti, istruzioni concorrenti |

- tra `begin` ed `end` si può usare una descrizione:
    - **strutturale**: richiamo di entity/componenti descritti altrove
    - **comportamentale**: approccio più ad alto livello, slegato dallo schematic del circuito

```vhdl
architecture EXAMPLE of STRUCTURE is
	subtype DIGIT is integer range 0 to 9;
	constant BASE : integer := 10;
	signal DIGIT_A, DIGIT_B : DIGIT;
begin
	...
end EXAMPLE;
```

## Segnali

Per definire il funzionamento interno bisogna dare un nome ai collegamenti, che avranno un corrispettivo **fisico** (fili).

```vhdl
signal identificatore : tipo;
```

- dichiarati nell'architecture (tra `is` e `begin`), **visibili solo al suo interno**
- negli esempi: `signal datain : std_logic;` `signal addr : bit_vector(3 downto 0);`

![[VHDL-1791367673158.webp|center|458]]

```vhdl
architecture MyFA of FullAdd is
	signal p    : bit;
	signal x, y : bit;
begin
	p  <= A xor B;
	x  <= p nand C;
	y  <= A nand B;
	S  <= C xor p;
	Co <= x nand y;
end MyFA;
```

`<=` = statement di assegnazione:

- **congruenza** tra i membri (stesso tipo)
- a sinistra **non** possono esserci porte `in`
- i segnali possono sia ricevere che cedere il valore

## Le istruzioni sono concorrenti

Non importa l'ordine in cui scrivo gli statement dell'architecture: sono eseguiti **in parallelo**, perché sto descrivendo uno schema circuitale.

```vhdl
x <= a and b;      -- equivale a scriverle invertite
y <= c and x;
```

## Tipi

- ogni segnale ha un **tipo** = insieme di valori che può assumere (in un'assegnazione può assumere **solo** valori del suo tipo)
- il tipo **deve sempre essere dichiarato**: nelle porte dell'entity o nell'architecture
- in un'assegnazione i tipi a sinistra e a destra **devono corrispondere**

### Tipi standard

|Descrizione|Keyword|Valori|
|---|---|---|
|Logico|`boolean`|`false`, `true`|
|Bit|`bit`|`'0'`, `'1'`|
|Caratteri|`character`|set ASCII|
|Interi|`integer`|da -(2^31-1) a 2^31-1|
|Reali|`real`|±1.7e+38 circa|

```vhdl
entity FULLADD is
	port(A, B, CIN : in bit;
	     SUM       : out bit;
	     CARRY     : out boolean);
end FULLADD;
```

### IEEE Standard logic
I segnali possono avere più stati oltre a `'0'` e `'1'`. Lo standard **IEEE 1164** definisce `std_logic` con 9 valori:
![[VHDL-1791986491548.webp|center|518]]
Quando un segnale non viene inizializzato automaticamente a '0' (erroneamente), potremmo generare dei conflitti di assegnazione, che possono essere risolti con il tipo `std_logic` che può assumere i seguenti valori

| Valore | Significato       |                                                                                                 |
| ------ | ----------------- | ----------------------------------------------------------------------------------------------- |
| `0`    | Force 0           | bit pari a 0                                                                                    |
| `1`    | Force 1           | bit pari a 1                                                                                    |
| `X`    | Unknown (forzato) | potrebbe succedere nell'intorno di $t=0$; se succede dopo è grave                               |
| `L`    | Weak Low          | Potrebbe risultare tensione poso superiore a $0 \ V$ ideale, il circuito riconosce ugualmente 0 |
| `H`    | Weak High         | Potrebbe risultare tensione poso inferiore a $5 \ V$ ideali, il circuito riconosce ugualmente 1 |
| `W`    | Weak Unknown      | Stato logico non forzato a indefinito                                                           |
| `Z`    | High Impedance    | Rappresenta il circuito aperto (che sia voluto o no)                                            |
| `U`    | Uninitialized     | Inizio simulazione $t = 0$                                                                      |
| `-`    | Don't Care        |                                                                                                 |

```vhdl
library IEEE;
use IEEE.Std_Logic_1164.all;     -- rende visibile il package

signal A, B, Z : std_logic;
signal BUSA    : std_logic_vector(7 downto 0);   -- come bit_vector ma con 9 stati per digit
signal BUSB    : std_ulogic_vector(7 downto 0);  -- versione senza risoluzione
BUSA <= "ZZZZZZZZ";
```

- `std_logic` **ha la funzione di risoluzione** → permette più driver sullo stesso segnale (`std_ulogic` no)
- definita in `std_logic_1164.vhd`

**Tabella di risoluzione**
Riga = segnale C, colonna = segnale B (due driver sullo stesso segnale).

| **C \ B** | **U** | **X** | **0** | **1** | **Z** | **W** | **L** | **H** | **-** |
| --------- | ----- | ----- | ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| **U**     | U     | U     | U     | U     | U     | U     | U     | U     | U     |
| **X**     | U     | X     | X     | X     | X     | X     | X     | X     | X     |
| **0**     | U     | X     | 0     | X     | 0     | 0     | 0     | 0     | X     |
| **1**     | U     | X     | X     | 1     | 1     | 1     | 1     | 1     | X     |
| **Z**     | U     | X     | 0     | 1     | Z     | W     | L     | H     | X     |
| **W**     | U     | X     | 0     | 1     | W     | W     | W     | W     | X     |
| **L**     | U     | X     | 0     | 1     | L     | W     | L     | W     | X     |
| **H**     | U     | X     | 0     | 1     | H     | W     | W     | H     | X     |
| **-**     | U     | X     | X     | X     | X     | X     | X     | X     | X     |

- es. `0` e `1` in conflitto → `X`; `Z` cede sempre all'altro valore (utile per i bus tri-state)

## Modelli gerarchici e component
VHDL permette la modellazione **gerarchica**: un modulo si assembla a partire da sotto moduli.

![[VHDL-1791038126249.webp|center|405]]
Possiamo riutilizzare entity già definite:

```vhdl
entity RCA2 is
	port(
		A1, A0 : in bit;
		B1, B0 : in bit;
		Cin    : in bit;
		Cout   : out bit;
		S1, S0 : out bit
	);
end RCA2;

architecture MyRCA2 of RCA2 is

	signal C1 : bit;

	component FullAdd    -- ricercato nella directory di lavoro
		port(
			A, B, C : in bit;
			S, Co   : out bit
		);
	end component;

begin
	FA0: FullAdd port map (A0, B0, Cin, S0, C1);
	FA1: FullAdd port map (A1, B1, C1, S1, Cout);
end MyRCA2;
```

- **dichiarazione** (`component`): nella parte dichiarativa (tra `is` e `begin`), deve rispecchiare le porte della entity
- **istanziazione**: dopo `begin`, con una **label** per ogni utilizzo del componente (se lo uso 2 volte, 2 istanze con label diverse)
- i segnali di connessione tra istanze (come `C1`) sono dei _wires_ da dichiarare
- i nomi delle porte del component hanno **visibilità locale**

### Associazione delle porte

| Tipo                      | Sintassi                           | Note                                                                                                                           |
| ------------------------- | ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| **posizionale** (default) | `port map (A0, B0, Cin, S0, C1)`   | conta l'**ordine** in cui passo i segnali                                                                                      |
| **per nome**              | `port map (A => A0, B => B0, ...)` | a sinistra i **formali** (porte del component), a destra gli **attuali** (segnali dell'architecture); indipendente dall'ordine |

```vhdl
MODULE1: HALFADDER
	port map (A => A, SUM => W_SUM, B => B, CARRY => W_CARRY1);
```
## Operatori

| Categoria   | Operatori                                        |
| ----------- | ------------------------------------------------ |
| Logici      | `not`, `and`, `or`, `nand`, `nor`, `xor`, `xnor` |
| Relazionali | `=`, `/=`, `<`, `<=`, `>`, `>=`                  |
| Shift       | `sll`, `srl`                                     |
| Aritmetici  | `+`, `-`, `*`, `/`, `mod`, `abs`                 |
## Array

Insieme di oggetti **dello stesso tipo**. Standard: `bit_vector` (array di `bit`), `string` (array di `character`). Si possono definire array anche di altri tipi.
### Dichiarazione e assegnazione

```vhdl
signal ADD_BUS      : bit_vector(31 downto 0);
signal DATA_BUS     : bit_vector(0 to 7);
signal INTERNAL_BUS : bit_vector(1 to 8);
signal EXT_BUS      : bit_vector(31 downto 24);
```

- `downto` → MSB a sinistra (indice alto → basso), `to` → indice crescente
- ❌ `bit_vector(0 downto 31)` / `bit_vector(7 to 0)` (range al contrario = vuoto)
- l'assegnazione tra array avviene **per posizione**, non per indice: `DATA_BUS <= INTERNAL_BUS;` → `DATA_BUS(0) <= INTERNAL_BUS(1)` ... `DATA_BUS(7) <= INTERNAL_BUS(8)`
- ❌ `EXT_BUS <= ADD_BUS;` → dimensioni diverse

### Inizializzazione con costanti

- vettore di bit → **virgolette doppie** `"01011010"`
- singolo bit → apici `'1'`

### Slices

Porzione di un array. L'ordine deve essere lo **stesso** della dichiarazione.

```vhdl
ADD_BUS(27 downto 24) <= DATA_BUS(1 to 4);   -- ok
ADD_BUS(24 to 27)     <= DATA_BUS(1 to 4);   -- ❌ direzione opposta
```

### Concatenazione

Raggruppa bit singoli e vettori per formare array.

```vhdl
-- A='1', B='0', C='0', D='1'; A_BUS="010", B_BUS="11101"
Z_BUS <= A & B & C & D;      -- "1001"
BYTE  <= A_BUS & B_BUS;      -- "01011101"
```

### Aggregati

Modo efficiente di assegnare gli elementi di un vettore.

```vhdl
Z_BUS <= (A, B, C, D);                         -- per posizione
Z_BUS <= (3 => '1', 1 downto 0 => '1', 2 => B); -- per indice
BUS   <= (3 => '1', 1 => '0', others => B);     -- others: indipendente dalla dimensione
```

> [!warning] `(A,B,C,D) <= "0101";` → ambiguità tra i tipi, da evitare


## Test bench
>[!important] Test bench
>Permette di simulare il componente del circuito a partire dalla forma d'onda --> in uscita ha forma d'onda.
>Codice `VHDL` per rappresenta il circuito --> descrizione temporale delle forme d'onda

--> **Regole**
1. Non ha corrispondenza circuitale --> non ha una entity
2. a livello gerarchico frammento di codice prescinde costituzione component da testare
3. `architecture` definisce:
	1. component da simulare
	2. segnali: associare forme d'onda fisiche ad elementi di codice

*es.*
```
A = 0 0
B = 0 1
Cin = 0

A = 1 1
B = 0 1
Cin = 0
```

![[VHDL-1791209382970.webp|center|601]]
``` vhdl
Entity SimRCA2 is
end SimRCA2;

Architecture mySimRCA2 of SimRCA2 is
component RCA2
port(
	A1, A0: in bit;
	B1, B0: in bit:
	Cin: in bit;
	Cout, S1, S0: out bit
);
end component;
signal A1, A0, B1, B0, Cin, Cout, S1, S0: bit;

-- statement non concorrenti definiti da process: tutto ciò che contiene non è sequenziale
begin
	process begin
		-- t=0
		A1 <= '0'; A0 <= '0';
		B1 <= '0'; B0 <= '1'; Cin <= '0';
		wait for 10ns;
		-- t=10
		A1 <= '1'; A0 <= '1':
		wait for 10ns;
		-- t=20
		A1 <= '0'; A0 <= '1';
		B1 <= '1'; B0 <= '0';
		Cin <= '1';
		wait for 10ns;
	end process
	-- dichiarazione: circuit under test
	CUT: RCA2
		port map(A1,A0,B1,B0,Cin,Cout,S1,S0);
end mySimRCA2;
```

## When - else
*es.* Full adder con multiplexer
![[1. Reti logiche-1790174274976.webp|center|453]]
``` vhdl
Entity FullAdd2 is
port(
	A, B, Cin: in bit;
	Cout, S: out bit);
end FullAdd2;
Architecture myFA2 of FullAdd2 is
signal y:bit;
begin
	Cout <= Cin when y = '1' else A; -- operazioni di multiplexaggio
	y <= A xor B;
	S <= y xor Cin;
end myFA2
```

*es.* Ripple carry a 4 bit
``` mermaid
flowchart LR
	FA3(FA3) --> FA2(FA2) --> FA1(FA1) --> FA0(FA0)
	Cin --> FA0
	A3 --> FA3
	B3 --> FA3
	A2 --> FA2
	B2 --> FA2
	A1 --> FA1
	B1 --> FA1
	A0 --> FA0
	B0 --> FA0
	FA3 --> C4
	FA3 --> S3
	FA2 --> S2
	FA1 --> S1
	FA0 --> S0
```

``` vhdl
entity RCA4 is
port(
	A,B: in bit_vector(3 downto 0);
	Cin: in bit;
	C4: out bit;
	S: out bit_vector(3 downto 0));
end RCA4;
architecture myRCA4 of RCA4 is
component FullAdd2
port(
	A,B,Cin: in bit;
	Cout,S: out bit);
end component;
signal C: bit_vector(3 downto 1);
begin
	FA0: FullAdd2 port map(A(0),B(0),Cin,C(1),S(0));
	FA1: FullAdd2 port map(A(1),B(1),Cin,C(2),S(1));
	FA2: FullAdd2 port map(A(2),B(2),Cin,C(3),S(2));
	FA3: FullAdd2 port map(A(3),B(3),Cin,C4,S(3))
end myRCA4;
```

## For generate
Il codice può essere compattato, utilizzando lo statement **for**:
- **concorrente** (for generate)
  può essere utilizzata in componente concorrenti
- **sequenziale** (for loop)
  può essere utilizzata solamente all'interno di un process

``` vhdl
entity RCA8 is
	port(
		A,B: in bit_vector(7 downto 0);
		Cin: in bit;
		S: out bit_vector(8 downto 0)); -- l'uscita può essere direttamente un vettore
end RCA8;

architecture myRCA8 of RCA8 is

component FullAdd2
	port(
		A,B,Cin: in bit;
		Cout,S: out bit);
end component;

signal C: bit_vector(8 downto 0); -- assocerò dopo C(8) ad S(8) e C(0) a Cin

begin
	C(0) <= Cin;
	FAi: for i in 1 to 8 generate -- la dichiarazione è implicita e la visibilità è locale al ciclo for
		FullAddi: FullAdd2 port map(A(i-1),B(i-1),C(i-1),C(i),S(i-1)); -- elenchiamo ingressi/uscite in funzione di i
	end generate; -- chiude il for
	S(8) <= C(8);
end myRCA8;
```

questa è una descrizione strutturale, invece con il full adder abbiamo fatto una descrizione comportamentale.
>[!important] Un circuito può fare uso di entrambe le descrizioni

Possiamo anche non utilizzare il component e quindi avere un circuito completamente strutturale/comportamentale (da capire [...]).
Supponendo di avere un [[Porte logiche#Ripple carry adder|ripple carry adder]] che utilizza dei full adder con multiplexer
>[!multi-column]
>
>>[!blank]
>>``` vhdl
>>entity RCA8_v2 is
>>	port(A,B: in bit_vector(7 downto 0);
>>	Cin: in bit;
>>	S: out bit_vector(8 downto 0));
>>end RCA8_v2;
>>
>>architecture myRCA8_v2 of RCA8_v2 is
>>signal c: bit_vector(8 downto 0);
>>signal p: bit_vector(7 downto 0);
>>
>>begin
>>	p <= A xor B; -- possiamo utilizzare dei costrutti aggregati -> stiamo facendo lo xor bit a bit
>>	c(0) <= Cin;
>>	Circ: for i  in 0 to 7 generate
>>		c(i+1) <= B(i) when p(i) = '0' else c(i); -- il costrutto when else è concorrenziale quindi può essere utilizzato
>>		s(i) <= p(i) xor c(i)
>>	end generate;
>>	S(8) <= c(8)
>>end myRCA2_v2;
>>```
>
>>[!blank]
>>![[VHDL-1791367949012.webp|center]]

## Statement sequenziali

- eseguiti **in sequenza**, uno dopo l'altro
- producono (solitamente) logica **sincrona** (macchine a stati, contatori...), ma possono creare anche logica combinatoria

### Process

- un `process` è uno statement **concorrente** che racchiude statement **sequenziali**
- gli statement interni sono eseguiti in ordine; **non** si possono inserire statement concorrenti
- esiste **solo** nell'architecture

```vhdl
etichetta : process (sensitivity list)
begin
	-- sequential statements
end process etichetta;
```

- **sensitivity list**: lista di segnali; ogni **evento** su un segnale della lista attiva il process

```vhdl
process (clock, reset)
begin
	if (reset = '0') then
		q <= '0';
	elsif (clock'event and clock = '1') then   -- fronte di salita
		q <= d;
	end if;
end process;
-- = flip-flop D con clear asincrono (FDC)
```

> [!tip] `clock'event and clock='1'` si può scrivere anche `rising_edge(clock)` (richiede `std_logic`)

### `if ... then ... else`

```vhdl
if (cond1) then
	...        -- eseguito se cond1 è TRUE
elsif (cond2) then
	...        -- eseguito se cond2 TRUE e cond1 FALSE
else
	...
end if;
```

- valutazione **in ordine** dall'alto verso il basso

### Latch involontari

```vhdl
process (address)
begin
	if (address = "01") then
		chipselect <= '1';
	end if;               -- manca l'else!
end process;
```

Se `address` ≠ `"01"`, `chipselect` **mantiene il valore** → il tool sintetizza un **latch** (equivale a `else chipselect <= chipselect;`). → in logica combinatoria **assegnare sempre il segnale in tutti i rami** (`else` completo).

### `case`

```vhdl
case instruction is
	when add  => result <= sum;
	when sub  => result <= diff;
	when mult => result <= prod;
	when others => null;       -- tutti i casi devono essere coperti
end case;
```

### For loop

```vhdl
for i in 0 to 7 loop
	-- sequential statements    -- eseguito n volte
end loop;

while condition loop            -- condition = boolean, testata PRIMA di ogni iterazione
	-- sequential statements    -- se subito false, il loop non viene eseguito
end loop;
```

- nel `while` il parametro va definito esplicitamente (es. `variable i : integer := 0;` e incrementato con `i := i + 1;`)

```vhdl
process (oe, data_in)
	variable i : integer := 0;
begin
	if (oe = '1') then
		while i < 8 loop
			data_out(i) <= data_in(i);
			i := i + 1;
		end loop;
	else
		data_out <= (others => 'Z');   -- alta impedenza → buffer tri-state
	end if;
end process;
```








---

``` vhdl
entity RCA8_v3 is
	port(A,B: in bit_vector(7 downto 0);
	Cin: in bit;
	S: out bit_vector(8 downto 0));
end RCA8_v3;

architecture myRCA8_v3 of RCA8_v3 is
signal c: bit_vector(8 downto 0);
signal p: bit_vector(7 downto 0);

begin
	p <= A xor B;
	S(7 downto 0) <= p xor c(7 downto 0); -- posso fare riferimento a dei sottovettori specificando gli indici
	-- non possiamo usare il when else nell'aggregazione anche su c: nel confronto dovrei elencare tutte le possibili combinazioni di p
	c(8 downto 1) <= p and c(7 downto 0) or A and B;
	S(8) <= c(8);
	c(0) <= Cin;
end myRCA8_v3;
```

test bench
``` vhdl
entity SimRCA8 is
end SimRCA8;
architecture mySim of SimRCA8 is
component RCA8_v3
	port(
		A,B: in bit_vector(7 downto 0);
		Cin: in bit;
		S: out bit_vector(8 downto 0));
end component;

signal A,B: bit_vector(7 downto 0);
signal Cin: bit;
signal S: bit_vector(8 downto 0);

begin
	cut: RCA8_v3 port map(IA,IB,ICin,OS);
	process begin
		-- per sequenze binarie usiamo i " "
		-- t = 0 --
		IA <= "00000000";
		IB <= "11111111";
		ICin <= '1';
		wait for 10 ns;
		-- t = 10 --
		ICin <= '0';
		wait for 10 ns;
		-- t = 20 --
		IA <= (others => '1'); -- tutti i bit di A assumono il valore 1
		wait; -- buona prassi - la simulazione riparte da 0 dopo aver concluso, fino a quando non si esaurisce il tempo totale di simulazione
	end process
end mySim
```


carry look ahead
``` vhdl
entity CLA is
	port(
		A,B: in bit_vector(2 downto 0);
		Cin: in bit;
		c: out bit_vector(3 downto 1));
end CLA;
architecture myCLA of CLA is
signal p,g: bit_vector(2 downto 0);
begin
	p <= A xor B;
	g <= A and B;
	-- and e or misti richiedono le parentesi
	c(1) <= g(0) or (p(0) and Cin);
	c(2) <= g(1) or (p(1) and g(0)) or (p(1) and p(0) and Cin);
	c(3) <= g(2) or (p(2) and g(1)) or (p(2) and p(1) and g(0)) or (p(2) and p(1) and p(0) and Cin);
end myCLA;
```
^cla

Teoria: [[Porte logiche#Carry look ahead|carry look ahead]].


``` vhdl
entity FA is
	port(	a, b, cin : in bit;
			cout, s   : out bit);
end FA;

architecture Behavioral of FA is
signal p: bit;
begin
  p <= a xor b;
  cout <= a when p='0' else cin;
  s <= p xor cin;
end Behavioral;
```

RTL analisys -> open elaborated design

usiamo il FA come component in un RCA

add sources -> add or create design sources -> create file -> finish

``` vhdl
entity RCA is
port(
	a,b: in bit_vector(3 downto 0);
	cin: in bit;
	s: out bit_vector(4 downto 0));
end RCA;

architecture Struct of RCA is

component FA is
	port(	a, b, cin : in bit;
			cout, s   : out bit);
end component;

signal c: bit_vector(4 downto 0);

begin
	FAgen: for i in 0 to 3 generate
		fullAdd: FA port map(a(i), b(i), c(i), c(i+1), s(i));
		c(0) <= cin;
		s(4) <= c(4);
	end generate;
end Struct;
```

add sources -> simulation source -> create file -> nome -> finish

``` vhdl
entity TestECA4 is

end TestECA4;

architecture Behavioral of TestECA4 is

component RCA
	port(
		a,b: in bit_vector(3 downto 0);
		cin: in bit;
		s: out bit_vector(4 downto 0));
end component;
signal a, b: bit_vector(3 downto 0);
signal cin: bit;
signal s: bit_vector(4 downto 0);

begin
	Circ: RCA port map(a, b, cin, s);
	process begin
		cin <= '0';
		a <= (others => '1');
		b <= (others => '0');
		wait for 10 ns;
		cin <= '1';
		wait for 10 ns;
		-- wait;
	end process;
end Behavioral;
```


Uso di librerie esterne
```vhdl
library ieee;
use ieee.numeric_bit.all; -- utile per il to_unsigned --
-- generare tutte le possibili combinazioni degli operandi
-- [...] --
begin
	Circ: RCA port map(a, b, cin, s);
	process begin
		cin <= '0';
		for i in 0 to 15 loop -- versione sequenziale del loop
			for j in 0 to 15 loop
				a <= bit_vector(to_unsigned(i, 4));
				b <= bit_vector(to_unsigned(j, 4));
				wait for 10 ns;
			end loop;
		end loop;
		-- wait;
	end process;
end Behavioral;
```

aggiungiamo un ulteriore FA4 per gestire il segno
mandiamo `c(4)` a FA4 insieme a una copia dei bit più significativi.

``` vhdl
entity RCA is
port(
	a,b: in bit_vector(3 downto 0);
	cin: in bit;
	s: out bit_vector(4 downto 0));
end RCA;

architecture Struct of RCA is

component FA is
	port(	a, b, cin : in bit;
			cout, s   : out bit);
end component;

signal c: bit_vector(5 downto 0);

begin
	FAgen: for i in 0 to 3 generate
		fullAdd: FA port map(a(i), b(i), c(i), c(i+1), s(i));
		c(0) <= cin;
		s(4) <= c(4);
	end generate;
	FAmsb: FA port map(a(3), b(3), c(4), c(5), s(4));
end Struct;
```


``` vhdl
library IEEE; -- senior member
use IEEE.std_logic_1164.all;

entity RCA_CLA is
	port(
		A,B: in std_logic_vector(3 downto 0);
		cin: in std_logic;
		ORCA, OCLA: out std_vector(4 downto 0)
	)
end RCA_CLA;

architecture Esx of RCA_CLA is

signal p, g: std_logic_vector(4 downto 0);
signal c: std_logic_vector(5 downto 0);

signal pp, gg: std_logic_vector(4 downto 0);
signal cc: std_logic_vector(5 downto 0);

begin
	p(3 downto 0) <= A xor B;
	p(4) <= p(3); -- estendere gli operandi con segno
	g(3 downto 0) <= A and B;
	g(4) <= g(3);
	c(5 downto 1) <= g or (p and c(4 downto 0));
	ORCA <= p xor c(4 downto 0);
	
	pp <= A xor B;
	gg <= A and B;
	pp(4) <= pp(3);
	gg(4) <= gg(3);
	cc(0) <= cin;
	cc(1) <= gg(0) or (pp(0) and c(0));
	cc(2) <= gg(1) or (pp(1) and gg(0) or pp(1) and pp(0) and cc(0));
	cc(3) <= gg(2) or (pp(2) and gg(1)) or (pp(2) and pp(1) and gg(0)) or (pp(2) and pp(1) and pp(0) and c(0));
	cc(4) <= gg(3) or (pp(3) and gg(2)) or (pp(3) and pp(2) and gg(1)) or (pp(3) and pp(2) and pp(1) and gg(0)) or (pp(3) and pp(2) and pp(1) and pp(0) and cc(0));
	OCLA <= pp xor cc(4 downto 0)
end Esx;
```

``` vhdl
library IEEE; -- senior member
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;

entity test is
end test;

architecture Sim of test is

component RCA_CLA
	port(
		A,B: in std_logic_vector(3 downto 0);
		cin: in std_logic;
		ORCA, OCLA: out std_logic_vector(4 downto 0)
	);
end component;
signal IA, IB: std_logic_vector(3 downto 0);
signal Icin: std_logic;
signal SRCA, SCLA: std_logic_vector(4 downto 0);

begin
	CUT: RCA_CLA port map(IA,IB,Icin,SRCA,SCLA);
	process begin
		Icin <= 0;
		IA <= (others => '0');
		IB <= (others => '1');
		for i in -8 to 7 loop
			IA <= conv_std_logic_vector(i, 4);
			for j in -8 to 7 loop
				IB <= conv_std_logic_vector(j, 4);
				wait for 10 ns;
			end loop;	
		end loop;
end Sim;
```

# Circuiti sequenziali in vhdl
[[Circuiti integrati digitali#Circuiti sequenziali|circuiti sequenziali]]

Ciò che scriviamo all'interno del process è un gruppo di statement sequenziali, ma il process può essere messo in qualsiasi posizione dell'architecture senza modificare il suo funzionamento.

>[!warning] Usare un `if then else` fuori dal `process` o una istanziazione fuori dal process all'esame sono considerati errori gravi

## Latch
[[Circuiti integrati digitali#Latch|latch]]
``` vhdl
Library IEEE;
use ieee.std_logic_1164.all;

entity LatchN is
port(
	D, clk: in std_logic;
	Q: out std_logic);
end LatchN;

architecture myLN of LatchN is
-- prima di qualsiasi cosa devo verificare
-- se clk = 0
--   Q <= D
-- altrimenti Q non cambia
begin
	process (clk, D) begin -- va aggiunta la sensitivity list
		if clk = '0' then Q <= D;
		-- else: non serve, Q non cambia e quindi non lo scrivo
		end if;
	end process;
end myLN;
```

>[!important] Sensitivity list
>Elenco di tutti i segnali o porte di ingresso del circuito che in maniera diretta possono far cambiare un altro segnale o una porta di uscita.

## Flip-Flop
[[Circuiti integrati digitali#Flip-Flop|flip-flop]]
descrizione di un flip flop sensibile ai segnali di salita
![[Sequenziali-flipflop-semplice.svg|center|250]]
``` vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity FF_R is
port (
	D, clk:in std_logic;
	Q: out std_logic);
end FF_R;

architecture behav of FF_R is
begin
	process(clk) begin -- solo il clk perchè nessun cambiamento dell'ingresso D può direttamente provocare una commutazione su Q
		if rising_edge(clk) then-- verifichiamo se si verifica l'evento attivo del clk (fronte di salita). Usiamo il costrutto rising_edge
			Q <= D;
		end if;
	end process;
end behav;
```

supponendo che il FF sia sensibile al fronte di discesa
![[Sequenziali-flipflop-discesa.svg|center|250]]
``` vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity FF_F is
port (
	D, clk:in std_logic;
	Q: out std_logic);
end FF_F;

architecture behav of FF_F is
begin
	process(clk) begin -- solo il clk perchè nessun cambiamento dell'ingresso D può direttamente provocare una commutazione su Q
		if falling_edge(clk) then-- verifichiamo se si verifica l'evento attivo del clk (fronte di discesa). Usiamo il costrutto falling_edge
			Q <= D;
		end if;
	end process;
end behav;
```

Supponiamo ora di inserire il preset
![[Sequenziali-flipflop-discesa-preset.svg|center|250]]
``` vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity FF_RP is
port (
	D, clk, Pr: in std_logic; -- il Pr è asincrono rispetto al clk (usiamo il Preset attivo alto, per forzare l'uscita a 1 dobbiamo portare il Pr a 1)
	Q: out std_logic);
end FF_RP;

architecture behav of FF_RP is
begin
	process(clk, Pr) begin -- aggiungo alla sensitivity list il Pr
		if (Pr = '1') then Q <= '1';
		else
			if falling_edge(clk) then
				Q <= D;
			end if;
		end if;
	end process;
end behav;
```

## Registri
[[Circuiti integrati digitali#Registri|registri]]
Supponiamo di voler descrivere il comportamento di un registro a 4 bit
questo registra usa 4 FF_RP
ogni FF riceve una parola in ingresso a 4 bit, il segnale di clock condiviso (arriva a tutti e 4), anche il Pr condiviso da tutti i FF e restituiscono Q
![[Sequenziali-pipo-preset.svg|center]]
Lo possiamo rappresentare con un singolo blocco
![[Sequenziali-registro-4bit.svg|center|300]]
``` vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity Reg4b is
	port(
		clk, Pr: in std_logic;
		D: in std_logic_vector(3 downto 0);
		Q: out std_logic_vector(3 downto 0));
end Reg4b;

architecture myReg4b of Reg4b is
-- non ci servono signal perchè tutti i FF ricevono direttamente gli ingressi
-- ho però bisogno del component per riprendere FF_RP
component FF_RP port(
	D, clk, Pr: in std_logic;
	Q: out std_logic);
end component;
begin
	FF0: FF_RP port map(D(0), clk, Pr, Q(0));
	FF1: FF_RP port map(D(1), clk, Pr, Q(1));
	FF2: FF_RP port map(D(2), clk, Pr, Q(2));
	FF3: FF_RP port map(D(3), clk, Pr, Q(3));
	-- si potrebbe usare anche il for generate con lo stesso risultato
end myReg4b;
```
si può fare anche
``` vhdl
architecture myReg4b of Reg4b is
begin
	process(clk, Pr) begin
		for i in 0 to 3 loop
			if (Pr = '1') then Q(i) <= '1'; else
				if falling_edge(clk) then Q(i) <= D(i);
				end if;
			end if;
		end loop;
	end process;
end architecture;
```
ma possiamo anche lavorare direttamente con il vettore
``` vhdl
architecture myReg4b of Reg4b is
begin
	process(clk, Pr) begin
		if (Pr = '1') then Q <= (others => '1'); else
			if falling_edge(clk) then Q <= D;
			end if;
		end if;
	end process;
end architecture;
```

modificare leggermente il codice del registro a 4 bit ad un codice generico a N bit
``` vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity RegNb is
	generic(n: integer := 4);
	port(
		clk, Pr: in std_logic;
		D: in std_logic_vector(n-1 downto 0);
		Q: out std_logic_vector(n-1 downto 0));
end RegNb;

architecture myRegNb of RegNb is
begin
	process(clk, Pr) begin
		if (Pr = '1') then Q <= (others => '1'); else
			if falling_edge(clk) then Q <= D;
			end if;
		end if;
	end process;
end architecture;
```

### Test bench registro
>[!important] Duty cycle
>rapporto tra durata stato alto e l'intero periodo di clock in percentuale

Definiamo:
- $t_{\text{hold}}=1 \ ns$
- $t_{\text{setup}} = 2 \ ns$
![[VHDL-timing-testbench-clock.svg|center|500]]

>[!question] Osservazione
>Dopo l'evento attivo del clk (fronte di discesa a 10 ns, dove viene campionato D = 1), da 11 ns in poi (a $t_{hold}$ rispettato) D potrebbe già cambiare. Il nuovo valore verrebbe letto al successivo evento attivo, cioè a 20 ns.
>Non ha senso variare D non appena finisce il $t_{hold}$: basta mantenerlo stabile fino al successivo evento attivo meno il $t_{setup}$, cioè $20 - 2 = 18$ ns. In questo modo il $t_{hold}$ è soddisfatto automaticamente.
>Lo stesso vale per il cambio successivo: D torna a 0 a 18 ns (letto a 20 ns) e a 1 a 28 ns (letto a 30 ns, $30 - 2 = 28$).

``` vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity tb_Reg is
	generic(n: integer := 8);
end tb_Reg;

architecture SimReg of tb_Reg is
component RegNb
	generic(n: integer := 4);
	port(
		clk, Pr: in std_logic;
		D: in std_logic_vector(n-1 downto 0);
		Q: out std_logic_vector(n-1 downto 0));
end component;

signal clk, Pr: std_logic := '0';
signal D, Q: std_logic_vector (n-1 downto 0);
constant T:time := 10 ns;

begin
	circ: RegNb generic map(n) port map(clk, Pr, D, Q);
	-- definiamo dei process che agiranno in parallelo (invertire ProcPr e ProcD non cambia il flusso di esecuzione)
	ProcPr: process begin -- t = 0
		Pr <= '0';
		wait for 2 ns; -- t = 2 ns
		Pr <= '1';
		wait for 2 ns; -- t = 4 ns
		Pr <= '0';
		wait; -- senza wait finale il process ricomincia e ripete il preset ogni 4 ns
	end process;
	ProcD: process begin -- il tempo di attesa tra un cambiamento e l'altro di D sarà sempre pari al periodo del clk, quindi a questo punto definiamo una costante
		D <= (others => '0');
		wait for 8 ns; -- t = 8 ns
		D <= (others => '1');
		wait for T; -- t = 18 ns
		D <= (others => '0');
		wait for T; -- t = 28 ns
		D <= (others => '1');
		wait; -- senza wait finale il process ricomincia da D = 0
	end process;
	Prclk: process begin -- il clk ha già un valore iniziale specificato nella sua dichiarazione
		wait for T/2;
		clk <= not clk;
	end process;
end SimReg;
```

### Registro a 8 bit con clear e set
Registro a 8 bit con **clear asincrono** e **set sincrono** ([[Circuiti integrati digitali#Segnali di preset e clear|preset e clear]]):
>[!multi-column]
>
>>[!blank]
>>- `clr` compare nella sensitivity list ed è controllato prima del fronte di clock: appena vale `'1'` azzera l'uscita, indipendentemente dal clock;
>>- `set` viene controllato solo all'interno di `rising_edge(clk)`: porta tutti i bit a `'1'` solo in corrispondenza di un fronte di salita;
>>- se nessuno dei due è attivo, al fronte di salita il registro memorizza l'ingresso `D`.
>
>>[!blank]
>>![[VHDL-reg8sc.svg|center]]

``` vhdl
Library IEEE;
use ieee.std_logic_1164.all;

entity Reg8SC is
	port(
		D: in std_logic_vector(7 downto 0);
		clk, clr, set: in std_logic;
		Q: out std_logic_vector(7 downto 0)
	);
end Reg8SC;

architecture behav of Reg8SC is
begin
	process(clk, clr) begin
		if (clr = '1') then Q <= (others => '0');
		elsif rising_edge(clk) then -- alternativamente a else if
			if (set = '1') then Q <= (others => '1');
			else Q <= D;
			end if;
		end if;
	end process;
end behav;
```
^reg8sc

## Sommatore sincrono (registri + RCA)
Ripple carry sincronizzato (implementazione del clock): uniamo registri e reti combinatorie.
- In ingresso sugli operandi mettiamo dei **registri** sensibili ai fronti di salita del clock: il circuito riceve la nuova coppia di dati solo quando c'è un fronte di salita del clock.
- Deve essere sincronizzata anche l'uscita: inseriamo un ulteriore registro, identico a quelli usati per gli ingressi, che contiene l'uscita del ripple carry. L'uscita di questo registro diventa l'**uscita sincronizzata** del sommatore.
- A questi registri possiamo aggiungere un ulteriore segnale di controllo (es. segnale di clear).

Tutti i registri sono comandati dallo stesso clock, quindi ingressi e uscita cambiano solo sui fronti di salita.
>[!multi-column]
>
>>[!blank]
>>![[VHDL-sommatore-rca.svg|center|600]]
>
>>[!blank]
>>![[VHDL-sommatore-reg-rca.svg|center]]

Internamente l'RCA può essere descritto con i segnali di **generate** e **propagate** di ogni bit:
- $g_i = A_i \cdot B_i$: il bit $i$ genera un riporto indipendentemente dal riporto entrante;
- $p_i = A_i \oplus B_i$: il bit $i$ propaga il riporto entrante;
- $c_{i+1} = g_i + p_i \cdot c_i$ e $S_i = p_i \oplus c_i$.

![[VHDL-sommatore-carry-gp.svg|center]]

Con un approccio strutturale dovremmo istanziare e collegare ogni component (registri e full adder): seguiamo quindi un approccio `behavioural`, descrivendo i registri con un process e il sommatore con assegnazioni concorrenti basate su $g$ e $p$.
Gli ingressi sono a `4 bit` in complemento a 2. La somma di due numeri a 4 bit può richiedere 5 bit, quindi gli operandi vengono estesi in segno di un bit (il bit 4 di $p$ e $g$ si calcola ripetendo il bit di segno `A(3)`, `B(3)`) e l'uscita `SS` è a 5 bit.

``` vhdl
Library IEEE;
use ieee.std_logic_1164.all;

entity RegAdd4 is
	port(
		AA, BB: in std_logic_vector(3 downto 0);
		clk, clr: in std_logic;
		SS: out std_logic_vector(4 downto 0)
	);
end RegAdd4;

architecture myRA of RegAdd4 is
signal A, B: std_logic_vector(3 downto 0);
signal S: std_logic_vector(4 downto 0);
signal carry: std_logic_vector(5 downto 0);
signal p, g: std_logic_vector(4 downto 0);

begin
	-- registri: il corpo del process è sequenziale
	process(clk, clr) begin
		if (clr = '1') then
			A <= (others => '0');
			B <= (others => '0');
			SS <= (others => '0');
		elsif rising_edge(clk) then
			A <= AA; B <= BB; SS <= S;
		end if;
	end process;
	-- sommatore: assegnazioni concorrenti fuori dal process
	p(4) <= A(3) xor B(3);
	g(4) <= A(3) and B(3);
	p(3 downto 0) <= A xor B;
	g(3 downto 0) <= A and B;
	carry(0) <= '0';
	carry(5 downto 1) <= g or (p and carry(4 downto 0));
	S <= p xor carry(4 downto 0);
end myRA;
```
^regadd4

### Testbench
Il testbench del sommatore sincrono `RegAdd4` deve generare tre cose: il **clock**, l'impulso di **clear** iniziale e la sequenza di **operandi** `AA, BB`. Scelte fatte:
- **periodo parametrizzato**: `constant T: time := 10 ns`, così tutte le attese si scrivono in funzione di $T$ e cambiando il periodo il codice resta valido;
- **clock con duty cycle 50%**: un process dedicato che inverte `clk` ogni $T/2$. Partendo da `clk = '0'`, i fronti di salita (eventi attivi) cadono a 5, 15, 25 ns, ...;
- **process separati** per clock e ingressi: sono concorrenti, quindi il clock gira per tutta la simulazione mentre l'altro process gestisce clear e operandi;
- **clear solo all'inizio**: `clr` resta alto per 2 ns per azzerare i registri, poi torna a 0 (la durata è stata scelta per rispettare il $t_{setup}$, vedi [[#^oss-clear|osservazione]]);
- **operandi**: due `for` annidati su $[-8, 7]$ (tutti i valori su 4 bit in complemento a 2), convertiti con `conv_std_logic_vector(i, 4)`; tra una coppia e la successiva si attende un periodo $T$ (vedi [[#^oss-step|osservazione]]).

``` vhdl
Library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;

entity testb is
end testb;

architecture mySim of testb is
component RegAdd4 port( AA, BB: in std_logic_vector(3 downto 0);
						clk, clr: in std_logic;
						SS: out std_logic_vector (4 downto 0));
end component;

signal AA, BB: std_logic_vector(3 downto 0);
signal clk, clr: std_logic := '0';
signal SS: std_logic_vector(4 downto 0);
constant T: time := 10 ns; -- costante usata per definire il periodo di clock

begin 
	CUT: RegAdd4 port map(AA,BB,clk,clr,SS);
	process begin -- questo process verrà ripetuto in maniera ciclica
		wait for T/2;
		clk <= not(clk);
	end process;
	-- il clear serve solo all'inizio (azzera i registri), poi questo process assegna gli ingressi
	process begin
		clr <= '1'; -- a t = 0 diventa alto
		wait for 2 ns; -- prima era 3 ns: vedi osservazione sulla durata del clear
		clr <= '0';
		-- prima: wait for T/2 - 2 ns - 3 ns; (t_setup = 2 ns, 3 ns già trascorsi)
		wait for T/2 - 2 ns - 2 ns;
		
		for i in -8 to 7 loop
			AA <= conv_std_logic_vector(i, 4); -- assegnamento valori operando AA
			for j in -8 to 7 loop
				BB <= conv_std_logic_vector(j, 4);
				wait for T; -- a passi di un periodo di clock i vincoli sui tempi sono rispettati
			end loop;
		end loop;
	end process;
end mySim;
```

>[!multi-column]
>
>>[!blank]
>>![[VHDL-timing-testbench-clear.svg|center|400]]
>
>>[!question] Osservazione - durata del clear
>>Con $T = 10$ ns il primo fronte di salita del clock cade a $T/2 = 5$ ns. Il clear resta alto da 0 a 2 ns e azzera i registri in modo asincrono; dopo che `clr` torna a 0 bisogna applicare gli ingressi `AA, BB` rispettando il $t_{setup} = 2$ ns, cioè entro $5 - 2 = 3$ ns.
>>Con l'impulso di clear originale da 3 ns, l'attesa `T/2 - 2ns - 3ns` = 0 ns porterebbe ad assegnare gli ingressi a 5 ns, cioè **sopra il fronte di clock** (setup violato). Le soluzioni sono due: ridurre l'impulso di clear o aumentare il periodo. Riducendo il clear a 2 ns, l'attesa `T/2 - 2ns - 2ns` = 1 ns porta a $t = 3$ ns: gli ingressi cambiano esattamente $t_{setup}$ prima del fronte.

^oss-clear

>[!multi-column]
>
>>[!blank]
>>![[VHDL-timing-testbench-step.svg|center|500]]
>
>>[!question] Osservazione - step di T
>>Nei primi 2 ns lavora solo il **clear** (zona blu): azzera i registri in modo asincrono, senza attendere il clock, e gli ingressi sono ancora `U`.
>>Dopo il primo assegnamento a 3 ns basta avanzare a **step di $T$** (`wait for T` nel loop): gli ingressi cambiano a 3, 13, 23 ns, sempre $t_{setup}$ prima dei fronti di salita a 5, 15, 25 ns. Una volta posizionato correttamente il primo cambio, i vincoli temporali restano rispettati per ogni coppia `AA, BB`.

^oss-step

### Diagramma di timing
Analizziamo il diagramma di timing del circuito, privato del segnale di clear per semplicità, per ricavare l'andamento temporale dei segnali `A, B, S, SS`.

![[VHDL-sommatore-noclear.svg|center]]
Assegniamo agli ingressi `AA, BB` dei valori arbitrari, purché rappresentabili su 4 bit in complemento a 2 (intervallo $[-8, 7]$).
![[VHDL-sommatore-timing.svg|center]]
Segniamo gli eventi attivi, cioè i fronti di salita del clock. Prima del primo fronte i registri non hanno ancora campionato nulla, quindi `A, B` hanno valore **indefinito** (`'x'`), e di conseguenza anche `S` e `SS`.
![[VHDL-sommatore-timing-2.svg|center]]
Proseguendo nel tempo:
- ad ogni fronte di salita i registri di ingresso campionano `AA, BB` e li presentano su `A, B`: `0,0` → `3,4` → `-1,1` → `-2,4`;
- il sommatore è una rete combinatoria: `S` cambia poco dopo `A, B`, dopo il ritardo di propagazione dell'RCA $t_{sum}$ (per questo le transizioni di `S` non coincidono con i fronti). Passa da `'x'` a $0+0=0$, poi a $3+4=7$ e a $-1+1=0$;
- il registro di uscita campiona `S` al fronte successivo, quindi `SS` è `S` ritardato di un ciclo: resta `'x'` fino al secondo fronte, poi vale `0`, dal terzo fronte `7` e dal quarto `0`.

Il risultato di una coppia di operandi è quindi disponibile su `SS` un ciclo di clock dopo il fronte in cui è stata campionata su `A, B` (es. `3,4` campionati al 2° fronte → `SS = 7` dal 3° fronte).
![[VHDL-sommatore-timing-3.svg|center]]
Diagramma completo:
![[VHDL-sommatore-timing-4.svg|center]]

### Vincoli sul periodo di clock
Perché il registro di uscita campioni il risultato corretto, `S` deve essere stabile prima del fronte successivo. Ipotizzando ad esempio:
- $t_{sum}=3 \ ns$
- $T = 2 \ ns$

il periodo di clock è più breve del tempo necessario a calcolare la somma: al fronte successivo `S` non è ancora valido e in `SS` verrebbe memorizzato un valore errato. Leggere in anticipo il dato di un sommatore vuol dire ricevere un dato **non valido**.
Deve quindi valere la condizione:
$$
T \geq t_{sum} + t_{setup}
$$
dove $t_{setup}$ è il tempo per cui il dato deve restare stabile all'ingresso del registro prima del fronte di clock ([[Circuiti integrati digitali#Vincoli temporali|vincoli temporali]]).

$t_{sum}$ non è costante: per ogni coppia di valori in ingresso, più full adder deve attraversare il riporto, maggiore sarà il tempo necessario a ricevere il risultato dal sommatore.
Perciò $t_{sum}$ si prende pari al tempo **massimo** che il circuito impiega a generare un risultato, dato in ingresso un qualsiasi valore (**caso peggiore** $t_{sum,\,max}$): è la combinazione di operandi per cui il riporto si propaga attraverso **tutti** i FA (es. $-1+1$: `00001 + 11111`, il bit 0 genera il riporto e tutti gli altri lo propagano). Se il periodo fosse dimensionato su un caso più favorevole, per alcuni operandi il registro di uscita leggerebbe `S` in anticipo, campionando un risultato non ancora valido.

Questa operazione si fa per tutti i circuiti sincroni:
$$
\text{worst case} + t_{setup} = \text{periodo di clock a cui lavora l'intero sistema}
$$

### Latenza e throughput
>[!multi-column]
>
>>[!important] Latenza
>>La **latenza** è il numero di cicli di clock da attendere prima di visualizzare il primo risultato valido, cioè dopo che gli operandi sono stati campionati.
>
>>[!important] Throughput
>>Il **throughput** è il **rate** a cui viene restituito un risultato valido: quanti risultati validi fornisce il circuito ad ogni ciclo di clock.

Solo il primo ciclo di clock ammette latenza: poi ad ogni nuovo fronte di salita del clock il circuito restituisce un valore valido.
Nel caso dell'esempio:
- **latenza**: $L=1 \to$ il risultato degli operandi campionati a un fronte compare su `SS` al fronte successivo, quindi si attende un ciclo di clock per il primo risultato valido;
- **throughput**: $tp = 1 \to$ a regime il circuito restituisce un nuovo risultato ad ogni ciclo di clock, perché ad ogni fronte vengono campionati nuovi operandi mentre si memorizza la somma dei precedenti.

## Prova d'esame
### Prova 21/11
Ingresso `A(3:0)` in complemento a 2, segnale di controllo `C`:

| C   | A(3:0) | Ris    |                               |
| --- | ------ | ------ | ----------------------------- |
| '0' | -      | A + 1  | $\equiv (A+0)+1$              |
| '1' | -      | -A + 1 | $\equiv (\overline{A} + 1)+1$ |

- Uno degli operandi è comune: serve un circuito sommatore con un ingresso costante pari a 1, `B = "0001"`.
- `A` invece deve cambiare in base al valore di `C`: per `C = '1'` serve `-A = not(A) + 1`.
- Il $C_{\text{in}}$ del sommatore si può usare per gestire l'ultimo $+1$ rimanente.

![[VHDL-prova2111-mux-add.svg|center|360]]

Lo stesso segnale `C` comanda sia la selezione del MUX sia il $C_{\text{in}}$ del sommatore:

| C   | A' (uscita MUX) | B      | $C_{\text{in}}$ | S = A' + B + $C_{\text{in}}$    |
| --- | --------------- | ------ | --------------- | ------------------------------- |
| '0' | `A`             | "0001" | '0'             | $A + 1$                         |
| '1' | `not(A)`        | "0001" | '1'             | $\overline{A} + 1 + 1 = -A + 1$ |

- con `C = '0'` il MUX lascia passare `A` così com'è e il riporto entrante è nullo: il sommatore aggiunge solo `B = 1`;
- con `C = '1'` il MUX passa `not(A)`: il $C_{\text{in}} = 1$ completa il complemento a 2 ($\overline{A} + 1 = -A$) e `B` aggiunge il $+1$ richiesto.

``` vhdl
library ieee;
use ieee.std_logic_1164.all;

entity circ is
	port(
		A: in std_logic_vector(3 downto 0);
		C: in std_logic;
		S: out std_logic_vector(4 downto 0)
		);
end circ;

architecture myCirc of circ is
	component RCA4
	port(
		A, B: in std_logic_vector(3 downto 0);
		cin: in std_logic;
		S: out std_logic_vector(4 downto 0)
		);
	end component;
	
	signal B: std_logic_vector(3 downto 0) := "0001";
	signal AA: std_logic_vector(3 downto 0);
	
begin 
	ADD: RCA4 port map (AA, B, C, S);
	AA <= A when (C = '0') else -- con il solo "else not A" coprirei tutti gli altri valori, non solo '1'
	-- QUINDI:
			not A when (C = '1') else (others => 'X'); -- in tutti gli altri casi A prende 'X'
end myCirc;
```





---


Cosa succede dopo sintesi e implementazione
sommatore/sottrattore
A e B a n bit con il generic
risultato a $n+1$ bit
andremo a inserire sia su ingressi che su uscite dei registri
circuito composto da circuiti sequenziali e combinatori

| C   | Ris |
| --- | --- |
| 0   | A+B |
| 1   | A-B |




`Global reset` azzera tutti i registri forzandoli a 0 per $100\  ns$
mettiamo insieme il segnale di clk con il Global reset mi mangio 10 cicli di clk
10 e 100 sono facilmente gestibili quindi basterebbe mettere un contatore
Per fare in maniera tale che indipendentemente dal valore di clk mi trovo in una condizione ben specifica aggiungo ai wait for 100 ns un'altra piccola attesa
sono finiti i 100 ns ora aspetta che ci sia un fronte di discesa del segnale di clk

``` vhdl
wait for 100 ns;
wait until falling_edge(clk);
```
mi vado a posizionare a poco prima del fronte di salita del clk per rispettare il tempo di setup

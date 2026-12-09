#materia
#elettronica_digitale
# Appunti
- [[Circuiti integrati digitali]]
- [[Porte logiche]]
- [[VHDL]]
- [[MOSFET]]
- [[Appunti Marietto]]

## Discretizzazione del segnale
![[Elettronica digitale-1790023683012.webp|center|378]]
Per rendere discreto un segnale analogico servono due operazioni:
1. **Campionamento**: si rileva una misurazione ad ogni intervallo $\Delta t$, senza osservare il comportamento infinitesimale del segnale. Si ottiene così un numero finito di valori.
2. **Quantizzazione**: i valori trovati, pur essendo in numero finito, hanno ancora una precisione infinita. Si stabilisce una soglia e si usa `A>s?1:0` (**binarizzazione**). Nei casi più complessi si aumentano le soglie, definendo più valori possibili per la misurazione.

## Rappresentazione dei numeri in binario
- [[Notazione binaria#$\mathbb{N}$|Notazione binaria]]
- [[Notazione binaria#Modulo e segno]]
- [[Notazione binaria#Complemento a 2|Complemento a 2]]

## Porte logiche
[[Porte logiche]]

# Esame
Esame scritto con 2 esercizi: uno di progettazione ad alto livello e uno a basso livello. Si passa con almeno 18. Ci sono inoltre al massimo 3 punti dati dai progetti svolti durante l'anno, da consegnare alla fine di ogni capitolo.

## Progetto 1
Progettare un **sommatore carry select** che lavora su numeri in binario naturale a 16 bit.
- Simulazioni: spezzare le combinazioni possibili in intervalli, 4 pacchetti da 256 combinazioni ciascuno.
- Alla fine dei test si prepara una relazione in formato PDF con l'elenco dei nominativi, da inviare via email a `s.perri@unical.it`.
- **Scadenza**: 27 ottobre.
- Target: `xc7z020clg400-3`

## Progetto 2
Dati `A` e `B` a 8 bit in complemento a 2 e i segnali di controllo $C_1 C_0$, il circuito calcola:

| $C_{1}$ | $C_{0}$ | Risultato                         |
| ------- | ------- | --------------------------------- |
| 0       | 0       | $A+B$                             |
| 0       | 1       | $A - B = A + \text{not } B + 1$   |
| 1       | 0       | $2A + B$                          |
| 1       | 1       | $2A - B = 2A + \text{not } B + 1$ |

**Moltiplicazione per 2**: è uno shift a sinistra, quindi non richiede componenti circuitali né risorse aggiuntive. Basta un segnale con un bit in più (da 8 a 9 bit) e, nell'architettura, uno statement di [[VHDL#Concatenazione|concatenazione]]:
```vhdl
signal dueA: std_logic_vector(8 downto 0);
...
dueA <= A & '0'; -- 2A
```
Non richiama nessuna porta logica, è solo un collegamento: lo `'0'` è già presente perché corrisponde alla massa.

>[!question] Osservazione
>- Allo stesso modo $4A$ si ottiene concatenando due zeri: `A & "00"` (10 bit). Claudia scrive `'00'`, ma un vettore di più bit va tra virgolette doppie.

**Ordine di lavoro**
- Si lavora prima solo sull'aspetto **combinatorio**, senza aggiungere registri.
- Poi si aggiungono i registri su ingressi e uscita, con un global reset, e si fa la sintesi.
- Solo alla fine si calcola la dissipazione di potenza.

**Flusso**: VHDL $\to$ simulazione logica $\to$ sintesi $\to$ constraint sul clock $\to$ implementazione (ripetizione della sintesi) $\to$ report di utilizzo delle risorse (LUT e FF), report di timing (WNS) e report di potenza (dissipazione dinamica e statica).

## Progetto 3
Il circuito riceve in ingresso 6 input a 16 bit in complemento a 2 da sommare. Deve essere in **pipeline**: il numero di registri deve garantire che ogni livello combinatorio lavori con la massima efficienza, senza tempi di attesa.

Bisogna scegliere:
- il numero di livelli
- dove posizionarli

Richieste:
- simulazione logica, post sintesi e post implementazione
- caratterizzazione del circuito in termini di risorse occupate e dissipazione di potenza
- un constraint di clock, basato su ragionamenti sulla struttura del circuito

**Scadenza**: 7 gennaio 2027

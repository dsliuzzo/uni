#appunti 
#basi_di_dati
# Organizzazione fisica
L'**organizzazione fisica** delle tuple serve a eseguire al meglio le operazioni tipiche del DBMS sui dati. Un DBMS deve essere veloce soprattutto a **inserire** nuove tuple e a **ricercarle**.

>[!question] Osservazione
>Anche l'inserimento fa una ricerca: prima di inserire un dato bisogna verificare che sia consistente con i vincoli (di fatto si esegue una `SELECT`).

## Memoria secondaria e pagine
In un DBMS i dati **non** stanno in memoria centrale: ci stanno solo temporaneamente. Quando eseguiamo una query, solo una porzione dei dati viene trasferita in memoria centrale.

Servono quindi strutture dati pensate per la **memoria secondaria**: le classiche [[Strutture dati|strutture dati]] non vanno bene. Le strutture a puntatori non sono implementabili in memoria secondaria, perché lì non si accede al singolo dato ma a intere **pagine**, esattamente come nella [[2. Gestione della memoria centrale#Paginazione|paginazione]] di sistemi operativi.

Man mano che riempiamo una tabella, il DBMS inserisce le tuple nelle pagine secondo un certo criterio.
![[Esercizi Furfaro-pagine-fornitore.svg|center|600]]

Quando cerchiamo una tupla e sappiamo in quale pagina si trova, il sistema operativo va in memoria secondaria e carica in memoria centrale **tutta la pagina**, che contiene, tra le altre, la tupla che ci interessa.
Se la pagina è già in memoria non la ricarica: conviene mantenerla finché c'è spazio, per velocità.

La memoria centrale è di vari ordini di grandezza più veloce della memoria secondaria. Si compensa la lentezza leggendo dal disco **una pagina alla volta** (tipicamente 4 KB).
%% a lezione: RAM nell'ordine dei GHz, memoria secondaria nell'ordine dei MHz %%

Qualunque sistema si usi per memorizzare le tuple in memoria secondaria, bisogna rappresentarle **riducendo i buchi**, ottimizzando lo spazio (vedi [[2. Gestione della memoria centrale#Allocazione con partizione multipla|frammentazione]]).

>[!important] Modello di costo
>Il costo di un'operazione in un DBMS si misura nel **numero di accessi alle pagine**.
>Le operazioni sulle tuple una volta che sono in RAM (**costi intrapagina**) sono di ordini di grandezza inferiori, quindi trascurabili.

Conviene quindi che una pagina contenga il **maggior numero possibile di tuple**, per ridurre i costi effettivi: una tabella di 1000 tuple non richiede per forza 1000 passi per essere scandita, perché tutte le tuple potrebbero stare in una sola pagina.

Le tecniche di organizzazione delle pagine puntano quindi a:
- **compattamento** delle tuple nella pagina (ridurre la frammentazione interna): per questo bisogna evitare molti attributi che ammettono `NULL`, che aumentano lo spazio inutile all'interno di una pagina
- **ordinamento** rispetto alle operazioni eseguite sul DBMS

## Ricerca
La ricerca delle tuple serve sia per le ricerche vere e proprie sia per l'inserimento. Tipicamente è basata sul [[Modello relazionale#Vincolo di chiave primaria|vincolo di chiave primaria]], che diventa quindi un aspetto fondamentale dell'allocazione.

Non basta però: ordinando le tuple per chiave primaria non otteniamo nessun vantaggio sulle ricerche basate su altri attributi. Servono criteri che supportino ricerche di **ogni tipo**: il DBMS valuta le query eseguite più spesso e organizza le tuple rispetto a quei criteri. La bontà di una soluzione si valuta sempre sul **numero di accessi alle pagine**.

In memoria centrale una delle strutture più usate è la [[Strutture dati#Tabelle Hash|tabella hash]]: la ricerca è costante, ma per calcolare la funzione di hash servono gli attributi su cui è calcolata.

>[!question] Hash in memoria secondaria
>- Non abbiamo più celle di un array, ma **pagine**: la funzione di hash restituisce l'**indice di una pagina**, e il numero di pagine è tipicamente molto minore del numero di tuple.
>- In memoria centrale bisognava evitare le **collisioni**. Qui invece una collisione vuol dire solo avere più tuple nella stessa pagina, ed è il comportamento voluto: la tupla esatta si cerca dopo aver portato la pagina in RAM.
>- Resta il problema che una pagina ha **capacità limitata**.

![[Esercizi Furfaro-funzione-hash.svg|center|600]]

# Hashing
## Hashing statico
Il **numero di pagine** (bucket) rimane **costante**.
$$
t \to k \to H(k) = k \ \text{mod} \ M
$$
dove $k$ è una chiave numerica ricavata dalla tupla (es. somma dei codici ASCII dei caratteri) e $M$ è il numero di bucket disponibili.
- Se $k$ è generato in modo tale che due tuple diverse abbiano valori di $k$ diversi, non correlati, le tuple si distribuiscono idealmente in modo casuale: uniforme
- Il modulo restringe lo spazio dei numeri $k$: restituisce un numero tra $0$ ed $M-1$, in questo modo riusciamo a mappare le tuple sulle $M$ pagine disponibili.

>[!check] Esempio
>Con $M = 4$:
>$t' \to k = 8 \to 8\text{ mod } 4 = 0$
>$t'' \to k = 13 \to 13\text{ mod } 4 = 1$
>$t''' \to k = 4 \to 4\text{ mod }4 = 0$
>
>| 0         | 1     | 2   | 3   |
>| --------- | ----- | --- | --- |
>| $t',t'''$ | $t''$ |     |     |

![[Esercizi Furfaro-hashing-statico.svg|center|600]]

Contano solo i costi di accesso alle pagine:
- **ricerca**: 1 accesso
- **inserimento**: ricerca + scrittura, quindi 2 accessi

Quando si crea un database si può scegliere di organizzare le tuple con una tabella hash calcolata su un attributo specifico, che sappiamo avrà un ruolo chiave nelle ricerche.

Le pagine assegnate alla creazione del database, indirizzate dalla funzione di hash, formano l'**area primaria** di dimensione $M$.

Quando una pagina si riempie si ha un **trabocco**. Non possiamo aumentare $M$: le tuple il cui hash è già stato calcolato andrebbero tutte ridistribuite.

>[!important] Gestione dei trabocchi
>- **liste separate**: le pagine di trabocco stanno fuori dall'area primaria ([[#Liste di trabocco|liste di trabocco]])
>- **liste dentro l'area primaria**: [[#Liste coalescenti|liste coalescenti]] e [[#Record linkati|record linkati]]

### Liste di trabocco
Come in memoria centrale, creiamo una pagina in più collegata alla pagina piena: la **lista di trabocco**.
![[Esercizi Furfaro-lista-trabocco.svg|center|600]]

>[!warning] Problemi
>In memoria secondaria funziona peggio che in memoria centrale:
>- può essere creata una pagina di trabocco per una sola tupla, mentre ci sono pagine dell'area primaria ancora vuote: il **fattore di riempimento** delle pagine di trabocco è molto basso
>- peggiora ulteriormente la ricerca sugli attributi su cui non è calcolato l'hash
>
>Bisogna invece avere fattori di riempimento delle pagine **elevati**.

### Liste coalescenti
Quando una pagina si riempie, al suo interno inseriamo un puntatore a un'altra pagina dell'area primaria, **la più vuota**. Così si compensano sia il riempimento eccessivo della prima pagina sia quello insufficiente della seconda.

Se trabocca anche la seconda, a sua volta punterà a una terza pagina, che conterrà i trabocchi sia della prima sia della seconda. Si ripresenta lo stesso problema: lunghe liste di trabocco con elementi di pagine originarie diverse (**frammentazione**).
![[Esercizi Furfaro-liste-coalescenti.svg|center|600]]

### Record linkati
Si ragiona a livello di **record**: invece di collegare ogni pagina a un'altra pagina, per ogni tupla si memorizza il **numero della pagina** in cui si trova la tupla successiva della lista.

>[!question] Differenza con le liste coalescenti
>Nelle liste coalescenti il collegamento è **per pagina**, nei record linkati è **per tupla**.

![[Esercizi Furfaro-record-linkati.svg|center|600]]
Si può combinare questo metodo con le pagine di trabocco: i trabocchi vengono collegati per record, ma messi in un'**area di trabocco** separata dalle $M$ pagine dell'area primaria.
- A parità di tuple si usano più pagine, quindi in teoria si usa peggio la memoria (si creano buchi che non si possono riempire).
- Però con i record linkati nell'area primaria i trabocchi finiscono in pagine che devono contenere altri elementi e ne favoriscono a loro volta il trabocco. Qui il trabocco di una pagina di trabocco non fa traboccare le pagine dell'area primaria.

>[!warning] Costi reali
>Le pagine dell'area primaria vengono allocate sul disco in modo da ottimizzarne la lettura (meno spostamenti della testina). Per le pagine di trabocco, create in modo estemporaneo, non c'è questa garanzia: anche per questo i costi reali possono essere maggiori.

### Hashing lineare a indirizzamento aperto
Come l'[[Strutture dati#Indirizzamento aperto|indirizzamento aperto]] in memoria centrale, si usa una serie di funzioni hash $H_i(k)$:
$$
H_i(k) = (H(k)+i) \ \text{mod} \ M
$$
all'$i$-esimo trabocco si incrementa $H(k)$ di $i$: se trabocca anche la pagina successiva, si incrementa ancora.

>[!warning] Agglomerazione primaria
>Le tuple che traboccano finiscono nelle pagine vicine, che si riempiono più in fretta ([[Strutture dati#^2e21f9|agglomerazione]]). Le pagine piene formano blocchi contigui e la probabilità che una nuova tupla finisca nella pagina subito dopo il blocco cresce (nell'esempio dal 25% al 50%): i trabocchi si concentrano e le catene da scorrere si allungano.
>È lo stesso problema dei [[#Record linkati|record linkati]] nell'area primaria.

![[Esercizi Furfaro-agglomerazione-primaria.svg|center|600]]

%% Libro consigliato: A. Albano - costruire sistemi per basi di dati %%


### Trabocco e frammentazione
Il **trabocco** è un problema perché fa cadere l'accesso ai dati in tempo **costante**.

>[!important] Perché avviene il trabocco
>1. i dati di partenza su cui viene calcolato l'hash sono **particolari** (correlati), quindi non si distribuiscono in modo uniforme
>2. non vale $M \geq \dfrac{N}{D_p}$, dove $N$ è il numero di tuple e $D_p$ la capienza di una pagina

Non si può però aumentare il numero di pagine arbitrariamente: si causa solo **frammentazione**. Tipicamente si sovradimensiona $M$ del $5\%$:
$$
M^* = \left\lceil \frac{N}{D_p} \right\rceil  \hspace{4ex} M = 1,05 \cdot M^*
$$

>[!warning] Perché la frammentazione è un problema
>Ci sono query che intrinsecamente devono scandire **tutte** le tuple, per esempio le ricerche basate su attributi diversi da quello su cui il DB è ottimizzato. In questi casi bisogna accedere a tutte le pagine: se la maggior parte sono (quasi) vuote, la ricerca viene rallentata.

>[!important] Quindi
>Bisogna evitare **sia il trabocco sia la frammentazione**.

## Hashing dinamico
Se $N$ è molto diverso da quanto previsto, le pagine allocate non vanno più bene e si hanno un sacco di trabocchi.
Una volta, in risposta a fenomeni di **contrazione** o **espansione** del numero di tuple, si riallocava tutto. Sono stati inventati metodi in cui la riallocazione avviene in modo **automatico**: man mano che il numero di tuple cambia, lo spazio di allocazione viene ridiscusso. È l'**hashing dinamico**.

### Hashing virtuale
All'inizio si alloca un certo numero di pagine, ma il numero di pagine cambia nel tempo. Non si parla più di area primaria: essendo dinamiche, le pagine non vengono più preallocate.

In corrispondenza delle pagine si crea un **vettore di bit** $B$ che dice se la pagina corrispondente è stata usata oppure no (inizialmente $B$ è tutto a $0$). Si distribuiscono le tuple secondo
$$
t \to k \to H(k) = k \ \text{mod} \ M
$$
e man mano che le tuple vengono inserite i bit corrispondenti alle pagine riempite diventano $1$.

Quando c'è un **trabocco** si **raddoppia** $M$ (e di conseguenza il vettore di bit) e si redistribuiscono **solo le tuple della pagina traboccata**, con la funzione di hash
$$
H_{1}(k) = k \ \text{mod} \ 2 M
$$
All'$i$-esimo trabocco si usa la funzione
$$
H_i (k) = k \ \text{mod} \ 2^i M
$$

Per una proprietà dell'algebra modulare, le tuple della pagina traboccata $x$ finiscono **nella pagina stessa** oppure nella pagina $x + M$:
$$
\displaylines{
x = k \ \text{mod} \ M \\
k \ \text{mod} \ 2 M = \begin{cases}
x \\
x + M
\end{cases}
}
$$

**Ricerca**: si parte dall'ultima funzione di hash usata. Prima di accedere alla pagina si controlla nel vettore di bit se è stata usata:
- se il bit è $1$ si accede alla pagina: se la tupla è lì la si restituisce, altrimenti si conclude che la tupla **non è presente** nel DB
- se il bit è $0$ la pagina non è mai stata target di una redistribuzione: la tupla, se c'è, è stata inserita con una funzione di hash precedente. Non ci si ferma e si usa la funzione precedente.

**Inserimento**: il primo passo è la ricerca. Si parte dall'ultima funzione e, se il bit è $0$, si torna alla precedente, e così via, fermandosi quando si trova una pagina con bit $1$ oppure quando sono finite le funzioni hash. Trovato il bit a $1$, si prova a inserire la tupla nella pagina corrispondente: se trabocca, si redistribuiscono le tuple della pagina traboccata. Se lo spazio è già stato raddoppiato non si raddoppia di nuovo, ma si usa semplicemente la funzione successiva per redistribuire.

>[!check] Esempio
>![[Organizzazione fisica-hashing-virtuale-1.svg|center|350]]
>Con $H_0(k) = k \text{ mod } 3$ e 2 tuple per pagina. $B[i] = 1$ se la pagina $i$ è stata usata.
>![[Organizzazione fisica-hashing-virtuale-2.svg|center|600]]
>Arriva $t_{11}$: $11 \text{ mod } 3 = 2$, ma la pagina 2 ($t_5$, $t_8$) è piena: **trabocco**.
>$M$ raddoppia (si aggiungono le pagine $3$–$5$) e si redistribuisce solo la pagina 2 con $H_1(k) = k \text{ mod } 6$:
>$t_8$ resta in 2 ($8 \text{ mod } 6 = 2$), $t_5$ e $t_{11}$ vanno in $5 = 2 + M$, e $B[5]$ diventa $1$.
>![[Organizzazione fisica-hashing-virtuale-3.svg|center|800]]
>Prima: sono arrivate $t_{14}$ (pagina 2) e $t_{17}$ (pagina 5). La pagina 5 è traboccata, $M$ è raddoppiato a 12 e $t_{11}$ è finita in $11 \text{ mod } 12 = 11$.
>
>**Inserimento di $t_{20}$**:
>- $H_2(20) = 20 \text{ mod } 12 = 8$, ma $B[8] = 0$: si usa la funzione precedente
>- $H_1(20) = 20 \text{ mod } 6 = 2$: la pagina 2 ($t_{14}$, $t_8$) è piena, quindi trabocca
>- le pagine $0$–$11$ esistono già: non si raddoppia, si redistribuisce la pagina 2 con $H_2(k) = k \text{ mod } 12$
>- $t_{14}$ resta in 2, $t_8$ e $t_{20}$ vanno in 8, e $B[8]$ diventa $1$

>[!question] Costo
>Nel caso peggiore si accede **una sola volta** al disco: per verificare se una funzione di hash punta a una pagina già allocata basta il vettore di bit, che non sta in memoria secondaria. Quindi, anche se nel caso peggiore si provano tutte le funzioni di hash, si accede una sola volta alla memoria secondaria. Non ci sono casi peggiori con liste di concatenazione.

>[!warning] Non si può usare in pratica
>Ad ogni trabocco le pagine **raddoppiano**: crescono in modo esponenziale, e di quelle nuove se ne usa al più una. Si ha quindi una grande **frammentazione**.
>Non ci dobbiamo preoccupare dello spazio, ma manco a fare così.
>
>Efficienza temporale $\implies$ inefficienza spaziale

### Hashing lineare (dinamico)
Man mano che ci sono trabocchi, lo spazio delle pagine cresce **linearmente**. Si sceglie un valore $M$ e inizialmente si usa la funzione di hash
$$
H'(k) = k \ \text{mod} \ M
$$
senza vettore di bit.

Ad ogni trabocco si redistribuisce una pagina, prendendole **da sinistra verso destra**. Si tiene un puntatore (indice di pagina) $p$, inizializzato a $0$: è l'indice della pagina più a sinistra non ancora redistribuita, cioè la prossima che verrà redistribuita.

Ad ogni trabocco:
- si aggiunge una nuova pagina in fondo, la $p+M$
- si redistribuiscono le tuple della pagina $p$ con la nuova funzione di hash
$$
H''(k) = k \ \text{mod} \ 2 M
$$
  e, per la proprietà del modulo vista sopra, finiscono o nella pagina stessa ($p$) o nella nuova pagina ($p+M$)
- la tupla che ha causato il trabocco, se la pagina traboccata non è la $p$, va momentaneamente in una **lista di trabocco**
- $p$ avanza di uno

Quando il numero di pagine reali arriva a $2M$, si riparte da $p=0$ e $M$ diventa $2M$.

>[!question] Osservazione
>Senza la proprietà del modulo non avremmo la sicurezza che la redistribuzione avvenga esclusivamente sulla pagina da redistribuire o sulla pagina aggiunta.

>[!check] Esempio
>$M=3$, in ogni pagina entrano 2 tuple. Arrivano 5 - 10 - 6 - 9 - 13 - 16.
>![[Organizzazione fisica-hashing-lineare-1.svg|center|500]]
>Con $H'(k) = k \text{ mod } 3$ e 2 tuple per pagina: $t_{16}$ ha $16 \text{ mod } 3 = 1$, ma la pagina 1 è piena.
>Inserendo 16 trabocca la pagina 1: si aggiunge un'altra pagina (ora le pagine sono 4, la nuova è la $p + M = 3$). Questa pagina ospita le tuple ottenute redistribuendo con $H''$ la pagina $p = 0$, non quella traboccata.
>Momentaneamente nella pagina 1, che era traboccata, si usa una lista di trabocco (dove si mette 16). Contestualmente $p$ diventa $1$ (pagina più a sinistra non ancora redistribuita).
>![[Organizzazione fisica-hashing-lineare-2.svg|center|600]]
>Si aggiunge la pagina $3 = p + M$ e si redistribuisce la pagina $p = 0$ (**non** quella traboccata) con $H''(k) = k \text{ mod } 6$: $t_6$ resta in 0 ($6 \text{ mod } 6 = 0$), $t_9$ va in 3 ($9 \text{ mod } 6 = 3$).
>$t_{16}$ resta nella lista di trabocco della pagina 1 finché $p$ non la raggiunge; $p$ avanza a $1$.
>
>es. inserisco 7

>[!check] Esempio
>Nel frattempo è stata inserita $t_8$ ($8 \text{ mod } 3 = 2$), nella pagina 2 con $t_5$.
>Con $p=1$ si inserisce $t_7$: $H'(7) = 7 \text{ mod } 3 = 1$, ma la pagina 1 è piena ($t_{10}$, $t_{13}$ più il trabocco $t_{16}$): nuovo trabocco, si aggiunge la pagina 4 e si redistribuisce la pagina $p = 1$ con $H''(k) = k \text{ mod } 6$:
>- $t_{10} \to 4$ e $t_{16} \to 4$: passano nella nuova pagina 4, e la lista di trabocco scompare
>- $t_{13} \to 1$ e $t_7 \to 1$: restano nella pagina 1
>
>$p$ avanza a $2$.
>![[Organizzazione fisica-hashing-lineare-3.svg|center|650]]
>Prima era arrivata $t_8$ ($8 \text{ mod } 3 = 2$). La pagina 1 non è ancora stata redistribuita ($1 \geq p$), quindi $t_7$ ha $H'(7) = 1$: la pagina è piena e trabocca.
>Si aggiunge la pagina $4 = p + M$ e si redistribuisce la pagina $p = 1$: $t_{10}$ e $t_{16}$ hanno $\text{mod } 6 = 4$, vanno in 4 e la lista di trabocco sparisce; $t_{13}$ e $t_7$ hanno $\text{mod } 6 = 1$ e restano in 1.

**Ricerca**: come nel virtuale, si parte dalla funzione di hash più recente; se la pagina restituita non esiste, si usa la funzione precedente, finché non si trova una pagina valida.

>[!question] Costo
>Nel caso peggiore c'è il problema delle liste di trabocco, che aumentano il numero di accessi. Prima o poi però verranno redistribuite: se ci sono, sono poche e corte.
>Supponendo che non ci siano liste di trabocco si accede a **una sola pagina**: se $H''(k)$ restituisce una pagina non allocata ($H''(k) \geq M + p$) si cerca la tupla con $H'(k)$, ma l'accesso effettivo in memoria resta uno.

### Hashing estendibile
Non si usa il modulo. Alle tuple, man mano che arrivano, viene assegnata una chiave $k$ (si scelgono chiavi numeriche con una lunghezza in bit elevata).

L'area dell'hashing è divisa in due porzioni:
- **area indice**: un vettore di indirizzi che dicono in quale pagina andare a cercare (si tiene in memoria centrale).
  È associata a un valore $p$, il numero di volte che è stata **raddoppiata**. La cella $i$ dice dove cercare/inserire le tuple che hanno come **ultimi $p$ bit** di $k$ il valore $i$.
- **area dati**: ogni pagina è associata a un valore $p'$, il numero di trabocchi che hanno portato alla sua creazione.

Entrambi vengono inizializzati a $0$.

Quando una pagina trabocca se ne fa lo **split**. Bastano $p$ bit per puntare tutte le pagine? Si capisce confrontando $p$ e $p'$ della pagina traboccata:
- se $p' = p$ bisogna incrementare $p$, cioè **raddoppiare l'area indice**
- se $p' < p$ non serve incrementare $p$: basta fare lo split, perché i $p$ bit bastano già a puntare tutte le pagine

>[!check] Esempio
>Arrivano $t_{0}$ e $t_{3}$, che vanno nella pagina con $p'=0$.
>![[Organizzazione fisica-hashing-estendibile-1.svg|center|550]]
>Le chiavi sono scritte in binario: $t_0 = 000$, $t_1 = 001$, $t_3 = 011$, $t_4 = 100$, $t_5 = 101$, $t_6 = 110$. Ogni pagina contiene al massimo 2 tuple.
>Con $p = 0$ non si guarda nessun bit: l'unica cella punta all'unica pagina.
>Arriva $t_{1}$, che fa traboccare la pagina: viene aggiunta una nuova pagina. Con due pagine bisogna incrementare $p$, in modo che l'ultimo bit di $k$ permetta di puntare a due pagine dati diverse, entrambe con $p' = 1$:
>- la prima contiene le tuple con ultimo bit di $k$ pari a $0$
>- la seconda contiene le tuple con ultimo bit di $k$ pari a $1$
>
>Si redistribuiscono quindi le tuple in base a questa nuova codifica.
>Si inserisce $t_{4}$ (`100`): finisce nella prima pagina dati.
>![[Organizzazione fisica-hashing-estendibile-2.svg|center|550]]
>Con $p' = p = 0$ la pagina trabocca: l'indice raddoppia ($p = 1$) e le tuple si dividono sull'ultimo bit (sottolineato). $t_4 = 10\underline{0}$ ha ultimo bit $0$, quindi va nella prima pagina.
>Si inserisce $t_{6}$ (`110`): dovrebbe andare nella prima pagina dati, ma trabocca. Si fa lo split della pagina traboccata; poiché $p = p'$, si raddoppia anche l'area indice ($p = 2$). Dati gli ultimi $p=2$ bit di $k$:
>
>| ultimi 2 bit | pagina dati | $p'$ |
>| ------------ | ----------- | ---- |
>| `00`         | 0           | 2    |
>| `10`         | 1           | 2    |
>| `01`         | 2           | 1    |
>| `11`         | 2           | 1    |
>
>![[Organizzazione fisica-hashing-estendibile-3.svg|center|550]]
>$t_6 = 11\underline{0}$ va nella cella $0$, ma la pagina è piena e $p' = p = 1$: l'indice raddoppia ($p = 2$) e si guardano gli ultimi 2 bit.
>La pagina di $t_1$, $t_3$ non è toccata ($p' = 1$): le celle `01` e `11` puntano entrambe a lei.

>[!check] Esempio: caso $p' < p$
>Si inserisce $t_5$ (`101`, ultimi bit `01`): la pagina 2 ($t_1$, $t_3$) è piena e trabocca. Ora $p' = 1 < p = 2$: alla pagina puntano già due celle, quindi **l'indice non raddoppia**, si fa solo lo split (le due pagine hanno $p' = 2$):
>- `01` → $t_1$, $t_5$
>- `11` → $t_3$
>
>![[Organizzazione fisica-hashing-estendibile-4.svg|center|550]]
>$t_5 = 1\underline{01}$ va nella cella `01`, ma la pagina ($t_1$, $t_3$) è piena. Qui $p' = 1 < p = 2$: due celle puntano già alla pagina, quindi l'indice **non** raddoppia, si fa solo lo split. Le due pagine hanno ora $p' = 2$.
>È il caso che si verifica quasi sempre.

Raddoppiando l'area indice non si raddoppiano pagine complete, ma solo un **vettore di indirizzi**. Si può immaginare come un albero in cui ogni foglia punta a una pagina, non necessariamente completo.
![[Organizzazione fisica-hashing-estendibile-albero.svg|center|430]]
Ogni livello legge un bit in più della chiave, partendo dall'ultimo. Solo le foglie puntano a una pagina e la profondità della foglia è il $p'$ della pagina.

>[!question] Come nella codifica di Huffman (Algoritmi e strutture dati)
>Anche qui l'albero è un **codice prefisso**, come in [[Algoritmi#Algoritmo di Huffman|Huffman]]: le foglie sono le pagine e nessuna foglia è antenata di un'altra. La differenza è che Huffman minimizza la lunghezza media del codice, mentre l'estendibile divide una foglia solo quando la sua pagina trabocca.

>[!question] Collegamento con l'hashing consistente (approfondimento di Algoritmi e strutture dati)
>L'hashing **a spirale** è molto vicino all'[[#Hashing lineare (dinamico)|hashing lineare]]: lo spazio cresce un bucket alla volta e si divide sempre il primo bucket a sinistra. La differenza è che le chiavi sono distribuite in modo da riempire di più i primi bucket, che sono proprio quelli che si dividono.
>
>L'hashing **consistente** (sistemi distribuiti) ricorda invece l'[[#Hashing estendibile|hashing estendibile]]: lo spazio delle chiavi è un cerchio diviso in spicchi, ognuno assegnato a un host. Aggiungendo un host non si ridistribuisce tutto: si divide uno spicchio e si sposta solo una parte delle sue chiavi, come lo split di una pagina.
>
>| | Estendibile | Consistente |
>| --- | --- | --- |
>| cosa causa la divisione | il **trabocco** di una pagina | l'**aggiunta** di un host |
>| mappa chiavi → contenitori | area indice (ultimi $p$ bit) | intervalli di chiavi sul cerchio |
>| obiettivo | un solo accesso al disco | spostare poche chiavi tra macchine |

# B-tree
## Perché serve un indice
### Limiti dell'hashing
Le tecniche di hashing viste finora ereditano il fatto che, per accedere a una tupla specifica, bisogna accedere a una pagina. Un'organizzazione con hashing **decide dove mettere la tupla**, e questo crea due problemi:
- **non si può usare per ricerche multi criterio**
- tuple **semanticamente vicine** non lo sono fisicamente

Non si può usare un hashing basato su più campi.
*es.* se si fa hashing sul cognome non si può ottimizzare la ricerca in base all'età. Fare hashing su entrambi i parametri non migliorerebbe la cosa: bisognerebbe fare ricerche su entrambi i campi, non su uno solo.
Se una tabella ha più criteri di ricerca non si può creare un hashing per ogni criterio, e non si può nemmeno riprodurre la tabella per ogni criterio (più per un fattore di tempo che di spazio).

### Indici separati dai dati
Serve una tecnica in cui l'indicizzazione **non dà un controllo** su dove la tupla debba andare a finire: dato un insieme di pagine le cui tuple sono inserite secondo un principio qualunque, al di sopra delle pagine si applica una **struttura dati indice** che, dato in ingresso un criterio, restituisce il numero di pagina.
![[Organizzazione fisica-B-tree-indice-pagine.svg|center|500]]

### Indice ad albero
Si potrebbe usare un ABR (*es.* ricerca per cognome): un **indice semantico** che contiene solo le chiavi di ricerca e, per ognuna, la pagina della tupla. Le tuple sono inserite nelle pagine in modo non correlato alla loro posizione nell'albero.
![[Organizzazione fisica-B-tree-abr-indice.svg|center|500]]

*Ricerca di `PIETRO`*: P > M, si va a destra; P < Q, si va a sinistra; si trova P e si segue il puntatore alla pagina.

Se ci sono altri criteri di ricerca si può creare un ulteriore albero: punta alle stesse tuple, ma con un criterio di ricerca diverso.
![[Organizzazione fisica-B-tree-due-indici.svg|center|700]]

>[!warning] Il problema è la dimensione dell'albero
>Ogni nodo contiene chiave di ricerca e indirizzo: al crescere delle tuple l'albero diventa enorme, non può stare in memoria centrale e va mantenuto in memoria secondaria. Il problema è anche **mantenerlo**:
>- in un albero non bilanciato una ricerca costa, nel caso peggiore, un numero di accessi alle pagine pari al numero di elementi
>- bilanciandolo si paga l'accesso a un sacco di pagine
>
>Serve un AVL efficiente in memoria secondaria.

## Struttura del B-tree
La soluzione è il **B-tree**: un albero di ricerca **$m$-ario bilanciato** (mantenere il bilanciamento non è un'operazione costosa) e **compatto**, in modo da supportare le ricerche.

- Ogni nodo è una **pagina**, e in ogni pagina si mettono molte chiavi.
- Per ogni chiave c'è scritto dove si trova la tupla corrispondente (puntatore all'area dati).
- A sinistra e a destra di ogni chiave ci sono dei puntatori ad altri nodi del B-tree.

![[Organizzazione fisica-B-tree-nodo-pagina.svg|center|600]]

Ogni nodo ha un certo numero di chiavi e di figli: il numero massimo di figli si chiama **grado del B-tree** $m$.
- In ogni nodo le chiavi sono in **ordine crescente**.
- Il puntatore a sinistra di una chiave punta a un sottoalbero che contiene solo chiavi più piccole. *es.* il puntatore tra le chiavi 100 e 200 punta a un sottoalbero che contiene solo chiavi tra 100 e 200.

Questo B-tree di esempio ha $m = 5$:
![[Organizzazione fisica-B-tree-esempio.svg|center|750]]

>[!check] Esempio
>*Ricerca di 104*: si legge la radice, $100 < 104 < 200$, si segue il puntatore centrale, si legge il nodo figlio e si trova 104; poi si segue il puntatore ai dati e si legge la pagina con $t_{104}$. In tutto **3 accessi a pagina**: 2 nell'indice e 1 nel file dati.

**Ricerca**: si parte dalla radice, la si carica in memoria e si verifica se la chiave è presente; altrimenti, come in un ABR, si segue il puntatore compreso tra le due chiavi che delimitano quella cercata, e si ripete sul nodo figlio.

Conviene che l'indice sia popolato nel modo più **compatto** possibile, per fare meno accessi alla memoria secondaria.

>[!important] Proprietà del B-tree di grado $m$
>- ogni nodo intermedio (tutti tranne radice e foglie) ha almeno $\left\lceil  \frac{m}{2}  \right\rceil$ figli
>- ogni foglia ha almeno $\left\lceil  \frac{m}{2}  \right\rceil-1$ chiavi
>- per ogni nodo, $x$ figli $\implies x-1$ chiavi
>- i nodi sono internamente ordinati
>- l'albero è **bilanciato**: **tutte le foglie sono allo stesso livello**. Questa proprietà garantisce la ricerca con costo $\log_m N$, con $N$ numero di tuple

Gli algoritmi di inserimento usati per costruire la struttura garantiscono queste proprietà.

$m$ dipende dalla grandezza dei puntatori e dalla grandezza delle pagine: con pagine da $4 \ \text{KB}$ e puntatori da $32 \ \text{bit}$ ci possono essere anche 200 chiavi in una sola pagina $\implies \log_{200} N$.
Mantenendo la radice in memoria, fino a $8 \cdot 10^6$ tuple bisogna fare solo un accesso in memoria per l'indicizzazione.

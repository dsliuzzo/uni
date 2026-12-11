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
>[!important] B-tree
>Una struttura di indicizzazione secondaria utile a indicizzare le chiavi di un database.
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
La soluzione è il **B-tree**: un albero di ricerca **$m$-ario bilanciato** (mantenere il bilanciamento non è un'operazione costosa) e **compatto**, in modo da ottimizzare le ricerche, basata su un determinato attributo.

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
>- **riempimento minimo**: ogni nodo intermedio (tutti tranne radice e foglie) ha almeno $\left\lceil  \frac{m}{2}  \right\rceil$ figli
>- ogni foglia ha almeno $\left\lceil  \frac{m}{2}  \right\rceil-1$ chiavi
>- per ogni nodo, $x$ figli $\implies x-1$ chiavi
>- i nodi sono internamente ordinati
>- l'albero è **fortemente bilanciato**: **tutte le foglie sono allo stessa altezza**. Questa proprietà garantisce la ricerca con costo $\log_m N$, con $N$ numero di tuple


### Altezza dell'albero
**Altezza nel caso peggiore**
Il caso peggiore è quello in cui sfrutto lo spazio nel modo peggiore possibile: **tutti i nodi sono pieni al minimo**.

>[!check] Esempio
>Con $m = 5$ la radice ha $1$ chiave ($2$ figli), i nodi intermedi hanno $\left\lceil \frac{m}{2} \right\rceil = 3$ figli ($2$ chiavi) e le foglie hanno $2$ chiavi: in tutto $1+2 \cdot 2 + 6 \cdot 2 = 17$ chiavi, di cui $12$ nelle foglie.
>![[Organizzazione fisica-B-tree-altezza-minimo.svg|center|600]]

ma $h$ quanto vale e come varia?
Si calcolano i due casi estremi. Supponendo che:
- $\mathcal{P}$: numero di pagine del B-tree;
- $\mathbb{N}$: numero di tuple;
- $h$: altezza;
- $m$: grado (numero degli archi);

**Riempimento massimo**
Quando il riempimento è massimo la radice contiene $m-1$ chiavi:
$$
\mathcal{P} = 1 + m + m^2 + \dots + m^{h-1} = \sum_{k=0}^{h-1}m^k = \frac{m^h-1}{m-1}
$$
con tutti i nodi pieni ogni pagina contiene $m-1$ chiavi, quindi:
$$
\mathbb{N} = (m-1)\mathcal{P} = (m-1) \cdot \frac{m^h - 1}{m-1} = m^h -1
$$
di conseguenza l'altezza
$$
\displaylines{
m^h = \mathbb{N} + 1 \\
\log_m(m^h) = \log_m (\mathbb{N} + 1) \\
h = \log_m(\mathbb{N} + 1)
}
$$
abbiamo quindi trovato un **lower bound** per l'altezza dell'albero
$$
h \geq \log_m (\mathbb{N} + 1) \quad \text{LOWER BOUND}
$$

**Riempimento minimo**
Quando il riempimento è minimo la radice contiene 1 chiave ($\left\lceil  \frac{m}{2}  \right\rceil$ può non valere per la radice):
$$
\displaylines{
\begin{array}{rl}
\mathcal{P} & = 1 + 2 + 2 \cdot \left\lceil  \frac{m}{2}  \right\rceil + 2 \cdot \left\lceil  \frac{m}{2}  \right\rceil^2 + \dots + 2 \cdot \left\lceil  \frac{m}{2}  \right\rceil^{h-2} \\
& = 1 + 2 \left[ 1 + \left\lceil  \frac{m}{2}  \right\rceil + \left\lceil  \frac{m}{2}  \right\rceil^2 + \dots + \left\lceil  \frac{m}{2}  \right\rceil^{h-2}   \right]  \\
& =1+ 2 \frac{\left\lceil  \frac{m}{2}  \right\rceil^{h-1}-1}{\left\lceil  \frac{m}{2}  \right\rceil - 1 }  
\end{array}
}
$$
il numero di nodi sarà pari al numero di pagine (escluso il nodo radice) moltiplicato per il numero minimo di nodi per ogni pagina
$$
\mathbb{N} = 1 + (\mathcal{P} - 1) \left( \left\lceil  \frac{m}{2}  \right\rceil  -1\right) = 1 + 2 \left\lceil  \frac{m}{2}  \right\rceil^{h-1} - 2 = 2 \left\lceil  \frac{m}{2}  \right\rceil^{h-1} - 1
$$
Quindi:
$$
\displaylines{
\left\lceil  \frac{m}{2}  \right\rceil^{h-1} = \frac{\mathbb{N} + 1}{2} \\
\log_{\left\lceil  \frac{m}{2}  \right\rceil }\left( \left\lceil  \frac{m}{2}  \right\rceil^{h-1}  \right) = \log_{\left\lceil  \frac{m}{2}  \right\rceil } \left( \frac{\mathbb{N} + 1}{2} \right) \\
h-1 = \log_{\left\lceil  \frac{m}{2}  \right\rceil } \left( \frac{\mathbb{N} + 1}{2} \right) \\
h = \log_{\left\lceil  \frac{m}{2}  \right\rceil } \left( \frac{\mathbb{N} + 1}{2} \right) + 1
}
$$
il che ci permette di determinare un **upper bound** per l'altezza dell'albero
$$
h \leq 1 + \log_{\left\lceil  \frac{m}{2}  \right\rceil } \left( \frac{\mathbb{N} + 1}{2} \right) \quad \text{UPPER BOUND}
$$
Quando il riempimento si avvicina al minimo l'albero va **ricompattato**.

## Operazioni sui B-tree
Nell'esecuzione di operazioni all'interno di un B-tree, è necessario rispettare le proprietà per minimizzare i costi.
### Ricerca
Per effettuare una ricerca di una chiave $x$ vengono eseguiti i seguenti passi:
1. Leggo la pagina radice (1 accesso a disco);
2. confronto $x$ con le chiavi della pagina, già in memoria centrale (costo trascurabile);
3. se $x = k_i$ ho trovato la tupla, e i dati sono già nella pagina che ho letto;
4. altrimenti scendo nel puntatore $p_i$ tale che $k_i < x < k_{i+1}$ e ripeto.

Ogni livello costa un solo accesso alla pagina, ma ogni pagina ha tantissimi figli, quindi l'albero è molto basso: con $m$ figli per nodo l'altezza è circa $\log_m n$ invece di $\log_2 n$.
Questo avviene perché conviene che l'indice sia popolato nel modo più compatto possibile, per fare meno accessi alla memoria secondaria: infatti la radice si tiene sempre in memoria centrale.

>[!question] Quante tuple con $m = 200$
>$m$ dipende dalla grandezza dei puntatori e delle pagine: con pagine da $4 \ KB$ e puntatori da $32$ bit ci possono essere anche 200 chiavi in una sola pagina, quindi la ricerca costa $\log_{200} N$.
>Con i nodi tutti pieni l'altezza dell'albero è $h = \log_m n$, quindi $n = m^h$. Con $m = 200$ e $h = 3$ si possono rappresentare $n = 200^3 = 8 \cdot 10^8$ tuple rispetto a una chiave. La ricerca attraversa $h = 3$ livelli, quindi costa **3 accessi** (uno per livello); tenendo la radice in memoria ne resto 2 su disco, più l'accesso alla pagina dati.

>[!check] Esempio ricerca in un B-tree
>![[Organizzazione fisica-B-tree-esempio.svg|center|750]]
>
>B-tree con nodi da 4 chiavi ($m = 5$ figli).
>
>Ogni chiave, oltre ai puntatori ai figli, ha nella metà bassa della cella un **puntatore ai dati**: indica la pagina del file dati in cui sta la tupla con quella chiave.
>
>Le tuple nel file non sono ordinate: $t_{100}$ e $t_5$ stanno nella stessa pagina, $t_{104}$ e $t_{200}$ in pagine diverse.
>
>*Ricerca di 104:* leggo la radice, $100 < 104 < 200$, seguo $p_1$; leggo il nodo figlio e trovo 104; seguo il puntatore ai dati e leggo la pagina con $t_{104}$. In tutto **3 accessi a pagina**: 2 nell'indice e 1 nel file dati.

### Inserimento
Per effettuare l'inserimento dobbiamo eseguire i seguenti passi:
1. alloco la tupla in memoria secondaria
2. inserisco in maniera ordinata all'interno del B-tree
   $\therefore$ effettuo scambi se l'inserimento non è ordinato
3. inserisco il puntatore alla pagina in memoria secondaria

>[!check] Esempio con $m = 5$ (al più 4 chiavi per nodo)
>Le tuple finiscono nel file dati nell'ordine in cui arrivano ($t_{300}$ per prima, poi $t_{100}$ e $t_{800}$ nella stessa pagina, infine $t_{1000}$), mentre le chiavi nel nodo restano **ordinate**: ognuna ha il proprio puntatore alla pagina dati
>![[Organizzazione fisica-B-tree-ins-dati.svg|center|700]]

Dopo aver cercato la foglia giusta, l'inserimento si divide in 3 casi possibili:

**Caso 1: la foglia ha spazio**
Partendo dall'albero con radice 300 e foglie $[50, 100]$ e $[800, 1000]$:
- Inserisco 200: effettuo una ricerca e arrivo alle foglie, lo inserisco nella foglia di sinistra, che ha spazio;
- Inserisco 400: scendo a destra, c'è spazio $\to$ riordino e lo inserisco come primo elemento;
non succede altro: nessuna chiave sale e il padre non cambia.
![[Organizzazione fisica-B-tree-ins-foglia-spazio.svg|center|700]] ^caso-1

**Caso 2: la foglie è piena (sdoppiamento)**
Supponendo di voler inserire 1800 nella foglia $[400,800,1000,2000]$, non entra: **sdoppio** la pagina mantenendo a sinistra gli elementi dove sono, il mediano sale sopra e gli elementi a destra del mediano vengono inseriti in una nuova pagina.
![[Organizzazione fisica-B-tree-ins-foglia-piena.svg|center|700]] ^caso-2

**Caso 3: la radice è piena (l'albero cresce)**
Nel caso in cui lo spazio non basti e non ci sia un padre in cui far salire il mediano (la radice è piena) devo sdoppiare la pagina:
- prendo l'elemento mediano della radice e lo inserisco nel nuovo nodo radice;
- gli elementi prima del mediano li posizioni a sinistra;
- gli elementi dopo il mediano li posiziono a destra;
Nell'esempio la radice $[100,300,800,1000]$ è piena e inserisco 50: il mediano è $300$.
![[Organizzazione fisica-B-tree-ins-split-radice.svg|center|700]]

Se invece a scoppiare è un nodo **intermedio**, il mediano sale nel padre come nel [[Organizzazione fisica#^caso-2|caso 2]]; se anche il padre diventa pieno lo sdoppio a sua volta, e così via verso l'alto fino a, al limite, la radice (caso 3)
![[Organizzazione fisica-B-tree-ins-propagazione.svg|center|700]]
Questo  criterio ci permette di garantire la proprietà che ogni nodo abbia almeno $\left\lceil  \frac{m}{2}  \right\rceil$ figli: lo sdoppiamento avviene solo quando il nodo è già pieno ($m-1$ chiavi, $m$ figli); aggiungendo la nuova chiave ne ha $m$, il mediano sale e le due metà, che si dividono le chiavi rimaste, ne hanno ciascuna almeno $\left\lceil  \frac{m}{2}  \right\rceil - 1$.

>[!question] Costo
>L'inserimento ha costo dato da:
>- **Scritture** ($2h + 1$): è il caso peggiore, in cui si sdoppiano tutti i nodi del cammino dalla foglia alla radice. Ogni sdoppiamento scrive **2 pagine** (il nodo originale, ora con la sola metà sinistra, e il nuovo nodo con la metà destra), per $h$ livello fanno $2h$; se si sdoppia la radice si aggiunge **1 scrittura** per la nuova radice. Nel caso migliore ([[Organizzazione fisica#^caso-1|caso 1]]) serve una sola scrittura.
>- **Letture** ($h$): sono quelle della ricerca che scende dalla radice alla foglia in cui inserire la chiave, leggendo una pagina per livello.
>
>In media l'inserimento costa molto meno: ogni sdoppiamento crea un nuovo nodo e servono almeno $\left\lceil  \frac{m}{2}  \right\rceil - 1$ chiavi per nodo, quindi in media si hanno meno di $\frac{1}{\left[ \frac{m}{2} \right]} - 1$ sdoppiamenti per inserimento (con $m = 200$ circa $\frac{1}{99}$) e il costo medio è circa $h+1$.

### Cancellazione
Dopo la ricerca del nodo che contiene la chiave, i casi dipendono da quante chiavi restano nel nodo.

**Caso 1: la foglia rimane piena almeno a metà**
Se la foglia rimane piena almeno a metà la cancellazione avviene senza problemi: ci accontentiamo.
*Esempio:* cancello 200, la foglia $[50,100,200]$ ha ancora 2 chiavi, cioè $\left\lceil  \frac{m}{2}  \right\rceil-1$.
![[Organizzazione fisica-B-tree-del-foglia-ok.svg|center|700]]

**Caso 2: la foglia scende sotto soglia, ridistribuzione**
Supponendo di voler cancellare una foglia in cui, a seguito della sua cancellazione, il nodo ha meno di $\left\lceil  \frac{m}{2}  \right\rceil - 1$ chiavi, ma almeno un fratello ne ha in più del minimo:
Prendo quindi i valori nel nodo, il valore del padre (quello tra cui si trovano i puntatori) e tutti quelli che si trovano affianco. Quindi li ridistribuisco (sono al più $m+2$). Ruoto le chiavi dentro i nodi per riequilibrare la distribuzione per garantire che abbiano una quantità simile di chiavi.
*Esempio:* cancello 100: la foglia $[50]$ scende sotto soglia, il fratello $[400,800,900,950]$ è pieno. Metto in ordine $50,300,400,800,900,950$ (foglia, chiave del padre, fratello): il valore centrale $400$ risale come nuovo separatore, a sinistra restano $50, 300$ e a destra $800,900,950$.
![[Organizzazione fisica-B-tree-del-rotazione.svg|center|700]]

**Caso 3: la foglia scende sotto soglia, accorpamento**
Quando una foglia all'eliminazione arriva sottosoglia e i fratelli sono tutti al limite non posso fare la rotazione delle chiavi: posso però accorparli, riordinando tutti i fratelli e il nodo compreso tra le due chiavi.
*Esempio:* cancello 100 con il fratello $[400,800]$ al minimo: le chiavi $50,300,400,800$ (la $300$ scende dal padre) entrano in un solo nodo. Il padre perde una chiave: se a sua volta scende sotto soglia ripeto la stessa operazione sul suo livello, risalendo anche fino alla radice; se la radice rimane senza chiavi diventa la nuova radice e l'albero si abbassa di un livello.
![[Organizzazione fisica-B-tree-del-accorpamento.svg|center|700]]

*Esempio* di **propagazione**: cancello 80 da una foglia sotto il nodo $A = [100,200]$. La foglia va sotto soglia e il fratello è al minimo, quindi le accorpo; $A$ perde una chiave e rimane con 2 figli, meno di $\left\lceil  \frac{m}{2}  \right\rceil = 3$. Anche il suo fratello $B = [800,900]$ è al minimo, quindi accorpo $A$, la chiave 600 della radice e $B$ in un unico nodo: la radice rimane vuota e il nuovo nodo diventa la radice.
![[Organizzazione fisica-B-tree-del-propagazione.svg|center|700]]

**Caso 4: cancellazione di un nodo intermedio**
Cancellazione di un nodo intermedio corrisponde a cancellare:
- il massimo tra i più piccoli;
- il minimo tra i più grandi;
per poi farlo salire al posto di quello intermedio. Conviene scegliere quello dei due che sta in una foglia con chiavi in più del minimo, così non genera un underflow: nell'esempio cancello 300 e lo sostituisco con 200 (massimo tra i più piccoli, la foglia $[50,100,200]$ ha una chiave di scorta), mentre il successore 400 lascerebbe $[400,800]$ sotto soglia.
![[Organizzazione fisica-B-tree-del-interno.svg|center|700]] ^caso-4

>[!question] Costo
>Come per l'inserimento devo prima effettuare la ricerca, quindi servono $h$ letture per trovare il nodo.
>Poi:
>- chiave in una foglia, senza ridistribuzione né accorpamento: $h$ letture e $1$ scrittura;
>- chiave in un nodo non foglia, senza ridistribuzione né accorpamento: $h$ letture e $2$ scritture (il nodo e la foglia da cui prendo il sostituto)
>- caso peggiore: accorpamento a ogni livello del cammino (esclusi i primi due) e ridistribuzione sul figlio della radice, che non si propaga oltre: $2h -1$ letture e $h + 1$ scritture

>[!check] Esempio con $h = 3$: cancello 80
>Leggo il cammino radice, A, foglia (3 letture) e i fratelli che ci servono, la foglia accanto e B (altre 2): in tutto $2h-1 = 5$ letture. La foglia è sotto soglia e il fratello è al minimo, quindi accorpo;
>A rimane con una sola chiave e il suo fratello B ha chiavi in più, quindi ridistribuisco tra A, la chiave 600 della radice e B. Scrivo la foglia accorpata, A, B e la radice: $h+1 = 4$ scritture
>![[Organizzazione fisica-B-tree-del-worst.svg|center|700]]

Nel caso peggiore la modifica si propaga in altezza, come lo sdoppiamento nell'inserimento, ma verso l'alto fino alla radice con gli accorpamenti.

## B$^+$-tree
Nella pratica si usa il $B^+$-tree.
Nei nodi non foglia manca il puntatore ai dati: contengono solo chiavi e puntatori ai figli, mentre le chiavi sono tutte replicate al livello foglia, dove stanno i puntatori alle tuple.
![[Organizzazione fisica-B-tree-Bplus.svg|center|750]]
Infatti nel B-tree normale nei nodi foglia lo spazio per i figli non è ottimizzato, quindi a questo punto lo uso per dire dove sono le tuple anche per i padri (elementi del livello superiore).

**Replicazione delle chiavi**
Ogni chiave è replicata nel figlio sinistro: nell'esempio 100 e 200 compaiono sia nel nodo non foglia sia come ultima chiave della foglia a sinistra del loro puntatore.

>[!question] Costo
>C'è il dubbio che l'altezza dell'albero (e quindi poi i calcoli di $\mathcal{P}$, $\mathbb{N}$ siano imprecisi). In realtà, $m$ è così grande che non si creano livelli intermedi, dove si sprecherebbe spazio per la ridondanza. Praticamente, abbiamo anche visto come, per ottimizzare al meglio tutte le operazioni, tutti i livelli dell'albero (a meno delle foglie) sono mantenuti in RAM.

**Parte alta dell'albero in RAM**
Siccome l'altezza è bassa, la parte superiore dell'albero (i nodi non foglia) è piccola e la tengo tutta in memoria centrale. Così scendere fino alla foglia non costa accessi a disco e l'operazione costa **un solo accesso**, quello alla foglia. Ovviamente pago solo il trovare dove stanno le tuple, non il perderle dalla memoria.

![[Organizzazione fisica-B-tree-Bplus-ram.svg|center|650]]
**Lista delle foglie**
Gratis abbiamo una lista di pagine che contiene le chiavi ordinate e infatti le foglie hanno puntatori al fratello sinistro e destro. Per questo, trovata la prima foglia, una ricerca per intervallo scorre le foglie vicine senza risalire nell'albero; nel B-tree invece bisogna visitare l'albero in ordine simmetrico, risalendo e riscendendo tra i nodi.

### Operazioni: differenze dal B-tree
**Ricerca**
Su confronta la chiave con quelle del nodo e si scende come nel B-tree, ma non ci si ferma se la si trova in un nodo non foglia: si scende **sempre fino alla foglia**, con costo sempre pari a $h$ (nel B-tree da 1 a $h$). Una chiave uguale al separatore si cerca nel figlio sinistro.

**Inserimento**
Come nel B-tree si cerca la foglia e, se è piena, la si sdoppia, con crescita verso l'alto. Cambia ciò che sale nel padre: se si sdoppia una foglia se ne **copia** la chiave più alta della metà sinistra (che resta anche nella foglia); se si sdoppia un nodo interno il mediano sale nel B-tree.

**Cancellazione**
La chiave si toglie sempre dalla foglia, senza sostituirla con il massimo tra i più piccoli come nel [[Organizzazione fisica#^caso-4|caso 4]] del B-tree. Sotto soglia valgono le stesse regole: ridistribuzione con un fratello o accorpamento. Il separatore nel nodo foglia si cambia o elimina solo in quei casi; altrimenti può restare, anche se la chiave non esiste più, perché serve solo a indirizzare la ricerca.

Le foglie sono riempite in media al $69 \%$.


# Transazioni e controllo della concorrenza
I DBMS hanno già cablata al loro interno la gestione della concorrenza, oltre all'efficienza delle strutture dati: quando arrivano più richieste contemporanee, è il sistema a occuparsi di eseguirle correttamente. Alla base della concorrenza c'è la **transazione**.

## Transazione
**Esempio.** Dato lo schema
$$
\begin{aligned}
&\text{Fattura (}\underline{\text{numero, anno, }}\text{cliente, data)} \\
&\text{Composizione(}\underline{\text{fattura\_numero, fattura\_anno, prodotto}}\text{, qta)} \\
&\text{Prodotto (}\underline{\text{codice,}}\text{ nome, prezzo)} \\
&\text{Cliente (}\underline{\text{PIVA}}\text{, nome, cognome)}
\end{aligned}
$$
quando aggiungo una fattura devo inserirla nella tabella $\text{Fattura}$, ma allo stesso tempo devo inserire in $\text{Composizione}$ le tuple $\text{fattura, prodotto}$ e, se non presente, il $\text{Cliente}$. Queste operazioni, se eseguite singolarmente, non corrispondono all'aggiunta di una fattura: accorpate, invece, costituiscono un insieme di operazioni attinente al mondo reale. Abbiamo quindi definito una **transazione**.

Se una di queste operazioni fallisce (per esempio si inserisce in $\text{Composizione}$ un prodotto che non esiste), il DBMS non prosegue ed esegue un `ROLLBACK`: annulla le operazioni già eseguite. Non avrebbe senso, infatti, memorizzare una fattura con solo 5 prodotti su 10: la transazione è **atomica**, cioè indivisibile.

>[!important] Definizione
>Una transazione è un insieme di operazioni elementari (unità di programma) che modifica lo stato di una base di dati, ovvero il suo contenuto.

>[!question] Osservazione
>Il concetto di transazione equivale a quello di **[[1. Gestione dei processi#Stato del processo|processo]]** nei [[Sistemi operativi|sistemi operativi]]: ogni accesso alla base di dati (inserire una fattura, prelevare, effettuare un bonifico) è una transazione.

La concorrenza, quindi, non va gestita tra le singole operazioni, ma tra diverse **transazioni**: ovvero tra più utenti che tentano di eseguire lo stesso gruppo di operazioni. Non è possibile eseguire le operazioni singolarmente, in quanto non sono operazioni significative da sole.

**Quindi**, una transazione è un meccanismo per il quale o eseguo tutte insieme le operazioni oppure, se qualcuna non ha successo, le annullo. Quando si scrive una serie di operazioni, lo stato viene finalizzato solo dopo aver eseguito tutte le operazioni.

>[!important] Transazione in SQL
>```sql
>BEGIN TRANSACTION
>  INSERT ...
>  SELECT ...
>  DELETE ...
>END TRANSACTION
>COMMIT
>```

## ACID
La gestione del DB garantisce che vengano rispettate le proprietà descritte dall'acronimo **ACID**.
Per gli esempi si considera il trasferimento di 50 euro dal conto $A$ al conto $B$: la transazione legge $A$, lo diminuisce di 50 e lo scrive, poi legge $B$, lo aumenta di 50 e lo scrive.

**Atomicità**
Tutte le operazioni della transazione vengono riflesse nella base di dati oppure nessuna. Se un guasto avviene dopo la scrittura di $A$ ma prima di quella di $B$, i 50 euro sparirebbero: il sistema annulla quindi le modifiche già fatte, come se la transazione non fosse mai iniziata. Per farlo tiene su disco un **log** con i vecchi valori dei dati modificati. È responsabilità del DBMS (*recovery system*).

**Consistenza**
Eseguita da sola, a partire da uno stato consistente, una transazione deve lasciare la base di dati in uno stato consistente: nell'esempio la somma $A + B$ resta invariata. Va oltre i vincoli di integrità dichiarati in [[SQL#Chiavi esterne|SQL]] ([[Modello relazionale#Vincolo di chiave primaria|chiavi]], [[Modello relazionale#Vincolo di integrità referenziale|vincoli di integrità referenziale]], `CHECK`): comprende anche i vincoli propri dell'applicazione, troppo complessi da esprimere in SQL, e garantirli è responsabilità del **programmatore** che scrive la transazione. Durante l'esecuzione lo stato può essere temporaneamente inconsistente (dopo aver scritto $A$ e prima di scrivere $B$); non deve esserlo prima né dopo.

**Isolamento**
Anche con più transazioni in esecuzione concorrente, ciascuna deve comportarsi come se fosse sola: il risultato è equivalente a quello di una qualche esecuzione **seriale**, cioè una dopo l'altra. Senza isolamento, una seconda transazione che legge $A$ e $B$ a metà del trasferimento vedrebbe una somma sbagliata e, se poi scrivesse in base a quei valori, lascerebbe la base di dati inconsistente. Eseguire le transazioni in serie risolverebbe il problema, ma peggiorerebbe molto le prestazioni: per questo si ammette la concorrenza, controllata dal *concurrency-control system*.

**Durabilità**
Una volta che la transazione termina con successo e l'utente ne è stato avvisato, le modifiche restano anche in caso di guasto successivo. Si garantisce scrivendo su disco gli aggiornamenti prima del termine della transazione, oppure scrivendo su disco informazioni sufficienti a ricostruirli al riavvio. Anche questo è compito del *recovery system*.

>[!question] Durabilità non significa immutabilità
>La durabilità non vieta di modificare i dati: una nuova transazione può cambiare ciò che ha scritto una precedente (per esempio, una transazione aggiunge 1000 euro a un conto e una successiva li spende). Garantisce che le modifiche di una transazione terminata con successo non vadano perse a causa di un guasto: restano finché una nuova transazione non le cambia esplicitamente. Perciò, se inserisco una fattura, spengo il server e lo riaccendo due giorni dopo, la fattura deve esserci ancora, non basta che sia stata scritta in memoria centrale.

>[!question] Osservazione
>L'isolamento è una forma di consistenza, legata allo svolgimento **in contemporanea** delle transazioni. La consistenza riguarda invece la **singola** transazione: deve trovare i dati consistenti all'inizio e lasciarli consistenti alla fine.

## Isolamento
Un criterio pratico per verificare l'isolamento: se una transazione legge un valore (per esempio $1000$), ogni volta che lo rilegge deve trovare lo stesso valore. Se ne trova uno diverso, vuol dire che nel frattempo qualcun altro lo ha modificato. Con una buona gestione della concorrenza, invece, ogni transazione non si accorge che ce ne sono altre.

Supponiamo di dover eseguire due transazioni ($T_1 \to +100$, $T_2 \to +200$) che modificano la stessa cella della base di dati ($A=1000$). Le transazioni sono costituite dalle seguenti operazioni:
$$
T_1 :\begin{cases} \text{read(A)} \\ A = A +100 \\ \text{write(A)} \end{cases} \qquad T_2 :\begin{cases} \text{read(A)} \\ A = A +200 \\ \text{write(A)} \end{cases}
$$

**Schedule**
Quando arrivano più transazioni, il DBMS ne stabilisce l'ordine di esecuzione, ovvero una **schedulazione** (*schedule*): una priorità non **globale**, ma operazione per operazione, in modo da consentire che le transazioni siano isolate. Lo schedule deve però rispettare l'ordine delle operazioni all'interno di ciascuna transazione: per esempio, la quinta operazione dello schedule può essere la terza operazione di $T_2$, ma deve venire dopo le prime due di $T_2$.

**Scheduler**
Lo **schedulatore** (*[[1. Gestione dei processi#Scheduling della CPU|scheduler]]*) è il componente del DBMS che raccoglie le transazioni man mano che arrivano e le riordina facendo interleaving, ma assicurandosi che non vengano sovrascritti i dati nella stessa area del DBMS.

>[!question] Osservazione
>Il DBMS si comporta come il sistema operativo con il *time sharing* (vedi lo [[1. Gestione dei processi#Round Robin (RR)|scheduling Round Robin]]): assegna a ogni processo un piccolo intervallo di tempo (per esempio un millisecondo), poi lo ferma e passa al successivo. In un secondo avanzano così migliaia di processi e l'utente non si accorge di nulla.

Una schedulazione **seriale** esegue le transazioni una dopo l'altra: si sceglie un ordine e ciascuna transazione viene eseguita per intero, dall'inizio alla fine, prima che inizi la successiva. Garantisce l'isolamento, ma è poco utilizzata:
- una transazione lunga fa attendere tutte le altre, anche quelle brevissime (come alla cassa del supermercato, dove si lascia passare avanti chi ha pochi articoli). Il tempo totale per completarle tutte non cambia, ma intercalando le operazioni ogni transazione avanza e ne vengono completate di più nel tempo;
- spesso le transazioni accedono a risorse diverse, e quindi possono procedere in parallelo. Come in un PC in cui, mentre un programma esegue un calcolo lungo, si usano comunque scheda di rete, video e disco: se si dovesse aspettare la fine del calcolo, lo schermo resterebbe fermo.

In alternativa si ricorre all'**interfogliamento** (*interleaving*): le operazioni di transazioni diverse vengono alternate. Non può però essere casuale: un [[1. Gestione dei processi#Produttore consumatore|interleaving]] scorretto può dare risultati sbagliati, come nell'esempio seguente.

|     | $T_1$         | $T_2$         |
| --- | ------------- | ------------- |
| 1   | read(A)       |               |
| 2   | $A = A + 100$ |               |
| 3   |               | read(A)       |
| 4   |               | $A = A + 200$ |
| 5   | write(A)      |               |
| 6   |               | write(A)      |

Partendo da $A = 1000$, $T_1$ e $T_2$ leggono entrambe $1000$ e calcolano rispettivamente $1100$ e $1200$. Poi $T_1$ scrive $1100$ e $T_2$ la sovrascrive con $1200$: il risultato finale è $A = 1200$, mentre quello corretto sarebbe $1300$. L'aggiornamento di $T_1$ è andato perso: non c'è isolamento.

### Lucchetti
Il DBMS implementa dei meccanismi simili a quelli dei sistemi operativi ([[1. Gestione dei processi#Semafori|semafori]]): ogni volta che tento l'accesso ad una risorsa si richiede un **lucchetto** (*lock*). Ne esistono due tipi:
- **lock-S(A)**: lucchetto condiviso con altre transazioni;
- **lock-X(A)**: lucchetto esclusivo.

Leggere senza modificare non crea conflitti con altri processi che devono solo leggere (vedi [[1. Gestione dei processi#Problema dei lettori-scrittori|problema dei lettori-scrittori]]).
Se invece io leggo e modifico, modifico qualcosa che altri hanno letto e hanno dato per solida nel DB: chi legge si trova in conflitto con chi scrive.

Quando qualcuno vuole leggere solo una risorsa richiede un lucchetto di tipo shared: se arriva un altro e lo richiede shared, lo schedulatore lo concede anche a lui, ma se lo richiede esclusivo no.

Quindi, quando una transazione deve accedere a una risorsa lo richiede in base alle operazioni che deve eseguire:
- prima del primo accesso al dato si esegue un `lock`: `lock-S` se si deve solo leggere, `lock-X` se si deve leggere e/o scrivere;
- dopo l'ultimo accesso al dato si esegue un `unlock`.

Quindi:
$$
T_1 :\begin{cases} \text{lock-X(A)} \\ \text{read(A)} \\ A = A +100 \\ \text{write(A)} \\ \text{unlock-X(A)} \end{cases} \qquad T_2 :\begin{cases} \text{lock-X(A)} \\ \text{read(A)} \\ A = A +200 \\ \text{write(A)} \\ \text{unlock-X(A)} \end{cases}
$$

| | $T_1$ | $T_2$ |
|---|---|---|
| 1 | lock-X(A) | |
| 2 | read(A) | |
| 3 | $A = A + 100$ | |
| 4 | | lock-X(A) |
| 5 | write(A) | |
| 6 | unlock-X(A) | |
| 7 | | read(A) |
| 8 | | $A = A + 200$ |
| 9 | | write(A) |

dove:
- **1)** viene effettuato il `grant lock-X(A) to T1`;
- **4)** viene eseguito il `wait T2 on lock-X(A)`;
- **6)** viene rilasciato il lock e assegnato alla transazione successiva: `release lock-X(A); grant lock-X(A) to T2`.

Lo schedulatore continua quindi a usare il time sharing, ma si appoggia ai lucchetti: quando il tempo viene assegnato a una transazione che richiede un lucchetto non concedibile (qui $T_2$ su $A$, perché il `lock-X` è esclusivo), questa viene messa in attesa. Riparte quando il lucchetto viene rilasciato.

In questo esempio lo schedulatore non ha effettuato interleaving, ma ha serializzato le operazioni in quanto la zona critica era la medesima. Tuttavia, se successivamente le stesse transazioni operassero su zone critiche diverse lo schedulatore le parallelizzerebbe.

Le **[[1. Gestione dei processi#Race condition|sezioni critiche]]** (le operazioni comprese tra `lock` e `unlock`) vengono quindi eseguite in serie, mentre tutto il resto resta interfogliato: i lucchetti non riportano alla modalità seriale, ma simulano il parallelismo ovunque non sia pericoloso. Sulle sezioni critiche l'interleaving darebbe invece risultati sbagliati.

### Un secondo esempio
Nell'esempio iniziale $T_1$ e $T_2$ operavano su un'unica risorsa $A$: c'era quindi una sola sezione critica e i lucchetti bastavano a serializzare le operazioni. Qui ciascuna transazione opera invece su **due** risorse, $A$ e $B$, e ha due sezioni critiche distinte, una per risorsa:
- $T_1$ **trasferisce** 100 euro da $A$ a $B$;
- $T_2$ applica un **interesse del 10%** sia ad $A$ sia a $B$.

Il trasferimento è atomico: non può esistere uno stato in cui da $A$ sono stati tolti 100 euro che non sono ancora arrivati su $B$.
$$
T_1 :\begin{cases} \text{lock-X(A)} \\ \text{read(A)} \\ A = A -100 \\ \text{write(A)} \\ \text{unlock-X(A)} \\ \text{lock-X(B)} \\ \text{read(B)} \\ B = B + 100 \\ \text{write(B)} \\ \text{unlock-X(B)}\end{cases} \qquad T_2 :\begin{cases} \text{lock-X(A)} \\ \text{read(A)} \\ A = A \cdot 1{,}1 \\ \text{write(A)} \\ \text{unlock-X(A)} \\ \text{lock-X(B)} \\ \text{read(B)} \\ B = B \cdot 1{,}1 \\ \text{write(B)} \\ \text{unlock-X(B)}\end{cases}
$$

| | $T_1$ | $T_2$ |
|---|---|---|
| 1 | lock-X(A) | |
| 2 | read(A) | |
| 3 | $A = A - 100$ | |
| 4 | write(A) | |
| 5 | unlock-X(A) | |
| 6 | | lock-X(A) |
| 7 | | read(A) |
| 8 | | $A = A \cdot 1{,}1$ |
| 9 | | write(A) |
| 10 | | unlock-X(A) |
| 11 | | lock-X(B) |
| 12 | | read(B) |
| 13 | | $B = B \cdot 1{,}1$ |
| 14 | | write(B) |
| 15 | | unlock-X(B) |
| 16 | lock-X(B) | |
| 17 | read(B) | |
| 18 | $B = B + 100$ | |
| 19 | write(B) | |
| 20 | unlock-X(B) | |

Partendo da $A = 1000$ e $B = 1000$, i valori cambiano così:
$$
A:\; 1000 \xrightarrow{T_1} 900 \xrightarrow{T_2} 990
\qquad
B:\; 1000 \xrightarrow{T_2} 1100 \xrightarrow{T_1} 1200
$$

Se invece le transazioni fossero eseguite in modo seriale si otterrebbe:
- $T_1$ poi $T_2$: $A = 1000 \to 900 \to 990$, $\quad B = 1000 \to 1100 \to 1210$;
- $T_2$ poi $T_1$ (ordine inverso): $A = 1000 \to 1100 \to 1000$, $\quad B = 1000 \to 1100 \to 1200$.

Lo schedule con i lock produce $A = 990$ e $B = 1200$, diverso da entrambi i risultati seriali: $A$ è stata modificata prima da $T_1$ e poi da $T_2$, mentre $B$ prima da $T_2$ e poi da $T_1$. Quindi i lock da soli non bastano a garantire l'isolamento.

Un risultato è ragionevole quando coincide con quello di uno schedule **seriale**, cioè in cui le transazioni sono eseguite una dopo l'altra, senza interruzione ($T_1$ poi $T_2$, oppure $T_2$ poi $T_1$). I due schedule seriali possono dare risultati diversi, ma sono entrambi accettabili: ciascuna transazione è eseguita come se fosse sola. Lo schedule con i lock, invece, non coincide con nessuno dei due: tra le due sezioni critiche di $T_1$, $T_2$ opera su $A$ e $B$ vedendo un'$A$ già diminuita e una $B$ non ancora aumentata, cioè uno stato inconsistente. Quindi non basta prendere e rilasciare un lucchetto per ogni singola sezione critica.

Il problema si risolve rilasciando il lucchetto su $A$ solo **dopo** aver preso quello su $B$: $T_1$ mantiene $A$ finché non ha acquisito anche $B$, e $T_2$, che ha bisogno di $A$, resta in attesa.

## 2-Phase Locking
Per distribuire i lucchetti in questo modo si segue il **protocollo a due fasi** (*2-phase locking*): ogni transazione è divisa in due fasi consecutive.
- **1° fase: granting** (acquisizione). La transazione può solo *acquisire* lucchetti, senza rilasciarne nessuno.
- **2° fase: shrinking** (rilascio). Dal momento in cui rilascia il primo lucchetto può solo *rilasciare* lucchetti: non ne può mai più acquisire.

Nell'esempio, $T_1$ e $T_2$ diventano:
$$
T_1 :\begin{cases} \text{lock-X(A)} \\ \text{read(A)} \\ A = A -100 \\ \text{write(A)} \\ \text{lock-X(B)} \\ \text{unlock-X(A)} \\ \text{read(B)} \\ B = B + 100 \\ \text{write(B)} \\ \text{unlock-X(B)}\end{cases} \qquad T_2 :\begin{cases} \text{lock-X(A)} \\ \text{read(A)} \\ A = A \cdot 1{,}1 \\ \text{write(A)} \\ \text{lock-X(B)} \\ \text{unlock-X(A)} \\ \text{read(B)} \\ B = B \cdot 1{,}1 \\ \text{write(B)} \\ \text{unlock-X(B)}\end{cases}
$$
Se $T_1$ ottiene per prima il lucchetto su $A$, $T_2$ deve attendere finché $T_1$ non lo rilascia; ma $T_1$ lo rilascia solo dopo aver già preso $B$, quindi $T_2$ non può inserirsi tra le due sezioni critiche di $T_1$ e attende anche la fine di $B$. Se tutte le transazioni rispettano questo protocollo, gli effetti dello schedule sono gli stessi di uno schedule seriale. Un caso particolare, ma più pesante, è prendere tutti i lucchetti all'inizio e rilasciarli alla fine.

## Serializzabilità
Generalmente, la proprietà di **serializzabilità** enuncia che:

>[!important] Serializzabilità
>Uno schedule $S$ si dice **serializzabile** quando $S$ è equivalente ad uno schedule seriale.

dove *equivalente* implica che portano allo stesso risultato.

Uno schedule seriale garantisce l'isolamento, ma uno schedule serializzabile non è necessariamente seriale: può contenere interleaving, purché il suo risultato sia equivalente a quello di uno schedule seriale. Uno schedule di un DBMS deve essere serializzabile, ed è questo che lo schedulatore cerca di ottenere: il protocollo a due fasi è un modo per riuscirci.

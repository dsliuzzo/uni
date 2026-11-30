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


---

Il trabocco è un problema perché cade il fatto di avere accesso di complessità costante ai dati
Motivi per cui avviene trabocco
1. I dati di partenza su cui viene calcolato l'hash sono particolari: correlati
2. Se non vale $M \geq \frac{N}{D_p}$ (dove $D_p$ è la capienza della pagina)

Aumentare il numero di pagine arbitrariamente causa solo frammentazione. Tipicamente sovradimensiono $M$ del $5\%$.
$$
M = \left\lceil \frac{N}{D_p} \right\rceil  \hspace{4ex} M = M^* \cdot 0,05
$$
La frammentazione è un problema perché per scandire tutte le pagine per una ricerca basata su elementi non chiave per cui il db è ottimizzato (ci sono query che intrinsecamente hanno bisogno di scandire tutte le tuple), devo accedere a tutte le pagine, ma se la maggior parte sono vuote la ricerca viene rallentata.

quindi dobbiamo evitare il trabocco, ma anche la frammentazione.

---

## Hashing dinamico
Nel momento in cui $N$ è molto diverso da quanto previsto le pagine non vanno bene --> avrò un sacco di trabocchi
In risposta a fenomeni di contrazione o espansione del numero di tuple una volta si riallocava tutto.
Sono stati inventati metodi per cui la riallocazione avviene in maniera automatica
Man mano che il numero di tuple cambia lo spazio di allocazione viene ridiscusso --> hashing dinamico

### Hashing virtuale
All'inizio alloco un certo numero di pagine, ma il numero di pagine cambia nel tempo
Non si parla più di area primaria: le pagine non vengono più preallocate essendo dinamiche.
In corrispondenza alle pagine creo un vettore di bit $B$ che mi dice se la pagina corrispondente è stata usata oppure no (inizialmente $B$ è tutto a $0$)
Si inizia quindi a distribuire le tuple secondo
$$
t \to k \to H(k) = k \ \text{mod} \ M
$$
man mano che le tuple vengono inseriti i bit del vettore diventano 1 in corrispondenza del riempimento
Nel momento in cui c'è un trabocco si raddoppia $M$ e di conseguenza anche il vettore di bit
Redistribuisco solo le tuple della pagina che sta traboccando tramite la funzione di hash $H_{1}$
$$
H_{1}(k) = k \ \text{mod} \ 2 M
$$
All'$i$ esimo trabocco userò la funzione di hash
$$
H_i (k) = k \ \text{mod} \ 2^i M
$$
Per la ricerca parto dall'ultima funzione di hash utilizzata
prima di accedere alla pagina verifico dal vettore di bit se la pagina è stata usata, se si accedo alla pagina.
Se la tupla richiesta è presente in questa pagina la restituisco altrimenti posso concludere che la tupla non è presente nel db
Se una tupla è stata inserita nella pagina con una funzione di hash precedente osserverò che il bit del vettore $B$ sarà pari a $0$: la pagina corrispondente non è mai stata usata come target di una redistribuzione. In questo caso non mi fermo, uso la funzione di hashing precedente.

Il primo passo dell'inserimento è la ricerca: quindi anche nell'inserimento di una tupla per prima cosa effettuo la ricerca con l'ultima funzione, se il bit è 0 torno alla funzione precedente e così via. Mi fermo nel momento in cui trovo una pagina con bit 1 oppure ho finito le funzioni hash.
Se trovo un bit a 1 provo a inserire la tupla nella pagina corrispondente, se trabocca la pagina redistribuisco le tuple della pagina traboccata.
Se ho già raddoppiato non raddoppio lo spazio di memoria, ma uso semplicemente la funzione successiva per redistribuire.

>[!warning] Non si può utilizzare in pratica
>Ad ogni trabocco le pagine raddoppiano: crescono in modo esponenziale. E comunque abbiamo una grande frammentazione: ad ogni raddoppio si usano pochissime pagine.
>Non ci dobbiamo preoccupare dello spazio ma manco a fare così

Nel caso peggiore accediamo una volta al disco
Quando verifichiamo se la funzione di hash punta ad una pagina già allocata abbiamo il vettore di bit, non abbiamo bisogno di accedere alla memoria secondaria, quindi, anche se nel caso peggiore dobbiamo verificare tutte le funzioni di hash, accediamo solo una volta in memoria secondaria.
Non ha casi peggiori con liste di concatenazione

Efficienza temporale $\implies$ inefficienza spaziale

**gne**

quando c'è un trabocco tutte le tuple della pagina traboccata vengono redistribuite nella pagina stessa o in quella con indice multiplo di 2 (da spiegare meglio)
proprietà dell'algebra modulare
$$
\displaylines{
x = k \ \text{mod} \ M \\
k \ \text{mod} \ 2 M = \begin{cases}
x \\
x + M
\end{cases}
}
$$
questa tecnica non va bene, ogni volta che c'è un trabocco raddoppio lo spazio e non vado ad usare tutte le pagine nuove, ma al più 1 delle nuove.
### Hashing lineare (dinamico)
Man mano che ci sono trabocchi lo spazio delle pagine cresce linearmente.
Scelgo un valore $M$ e inizialmente uso la funzione di hash
$$
H'(k) = k \ \text{mod} \ M
$$
non uso il vettore di bit
la tecnica si basa sul fatto che man mano che ci sono dei trabocchi farò delle redistribuzioni prendendo le pagine da sinistra verso destra
viene tenuto un puntatore (indice di pagina) $p=0$ inizializzato a $0$
$p$ è l'indice della pagina più a sinistra non ancora redistribuita, che sarà la prossima ad essere redistribuita

*es.* $M=3$ e in ogni pagina entrano 2 tuple: entrano 5 - 10 - 6 - 9 - 13 -16
nel momento in cui proviamo a inserire 16 trabocca: aggiungiamo un altra pagina ($M=4$)
questa pagina servirà ad ospitare le tuple che ottengo per redistribuire le tuple della pagina $p$ usando la nuova funzione di hash
$$
H''(k) = k \ \text{mod} \ 2 M
$$
le pagine redistribuite finiscono o nella pagina stessa ($p$) o nella nuova pagina ($p+M$)
Momentaneamente nella pagina 1 che era traboccata uso una lista di trabocco (dove metto 16)
contestualmente cambio $p$ che diventa 1 (pagina più a sinistra non ancora redistribuita)

Per la ricerca, come nel virtuale, parto dalla funzione di hash più recente e, se non esiste la pagina restituita, utilizzo la funzione di hash precedente, fino a quando non ho trovato una pagina valida.

es. inserisco 7

Nel momento in cui il numero di pagine reali è pari a $2M$ si riparte da $p=0$ ed $M$ diventa pari a $2M$

Se non ci fosse la proprietà descritta sopra per il modulo non avevamo la sicurezza che la redistribuzione avvenga esclusivamente sulla pagina da redistribuire o la pagina aggiunta.

Per la complessità nel caso peggiore c'è il problema della lista di trabocco: per il numero di accessi nel caso peggiore
ma prima o poi verranno redistribuite: se ci sono, sono poche e corte
Supponendo che non ci siano liste di trabocco dobbiamo accedere ad una sola pagina
Cercando con $H''(k)$ se restituisce una pagina non allocata ($H''(k) < M + p$) devo cercare la tupla con $H'(k)$, ma l'accesso in memoria effettivo rimane pari a 1.

### Hashing estendibile
Non si usa il modulo
Man mano che arrivano le tuple gli viene assegnata una chiave $k$ (si scelgono delle chiavi numeriche che hanno una lunghezza in bit elevata)
$$
t \to k \to 
$$
L'area dell'hashing è divisa in due porzioni: indice e dati.
L'area indice è un vettore di indirizzi che mi dicono in quale pagina andare a cerca ciò che stiamo cercando
l'area indice è associata ad un valore $p$ e rappresenta il numero di volte che ho fatto un raddoppio nell'area indice
mentre ogni valore dell'area dati è associata a un valore $p'$ e rappresenta il numero di trabocchi che ha portato alla creazione di quella pagina
Vengono inizializzati entrambi a $0$
Le celle dell'area indice mi dicono dove andare a cercare/inserire le tuple che hanno come ultimi $p$ bit di $k$ 

Arriva la tupla $t_{0}, t_{3}$ che vanno in $p'=0$
arriva $t_{1}$ che fa traboccare la pagina quindi viene aggiunta una nuova pagina
Nel momento in cui ho due pagine: sono costretto a raddoppiare $p$ in modo che gli ultimi $p$ bit di $k$ permettono di puntare a due aree dati diverse
Le nuove aree dati saranno caratterizzate da $p' = 1$
La prima pagina contiene le tuple che hanno come ultimo bit di $k=0$
La seconda pagina contiene le tuple che hanno come ultimo bit di $k=1$
redistribuisco quindi le pagine in base a questa nuova codifica
Supponiamo di inserire la tupla $t_{4}$ (`100` andrà a finire nella prima pagina di dati)
aggiungo $t_{6}$ (`110` dovrebbe andare nella prima pagina di dati, ma trabocca)
faccio lo splitting della pagina traboccata
Mi bastano il numero di bit $p$ per puntare tutte le pagine? No, lo capisco da $p == p'$, in questo caso si raddoppia anche l'area indice
dati gli ultimi $p=2$ bit di $k$ otteniamo
`00`  -> dati 0 ($p' = 2$)
`10` -> dati 1 ($p' = 2$)
`01` -> dati 2 ($p' = 1$)
`11` -> dati 2 ($p' = 1$)

Se il $p'$ della pagina che ha causato il trabocco è $<p$ non è necessario effettuare $p++$, ma è sufficiente effettuare lo split: il numero di bit $p$ è sufficiente per puntare tutte le pagine.

Raddoppiando $p$ non stiamo raddoppiando pagine complete, ma un vettore di indirizzi
Possiamo immaginarlo come un albero in cui ogni foglia punta ad una pagina.
Non ho necessariamente un albero completo
![[Organizzazione fisica-1796032002202.webp|152]]

L'area indice si tiene in memoria centrale

# B-tree
## Problemi
Le tecniche di hash viste fino ad ora ereditano il fatto che per accedere ad una tupla specifica dobbiamo accedere ad una pagina
Problema: non riesco a usare queste tecniche per qualsiasi tipo di ricerca
Se uso una tecnica di hashing per organizzare le tuple funziona dando indicazioni su dove mettere la tupla
Non posso usare un hashing basato su più campi
*es.* se faccio hashing sul cognome non posso ottimizzare la ricerca per la ricerca in base all'età
fare hashing su entrambi i parametri non migliorerebbe la cosa: dovrei effettuare ricerche su entrambi i campi, non solo su uno
Se ho una tabella e ho più criteri di ricerca non posso creare un hashing per ogni criterio di ricerca
Non posso riprodurre la tabella per ogni criterio di ricerca (più per un fattore di tempo che di spazio)
L'hashing ha due problemi: influenza dove vengono inserite le tuple
- non la possiamo usare per fare ricerche multi criterio
- tuple semanticamente vicine non lo sono fisicamente

Per fare questa cosa serve una tecnica in cui l'indicizzazione non dà un controllo su dove la tupla debba andare a finire
Cerco un sistema che dato un insieme di pagine le cui tuple sono inserite in base a un qualunque principio
Al di sopra delle pagine applico una struttura dati indice che dato in ingresso un criterio restituisce il numero di pagina
![[Organizzazione fisica-1796032094381.webp|130]]

Potremmo usare un ABR (*es.* ricerca per cognome)
```
      M
    /   \
   D     Q
 /   \
A     F
```
Un indice semantico che contiene solo le chiavi di ricerca

Le tuple saranno inserite nelle pagine in modo non correlato alla loro posizione

Posso creare un ulteriore albero se sono presenti ulteriori criteri di ricerca.
Nel nuovo albero saranno puntate le stesse tuple, ma il criterio di ricerca è diverso.

C'è un problema: l'albero (dimensione dei dati)
oltre un certo limite l'albero è troppo grande
Ogni nodo contiene chiave di ricerca e indirizzo al crescere delle tuple diventa un albero enorme
non può essere mantenuto in memoria centrale e dobbiamo comunque mantenerlo in memoria secondaria per mantenerlo
Il problema è anche quello di mantenerlo
Una ricerca in un albero non bilanciato mi costa un accesso alle pagine che nel caso peggiore è pari al numero di elementi
Bilanciandolo devo pagare l'accesso ad un sacco di pagine.
Mi serve un AVL efficiente in memoria secondaria

## B-albero
La soluzione è il **B-tree**
sono alberi di ricerca $m$ari bilanciati (mantenere il bilanciamento non è un'operazione costosa) e sono compatti in modo da supportare le ricerche
dentro ogni nodo ci sono delle chiavi e per ogni chiave c'è scritto dove si trova la tupla corrispondente alla chiave
Una pagina per ogni nodo
In questa pagina metto molte chiavi
A sinistra e a destra di ogni cella ci sono dei puntatori ad altri nodi del B-tree
Ogni pagina contiene la chiave
Ogni nodo ha un numero di chiavi e un numero di figli
Il numero massimo di figli si chiama **grado del B-tree** $m$
Questo B-tree di esempio ha $m = 5$
In ogni nodo le chiavi sono in ordine crescente
Il puntatore a sinistra di ogni chiave punta ad un albero che contiene solo chiavi più piccole
*es.* puntatore che si trova tra le chiavi 100 e 200 punterà ad un albero che contiene solo chiavi tra 100 e 200
sotto ogni chiave c'è un puntatore all'area dati che mi dice dove si trova la tupla con quel valore
Quando cerco una chiave parto dalla radice, la carico in memoria e verifico se è presente altrimenti come una ricerca in un ABR cerco nel puntatore che si trova compreso tra i due numeri che delimitano la mia ricerca di chiave (da spiegare meglio)
Mi conviene che l'indice sia popolato nella maniera più compatta possibile per effettuare meno accessi alla memoria secondaria
- Ogni nodo intermedio (tutti tranne radici e foglie) deve avere almeno $\left\lceil  \frac{m}{2}  \right\rceil$ figli
- Ogni nodo foglia deve avere almeno $\left\lceil  \frac{m}{2}  \right\rceil-1$ chiavi
- Per ogni nodo, $x$ figli $\implies x-1$ chiavi
- I nodi sono internamente ordinati
- L'albero deve essere bilanciato (per garantire ricerca con costo più basso possibile) - **Tutte le foglie sono allo stesso livello** - questa proprietà garantisce la ricerca con costo $\log_m n$. Avendo pagine da $4 \ kb$ e puntatori da $32 \ bit$ ci possono essere anche 200 chiavi in una sola pagina $\implies \log_{200} N$ con $N$ numero di tuple
Quando creiamo questa struttura usiamo degli algoritmi di inserimento che garantiscono queste proprietà
Mantengo la radice in memoria
fino a $8 \cdot 10^6$ tuple devo fare solo un accesso in memoria per l'indicizzazione
$m$ dipende dalla grandezza dei puntatori e dalla grandezza delle pagine

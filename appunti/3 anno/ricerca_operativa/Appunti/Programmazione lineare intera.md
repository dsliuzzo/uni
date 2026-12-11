#ricerca_operativa 
#appunti

# Programmazione lineare intera

## Classificazione dei problemi di ottimizzazione
>[!important] Ottimizzazione continua
>Le variabili possono assumere tutti i valori reali ($x \in \mathbb{R}^n$):
>- ottimizzazione **vincolata** se $S \subset \mathbb{R}^n$
>- ottimizzazione **non vincolata** se $S = \mathbb{R}^n$

>[!important] Ottimizzazione discreta
>Le variabili sono vincolate ad essere numeri interi ($x \in \mathbb{Z}^n$):
>- ottimizzazione **a numeri interi** se $S \subseteq \mathbb{Z}^n$
>- ottimizzazione **combinatoria** se $S \subseteq \{0,1\}^n$

>[!important] Ottimizzazione mista
>Presenza simultanea di variabili continue e variabili discrete.

## Programmazione lineare intera
Un problema di **Programmazione Lineare Intera (PLI)** è caratterizzato da:
- funzione obiettivo lineare
- vincoli lineari
- variabili decisionali che possono assumere **solo valori interi**

>[!important] PLI
>$$
>(PLI) \begin{cases}
>\min & c^\top x \\
>& Ax = b \\
>& x \geq 0, \ x \in \mathbb{Z}^n
>\end{cases}
>$$

>[!important] Ottimizzazione combinatoria
>$$
>\begin{cases}
>\min & c^\top x \\
>& Ax = b \\
>& x \geq 0, \ x \in \{0,1\}^n
>\end{cases}
>$$

**Notazione e ipotesi**
- $A \in \mathbb{Z}^{m \times n}$
- $b \in \mathbb{Z}^m$
- $c \in \mathbb{Z}^n$
- $S = \Omega(PLI)$ è la regione ammissibile
- $x^*(PLI)$ è il punto di minimo
- $z^*_{PLI} = c^\top x^*(PLI)$ è il valore della funzione obiettivo all'ottimo

>[!question] Motivazioni
>- **variabili intere** per rappresentare quantità indivisibili
>- **variabili binarie** per rappresentare scelte alternative
>- **variabili binarie indicatrici**
>- **variabili binarie** per rappresentare vincoli disgiuntivi

## Applicazioni della PLI
### Facility location
Localizzazione di impianti
**Descrizione del problema**
- Una catena della grande distribuzione sta per aprire un insieme di supermercati la cui localizzazione è nota.
- Per il rifornimento di tali supermercati è necessario costruire dei depositi.
- Avendo individuato i potenziali siti di attivazione dei depositi si vuole decidere in quali di questi saranno effettivamente costruiti i depositi.

![[Problemi di ottimizzazione intera-facility-location-mappa.jpg|center|500]]
![[Problemi di ottimizzazione intera-facility-location-depositi.jpg|center|500]]
![[Problemi di ottimizzazione intera-facility-location-soluzione.jpg|center|500]]
I punti gialli non collegati a nulla non solo attivati.

>[!important] Descrizione del modello
>Si tratta di un problema di localizzazione di impianti senza vincoli di capacità (**Uncapacitated Facility Location Problem**).
>- Sono assegnati un insieme $S = \{s_1, \dots, s_m\}$ di supermercati e un insieme $D = \{d_1, \dots, d_n\}$ di potenziali depositi.
>- Nota la distanza $\ell_{ij}$ e il costo di fornitura unitario $c_{ij}$, per ogni coppia $(s_i, d_j)$ con $i \in \{1,\dots,m\}$ e $j \in \{1,\dots,n\}$, noto il costo di attivazione di ogni deposito $f_j$, e nota la quantità di merce richiesta da ciascun supermercato $b_i$, si vuole determinare in quali siti effettivamente attivare i depositi, minimizzando i costi di fornitura dei supermercati e i costi di attivazione dei depositi.

**Dati**
- $S = \{s_1, \dots, s_m\}$ è l'insieme dei supermercati
- $D = \{d_1, \dots, d_n\}$ è l'insieme dei potenziali siti dei depositi
- $b_i$ è la quantità di prodotto richiesta dal supermercato $s_i \in S$
- $\ell_{ij}$ è la distanza tra il supermercato $s_i \in S$ e il sito del deposito $d_j \in D$
- $c_{ij} = c(\ell_{ij})$ è il costo unitario per la consegna dei prodotti dal sito del deposito $d_j \in D$ al supermercato $s_i \in S$
- $f_j$ è il costo fisso di attivazione (costruzione) del deposito $d_j \in D$
- $M$ è uno scalare sufficientemente grande ($M = \max_{1 \leq i \leq m} b_i$) (Big-M)


**Variabili decisionali**
$$
x_j = \begin{cases} 1 & \text{se è attivato il deposito } d_j \\ 0 & \text{altrimenti} \end{cases}
$$
$y_{ij} \geq 0$ quantità di prodotto fornita al supermercato $s_i$ dal deposito $d_j$

>[!important] Uncapacitated Facility Location Problem (UCFP)
>$$
>(UCFP) \begin{cases}
>\min & \displaystyle\sum_{i=1}^m \sum_{j=1}^n c_{ij} y_{ij} + \sum_{j=1}^n f_j x_j \\
>& \displaystyle\sum_{j=1}^n y_{ij} = b_i & \forall i = 1, \dots, m \\
>& y_{ij} \leq M x_j & \forall i = 1,\dots,m \quad \forall j = 1,\dots,n \\
>& x_j \in \{0,1\} & \forall j = 1,\dots,n \\
>& y_{ij} \geq 0 & \forall i = 1,\dots,m \quad \forall j = 1,\dots,n
>\end{cases}
>$$

$$
y_{ij} \leq \begin{cases}
0, & x_j = 0 & \text{deposito disattivato, non posso spedire niente}\\
M, & x_j = 1 & \text{deposito attivato, devo rendere irrilevante il vincolo}
\end{cases}
$$

Prendiamo $M$ come il più grande delle $b_i$
### Il problema del commesso viaggiatore (TSP)
**Descrizione del problema**
Dato un insieme di città, e nota la distanza tra ogni coppia di esse, si vuole determinare la rotta di lunghezza minima che tocca tutte le città esattamente una volta per poi ritornare nella città di partenza.

**Descrizione del modello**
Dato un grafo (completo) $G$ con $n$ nodi, e pesato sugli archi (lunghezza, costo di attraversamento), si vuole determinare un **ciclo hamiltoniano** di peso minimo.
![[Programmazione lineare intera-1796118342893.webp|187]]

**Dati**
Consideriamo un grafo orientato e completo $G = \langle V, E \rangle$
- $V = \{1, \dots, n\}$ è l'insieme dei nodi, $|V| = n$
- $E = V \times V$ è l'insieme degli archi, $|E| = n^2$
- $d_{ij}$ è la distanza associata all'arco $(i,j) \in E$

**Variabili decisionali**
$$
x_{ij} = \begin{cases} 1 & \text{se l'arco } (i,j) \text{ appartiene al ciclo} \\ 0 & \text{altrimenti} \end{cases}
$$

>[!important] Asymmetric Traveling Salesperson Problem
>$$
>(TSP) \begin{cases}
>\min & \displaystyle\sum_{(i,j) \in E} d_{ij} x_{ij} \\
>& \displaystyle\sum_{j : (i,j) \in E} x_{ij} = 1 & \forall i \in V \\
>& \displaystyle\sum_{j : (j,i) \in E} x_{ji} = 1 & \forall i \in V \\
>& \displaystyle\sum_{(i,j) \in E : i,j \in S} x_{ij} \leq |S| - 1 & \forall S \subset V : 2 \leq |S| \leq |V| - 1 \\
>& x_{ij} \in \{0,1\} & \forall (i,j) \in E
>\end{cases}
>$$

I primi due gruppi di vincoli impongono che ogni nodo abbia **esattamente un arco uscente** e **esattamente un arco entrante**: ogni città viene quindi visitata una sola volta, e una volta raggiunta si deve ripartire.
![[Programmazione lineare intera-1796119900615.webp|center|277]]

%%
sistema disegno
%%
Questo però non basta a garantire un unico ciclo, perché la soluzione potrebbe spezzarsi in più cicli disgiunti (**sottocicli**). Il terzo gruppo di vincoli li elimina: per ogni sottoinsieme proprio di nodi $S$, gli archi scelti con entrambi gli estremi in $S$ sono al massimo $|S|-1$, quindi non possono chiudere un ciclo dentro $S$. Qualsiasi sotto insieme di $|S|$ nodi (escluso l'insieme composto da un solo nodo) non posso avere più di $|S|-1$ archi.

### Problema di copertura di insiemi
**Descrizione del problema**
- Una compagnia di telecomunicazioni deve costruire una serie di torri cellulari per fornire segnale agli abitanti di un'area geografica.
- È stato determinato un insieme di potenziali siti per la costruzione delle torri.
- Le torri hanno una portata fissa e, a causa dei vincoli di budget, è possibile costruirne solo un numero limitato. Date queste restrizioni, l'azienda desidera fornire copertura alla fascia più ampia possibile della popolazione.
- Per semplificare il problema, l'azienda ha suddiviso l'area che desidera coprire in una serie di regioni, ciascuna delle quali ha una popolazione conosciuta.
- L'obiettivo è quindi scegliere in quale dei potenziali siti l'azienda deve costruire le torri cellulari per fornire copertura alla più ampia popolazione possibile.

**Descrizione del modello**
- Consideriamo un grafo bipartito con un insieme $R$ di nodi rappresentativi delle regioni da coprire, e un insieme $T$ di nodi rappresentativi dei siti di costruzione delle torri.
- Un arco $(i,j) \in E$, con $i \in T$ e $j \in R$, esiste se la torre $i$ copre la regione $j$.
- Indichiamo con $p_j$ la numerosità della popolazione della regione $j$.
- Indichiamo con $c_i$ il costo della torre $i$ e con $B$ il budget complessivo.

**Variabili decisionali**
$$
x_j = \begin{cases} 1 & \text{se la regione } j \text{ è coperta} \\ 0 & \text{altrimenti} \end{cases}
\qquad
y_i = \begin{cases} 1 & \text{se la torre } i \text{ è costruita} \\ 0 & \text{altrimenti} \end{cases}
$$

>[!important] Set Covering Problem (SCP)
>$$
>(SCP) \begin{cases}
>\max & \displaystyle\sum_{j \in R} p_j x_j \\
>& \displaystyle\sum_{i \in T : (i,j) \in E} y_i \geq x_j & \forall j \in R \\
>& \displaystyle\sum_{i \in T} c_i y_i \leq B \\
>& x_j \in \{0,1\} & \forall j \in R \\
>& y_i \in \{0,1\} & \forall i \in T
>\end{cases}
>$$

## Proprietà basilari
### Rilassamento
>[!important] Problema rilassato
>Dato un problema di ottimizzazione
>$$
>(P) \begin{cases} \min & f(x) \\ & x \in \mathcal{F} \end{cases}
>$$
>si definisce **problema rilassato** $(\overline{P})$ di $(P)$ il seguente problema di ottimizzazione
>$$
>(\overline{P}) \begin{cases} \min & \bar{f}(x) \\ & x \in \overline{\mathcal{F}} \end{cases}
>$$
>tale che
>1. $\mathcal{F} \subseteq \overline{\mathcal{F}}$
>2. $\bar{f}(x) \leq f(x)$ per ogni $x \in \mathcal{F}$

Il nuovo problema avrà una funzione obiettivo e una regione ammissibile diversa:
- il problema rilassato ha una regione ammissibile che contiene quello di partenza (eventualmente coincidono)
  questo comporta che ci saranno dei punti che non sono ammissibili per $(P)$
- $\forall x \in \mathcal{F}$ ci concentriamo sui punti comuni a entrambe le regioni ammissibili
- $\bar{f}(x) \leq f(x)$ la funzione obiettivo $\bar{f}(x)$ fornisce un lower bound (se il problema di partenza fosse di massimo sarebbe un upper bound)

### Rilassamento lineare
>[!important] Rilassamento lineare
>Dato un problema di programmazione lineare intera
>$$
>(PLI) \begin{cases} \min & c^\top x \\ & Ax = b \\ & x \geq 0, \ x \in \mathbb{Z}^n \end{cases}
>$$
>si definisce **problema rilassato lineare** $(PL)$ di $(PLI)$ il seguente problema di programmazione lineare
>$$
>(PL) \begin{cases} \min & c^\top x \\ & Ax = b \\ & x \geq 0 \end{cases}
>$$

Il problema rilassato è un [[Problemi di ottimizzazione|problema di programmazione lineare]] nel continuo.
La funzione obiettivo rimane identica, quindi $\bar{f}(x) \leq f(x)$ è soddisfatto per uguaglianza.

Notazione:
- $P = \Omega(PL)$ è la regione ammissibile
- $x^*(PL)$ è la soluzione ottima di $(PL)$
- $z^*_{PL} = c^\top x^*(PL)$ è il valore ottimo di $(PL)$

In forma compatta:
$$
(PLI) \begin{cases} \min c^\top x \\ x \in S \end{cases}
\qquad
(PL) \begin{cases} \min c^\top x \\ x \in P \end{cases}
$$
$(PL)$ è un problema rilassato di $(PLI)$, infatti
- $S \subset P$
- le funzioni obiettivo sono identiche

**Difficoltà**
Non c'è più nessuna geometria: i vincoli di interezza sulle variabili distruggono tutte le proprietà matematiche del problema $(PL)$.

### Regione ammissibile
La regione ammissibile di $(PLI)$ è legata a quella di $(PL)$:
$$
S = P \cap \mathbb{Z}^n
$$
Le soluzioni ammissibili del problema di $(PLI)$ sono tutti e soli i punti che, soddisfacendo i vincoli lineari, appartengono al poliedro $P$, ed inoltre hanno coordinate intere.

$S$ è solo **un insieme discreto di punti** contenuti in $P$.

Nessuno dei risultati basilari dimostrati per la Programmazione Lineare è applicabile ai problemi di $(PLI)$. Non sono disponibili condizioni di ottimalità, ma solo la definizione di punto di minimo globale:
$$
c^\top x^* \leq c^\top x \quad \forall x \in S
$$

>[!check] Esempio
>$$
>\begin{cases}
>\max & -x_1 + 2x_2 \\
>& -2x_1 + 2x_2 \leq 3 \\
>& x_1 + 2x_2 \leq 7 \\
>& x_1 + x_2 \leq 6 \\
>& x_1, x_2 \geq 0, \text{ intere}
>\end{cases}
>$$
>![[Problemi di ottimizzazione intera-esempio.svg|center|480]]
>Nel grafico sono evidenziati il poliedro $P$ del rilassato, il punto di ottimo del rilassato lineare $x^*(PL)$ (non intero) e l'ottimo del problema intero $x^* = (1,2)$.
>
>$x^*(PL)$ sta all'intersezione di $-2x_1 + 2x_2 = 3$ e $x_1 + 2x_2 = 7$, cioè $x^*(PL) = \left(\tfrac{4}{3}, \tfrac{17}{6}\right)$ con $z^*_{PL} = \tfrac{13}{3}$, mentre $x^* = (1,2)$ ha $z^*_{PLI} = 3$.
>Essendo un problema di massimo la disuguaglianza è invertita: $z^*_{PLI} \leq z^*_{PL}$.

Un approccio ingenuo sarebbe quello di approssimare l'ottimo del problema di PL con il punto intero più vicino, ma c'è il rischio di:
- uscire dalla regione ammissibile
- perdere l'ottimalità

Cerchiamo quindi delle relazioni tra il problema iniziale e il problema rilassato
### Relazioni tra (PLI) e il suo rilassato lineare (PL)
**Relazioni**
1. $P = \emptyset \Rightarrow S = \emptyset$
   se $(PL)$ è inammissibile, allora $(PLI)$ è inammissibile
2. $z^*_{PL} \leq z^*_{PLI}$
   $z^*_{PL}$ è un **Lower Bound** sul valore ottimo (incognito) del problema $(PLI)$: $L = z^*_{PL} \leq z^*_{PLI}$
   (se ho una regione ammissibile più ampia posso fare di meglio, ottenere un valore minore)
3. $x^*(PL) \in \mathbb{Z}^n \Rightarrow x^*(PL) \in S \Rightarrow x^*(PL) = x^*(PLI)$
   se $x^*(PL)$ ha coordinate intere, allora è soluzione ottima di $(PLI)$

Infatti:
1. conseguenza della proprietà $S \subset P$
2. conseguenza della definizione di ottimo globale per il problema $(PL)$, tenendo conto che $S \subset P$
3. se la soluzione ottima del rilassato lineare è ammissibile per il problema $(PLI)$, allora è anche la soluzione ottima del problema $(PL)$, come conseguenza della proprietà 2.

>[!question] Osservazione
>D'ora in avanti tratteremo solo problemi di minimo, ma nel caso in cui il problema fosse di massimo avremmo un upper bound (le relazioni sarebbe a segno invertito).

%%
### Caso "fortunato"
Se si verifica la condizione 3, per risolvere il problema $(PLI)$ basta risolvere il suo rilassato lineare $(PL)$.

Per il Teorema Fondamentale della PL, la soluzione ottima del problema $(PL)$ è un vertice o punto estremo del poliedro $P$: ciò accade quando il vertice ottimo è un punto a coordinate intere.

Esistono poliedri i cui vertici siano *tutti* punti a componenti intere?

>[!important] Proprietà di interezza
>Sia $P \subset \mathbb{R}^n$ un poliedro. Si dice che il poliedro $P$ gode della **proprietà di interezza** se tutti i vertici di $P$ sono vettori a componenti intere.

>[!important] Totale unimodularità
>Una matrice $A \in \mathbb{Z}^{m \times n}$ è detta **Totalmente Unimodulare** (Totally Unimodular Matrix: **TUM**) se per ogni sua sottomatrice quadrata non singolare $B$ si ha: $|\det(B)| = 1$.
>Quindi se $A$ è TUM, allora $a_{ij} \in \{0, 1, -1\}$ per ogni $i = 1, \dots, m$ e per ogni $j = 1, \dots, n$.

**Proposizione**
Consideriamo il poliedro $P_{fs} = \{x \in \mathbb{R}^n : Ax = b, \ x \geq 0\}$. Se $A$ è TUM e $b \in \mathbb{Z}^m$, il poliedro $P_{fs}$ gode della proprietà di interezza.

#dimostrazione
Ogni sottomatrice $B$ di $A$ formata da $m$ colonne linearmente indipendenti è una base di $A$, e determina la soluzione di base:
$$
\begin{pmatrix} x_B \\ x_N \end{pmatrix} = \begin{pmatrix} B^{-1} b \\ 0 \end{pmatrix}
$$
Ricordando la formula per il calcolo della matrice inversa:
$$
B^{-1} = \frac{B^{adj}}{\det(B)}
$$
è immediato verificare che $B^{-1} \in \mathbb{Z}^{m \times m}$. Quindi, essendo $b \in \mathbb{Z}^m$ per ipotesi, ogni soluzione di base del sistema $Ax = b$ ha componenti intere. In particolare, hanno componenti intere le soluzioni di base ammissibili.

%%
## Algoritmo Branch-and-bound
>[!important] Strategia
>Cerca la soluzione ottima del problema
>$$
>(PLI) \begin{cases} \min & c^\top x \\ & Ax = b \\ & x \geq 0, \ x \in \mathbb{Z}^n \end{cases}
>$$
>effettuando una **esplorazione intelligente** della regione ammissibile $S$ (enumerazione parziale delle soluzioni ammissibili).
>>[!important] Ipotesi
>>- $A \in \mathbb{Z}^{m \times n}$, $b \in \mathbb{Z}^m$, $c \in \mathbb{Z}^n$
>>- $P = \{x \in \mathbb{R}^n : Ax = b, \ x \geq 0\}$ è un poliedro limitato $\Rightarrow |S| < +\infty$

Nel caso peggiore calcoliamo la funzione obiettivo su tutti i punti: in questo modo abbiamo la certezza che l'algoritmo termini (male male).
Cerchiamo un metodo di enumerazione intelligente delle soluzioni per evitare di esplorarle tutte.

**Principi fondamentali**:
- [[#Branching]]
- [[#Bounding]]

### Branching
Decomposizione ([[Algoritmi#Divide et impera|divide et impera]])
>[!important] Strategia
>Suddividere il problema originario in tanti sottoproblemi auspicabilmente più semplici da risolvere.

**Notazione**
Consideriamo una partizione della regione ammissibile $S$:
$$
S = S_1 \cup S_2 \cup \dots \cup S_k, \qquad S_i \cap S_j = \emptyset \quad \forall i,j \in \{1,\dots,k\},\ i \neq j
$$
e definiamo il sottoproblema $i$-esimo
$$
(S_i) \begin{cases} \min c^\top x \\ x \in S_i \end{cases}
$$
e siano $x^*(S_i)$, $z^*(S_i)$, rispettivamente, la soluzione ottima ed il valore ottimo.

>[!question] Osservazione
>La [[Algoritmi#^dividi|partizione]] introdotta consente di scrivere il problema $(PLI)$ come
>$$
>z^*_{PLI} = \min\{c^\top x : x \in S\} = \min\{z^*(S_i) : i \in \{1,\dots,k\}\}
>$$
>dove il $\min$ sui sottoproblemi è la [[Algoritmi#^combina|ricomposizione]] delle soluzioni.
>Affinché l'approccio sia efficiente, dovrebbero verificarsi le due condizioni seguenti:
>- il singolo sottoproblema sia decisamente più facile da risolvere del problema originario;
>- il numero di sottoproblemi non sia troppo grande.
>
>Si tratta di condizioni contrapposte: il singolo sottoproblema è tanto più facile da risolvere quanto più piccola è la sua regione ammissibile, cioè quanto più grande è $k$.
>Il caso limite si ha per $|S_i| = 1$ per ogni $i \in \{1,\dots,k\}$, cioè $k = |S|$, che coincide con l'**enumerazione totale** delle soluzioni ammissibili.

Partizionando inizialmente $S$ in un piccolo numero $k$ di sottoinsiemi si può procedere con la seguente

>[!important] Strategia iterativa
>1. esamina il sottoproblema $(S_i)$
>2. se il sottoproblema $(S_i)$ è sufficientemente facile, risolvilo
>3. altrimenti, separa ulteriormente la regione $S_i$ in parti, ovvero genera due o più sottoproblemi di $(S_i)$

>[!important] Schema algoritmico
>Alla generica iterazione è disponibile una **lista di sottoproblemi non ancora risolti**.
>- Si estrae il sottoproblema candidato corrente $(S_i)$.
>- Se $(S_i)$ può essere risolto, si passa ad esaminare un altro problema candidato; altrimenti, partizionando $S_i$ si generano nuovi sottoproblemi da aggiungere alla lista.
>- Si continua fino all'esaurimento della lista di sottoproblemi da esaminare.
>- Indicando la migliore soluzione ammissibile disponibile ad una certa iterazione come **ottimo corrente**, all'arresto della procedura l'ottimo corrente coinciderà con l'ottimo globale del problema $(PLI)$.
>
>La cardinalità finita della regione $S$ garantisce che questa procedura terminerà in un numero finito di passi.

**Tecniche di branching**
Partizionare la regione ammissibile di un problema (o sottoproblema) di PLI, rispetto ad una variabile opportunamente scelta, detta **variabile di branching**.

#### Separazione binaria
- È una tecnica basata sull'introduzione di **vincoli disgiuntivi**.
- Sia $x_j$ la variabile su cui intendiamo effettuare la separazione.
- Ricordiamo che $x_j$ deve soddisfare i vincoli:
$$
l_j \leq x_j \leq u_j, \quad x_j \in \mathbb{Z}
$$
con $l_j, u_j \in \mathbb{Z}$.

Fissato un valore intero $\alpha \in [l_j, u_j]$, l'insieme $S$ può essere suddiviso in due parti ponendo:
- $S_1 = \{x \in S : x_j \leq \alpha\}$
- $S_2 = \{x \in S : x_j \geq \alpha + 1\}$

I due vincoli introdotti per definire i sottoproblemi sono mutuamente esclusivi, e ciò garantisce che i sottoinsiemi $S_1$ e $S_2$ siano disgiunti $S_{1} \cap S_{2} = \emptyset$.

Si ottiene una partizione dell'insieme $S = \Omega(PLI)$, non del poliedro $P = \Omega(PL)$.
La parte del poliedro $P$ esclusa dalla separazione non contiene alcun punto di $S$, semplicemente perché, per costruzione:
$$
\alpha < x_j < \alpha + 1 \ \Rightarrow \ x_j \notin \mathbb{Z} \qquad \forall x \in P \setminus (P_1 \cup P_2)
$$

Si genera un **albero** in cui ogni nodo ha esattamente due figli (**albero binario**).

![[Programmazione lineare intera-separazione-binaria.svg|center|480]]
Facendo in questo modo mi sono liberato di punti che sicuramente non sono a coordinate intere (la fascia tra $x = 3$ e $x = 4$).
### Bounding
**Obiettivo**
Rendere più veloce ed efficace l'esplorazione della regione ammissibile $S$.

**Strategia (per problemi di minimo)**
L'algoritmo inizializza ed iterativamente aggiorna un **intervallo di incertezza** $[L, U]$ che contiene il valore ottimo incognito del problema:
$$
L \leq z^*_{PLI} \leq U
$$
$L$ è un estremo inferiore, o **lower bound**, mentre $U$ è un estremo superiore o **upper bound** sul valore ottimo che occorre determinare, con $U \in \mathbb{Z}$.

>[!question] Osservazione
>Un criterio di arresto per l'algoritmo è associato alla condizione:
>$$
>U - L < 1
>$$
>che garantisce che $z^*_{PLI} = U$ (per un problema di minimo).

L'ottimo del rilassato fornisce un lower bound, mentre l'upper bound è fornito dal minimo dei valori precedentemente trovato.

**Calcolo dell'upper bound (per problemi di minimo)**
- Nota una soluzione ammissibile $\hat{x} \in S$ si può porre
$$
U = c^\top \hat{x}
$$
perché, per definizione di minimo globale,
$$
z^*_{PLI} \leq c^\top x \quad \forall x \in S.
$$
- Quindi $U$ può essere inizializzato calcolando una qualunque soluzione ammissibile $\hat{x}$ per il problema (memorizzando $\hat{x}$).
- Ogni volta che nel corso delle iterazioni viene calcolata una nuova soluzione ammissibile $x \in S$ per cui
$$
c^\top x < U
$$
si aggiorna $U = c^\top x$ (e si memorizza $\hat{x} := x$).

**Calcolo del lower bound (per problemi di minimo)**
Si calcola un lower bound mediante la risoluzione di un problema rilassato $(R)$ di $(PLI)$.
$$
(R) \begin{cases} \min & g(x) \\ & x \in \Omega(R) \end{cases}
$$
tale che
1. $S \subseteq \Omega(R)$
2. $g(x) \leq c^\top x$ per ogni $x \in S$

Ricordiamo che:
- se $(R)$ è inammissibile lo è anche $(PLI)$
- se $x^*(R)$ è soluzione ottima di $(R)$, allora $g(x^*(R)) \leq z^*_{PLI}$
- se $x^*(R) \in S$ e $g(x) = c^\top x$ allora $x^*(R)$ è soluzione ottima per $(PLI)$

Per capire se un problema è più facile provo a risolvere il problema rilassato nel continuo con l'algoritmo del simplesso:
- $(R)$ dovrebbe essere molto più facile da risolvere rispetto a $(PLI)$
- $(R)$ non dovrebbe discostarsi troppo dal problema originario, in modo che il lower bound $L$ che esso fornisce sia una buona stima di $z^*(PLI)$
Se il simplesso fornisce una soluzione frazionaria allora il problema non è facile da risolvere e procedo a suddividere il sottoproblema.

- Tali obiettivi sono solitamente contrapposti: più semplice è $(R)$, maggiore è il **gap**: $z^*(PLI) - L$.
- Utilizzeremo il rilassamento lineare.
- Una volta calcolato, $L$ non verrà più modificato nel corso dell'algoritmo, lasciando al decremento di $U$ il compito di ridurre l'ampiezza dell'intervallo di incertezza iniziale.
- L'idea del bounding non è utile solo in relazione al problema $(PLI)$, per la determinazione di $[L, U]$ ed il conseguente criterio di arresto: essa risulta di fondamentale importanza anche nell'affrontare i singoli sottoproblemi $(S_i)$ via via generati.

>[!important] Approccio iterativo
>Piuttosto che risolvere il generico sottoproblema $(S_i)$ si risolve un suo rilassato $(R_i)$, accontentandosi di calcolare un lower bound $L_i \leq z^*(S_i)$
>$$
>(S_i) \begin{cases} \min c^\top x \\ x \in P_i \cap \mathbb{Z}^n \end{cases}
>\qquad
>(R_i) \begin{cases} \min c^\top x \\ x \in P_i \end{cases}
>$$
>indicando con
>- $x^*(S_i)$ e $x^*(R_i)$ le soluzioni ottime
>- $z^*(S_i)$ e $z^*(R_i)$ i valori delle funzioni obiettivo all'ottimo
>
>si ha
>$$
>L_i = z^*(R_i) = c^\top x^*(R_i) \leq c^\top x^*(S_i) = z^*(S_i)
>$$

Il lower bound ci dà in criterio di arresto per il sottoproblema, ci dice quando non ha più senso suddividere il sottoproblema.

>[!question] Osservazioni
>- Risolvere $(R_i)$ è sufficiente per stabilire se sia utile separare ulteriormente il sottoproblema $(S_i)$ alla ricerca della sua soluzione ottima
>- Rispetto alla rappresentazione del processo mediante l'albero di Branch-and-bound, qualora un sottoproblema non venga ulteriormente separato, il corrispondente nodo diventa un nodo foglia (si parla di **chiusura** o **pruning** del sottoproblema)

**Criteri di branching/pruning di $(R_i)$**
1. $P_i = \emptyset$ - **pruning**
   Se $(R_i)$ è inammissibile allora $(S_i)$ è inammissibile;
   
2. $L_i \geq U$ - **pruning**
   Non è utile proseguire nella risoluzione di $(S_i)$, infatti $$z^*_{PLI} \leq U \leq L_i \leq z^*(S_i)$$Il lower bound del problema $i$esimo $L_i$ è peggiore dell'upper bound $U$, non ha senso continuare a decomporre;
   
3. $L_i < U \ \wedge \ x^*(R_i) \in S_i$ - **pruning**
   Il sottoproblema $(S_i)$ è risolto (e si aggiorna l'ottimo corrente).
   Ho risolto il rilassato, ha coordinate intere nella soluzione e ha valore obiettivo minore della corrente (**condizione di aggiornamento dell'ottimo corrente**).
   Il sottoproblema è risolto, posso eliminarlo;
   
4. $L_i < U \ \wedge \ x^*(R_i) \notin S_i$ - **branching**
   La soluzione del rilassato ha qualche componente frazionaria e inoltre e potrei andare meglio ($L_i < U$);
   Si procede a separare $(S_i)$.

### Schema dell'algoritmo Branch-and-bound
1. **Inizializzazione**
$(S_0) := (S)$, $Q = \{(S_0)\}$; inizializza $\hat{x}$ e $U$.
2. **Test di Arresto 1**
Se $Q = \emptyset \to$ STOP: $z^*(PLI) = U$, $x^*(PLI) = \hat{x}$.
3. **Scelta del sottoproblema candidato**
Estrai un problema $(S_i)$ da $Q$; $Q := Q \setminus \{(S_i)\}$
4. **Calcolo del Lower Bound**
Risolvi un rilassato $(R_i)$ di $(S_i)$: siano $x^*(R_i)$ la soluzione ottima e $L_i = c^\top x^*(R_i)$ il valore ottimo. Se $i = 0$, poni $L := L_0$
5. **Test di chiusura del sottoproblema**
	- Se $P_i = \emptyset \Rightarrow$ chiudi $(S_i) \to$ Vai a 2
	- Se $L_i \geq U \Rightarrow$ chiudi $(S_i) \to$ Vai a 2
	- Se $x^*(R_i) \in S_i \Rightarrow$
		- chiudi $(S_i)$ e aggiorna l'ottimo corrente: $U := L_i$, $\hat{x} := x^*(R_i)$
		- **Test di Arresto 2**: se $U - L < 1 \to$ STOP: $z^*(PLI) = U$, $x^*(PLI) = \hat{x}$ (non posso più migliorare la $U$)
		- Vai a 2
6. **Separazione**
Separa $(S_i)$ in sottoproblemi e inseriscili in $Q \to$ Vai a 3.

#### Albero di Branch-and-bound
L'esecuzione può essere visualizzata mediante un **albero**, in cui il nodo radice rappresenta il problema $(S_0) = (S)$ ed ogni altro nodo $i$ corrisponde ad un sottoproblema $(S_i)$.
- Ad ogni nodo $i$ è associato il peso $L_i$, che è il lower bound sul valore ottimo del problema corrispondente
- Il processo di separazione di un nodo $i$ dà luogo alla generazione di due nodi discendenti, legati al nodo padre da rami lungo i quali sono annotati i vincoli aggiuntivi che hanno determinato la partizione della regione ammissibile di $(S_i)$
- Per definizione di separazione, $L_i$ è un lower bound non solo su $z^*(S_i)$, ma anche sui valori ottimi di ciascuno dei discendenti del nodo $i$

#### Inizializzazione
- Inizializzare $U$ equivale a calcolare un estremo destro dell'intervallo di incertezza iniziale (l'estremo sinistro $L = L_0$ verrà calcolato al passo 4).
  %% rivedi dopo %%
  Tipicamente si usa un'**euristica** per trovare una soluzione ammissibile iniziale, il cui valore fornisce l'upper bound $U$ già in fase di inizializzazione: più $U$ è piccolo (vicino all'ottimo), più sottoproblemi vengono chiusi dal test $L_i \geq U$, quindi l'albero viene potato molto fin dall'inizio. Se non disponiamo di ulteriori ipotesi sull'upper bound inizializziamo $U = + \infty$
- Disporre al più presto di un valore finito (e possibilmente piccolo) dell'ottimo corrente è utile ai fini dell'efficienza dell'algoritmo
- $U$ è generalmente inizializzato chiamando un **algoritmo euristico** per calcolare una soluzione ammissibile $\hat{x} \in S$, e ponendo $U = c^\top \hat{x}$
- Se non è disponibile un'euristica, si pone $U = +\infty$ e $\hat{x}$ rimane indefinito, fino a quando l'algoritmo riuscirà ad ottenere la prima soluzione ammissibile del problema

#### Scelta del problema candidato
- I criteri di scelta del sottoproblema candidato corrispondono a diverse modalità di visita dell'albero di Branch-and-bound
- Le due tecniche più usate sono: la **strategia LIFO** e la **visita per priorità**
- La strategia LIFO consiste nello scegliere come problema candidato da affrontare l'ultimo sottoproblema generato, ossia esplorare l'albero **in profondità**; in questo modo tipicamente i sottoproblemi diventano più semplici e velocizziamo la fase di determinazione dell'ottimo corrente
- La strategia LIFO consente di ottenere al più presto una soluzione ammissibile del problema
- La tecnica basata sulla scelta del sottoproblema con massima priorità consente un attraversamento più intelligente dell'albero

#### Indeterminazioni
L'algoritmo più classico si ottiene operando le seguenti scelte:
- rilassamento lineare
- separazione binaria
- visita dell'albero in profondità

Restano solo da specificare alcuni dettagli relativi alla separazione: la scelta della **variabile di branching** e del valore $\alpha$.

>[!important] Scelta di $\alpha$
>- Consideriamo il sottoproblema $(S_i)$ che deve essere separato e sia $x^*(R_i)$ la soluzione ottima del suo rilassato lineare
>- Certamente $x^*(R_i) \notin \mathbb{Z}^n$ (se sto cercando di dividere il problema vuol dire che il valore ottenuto non è soluzione ammissibile del problema intero, quindi $x^*_j(R_i)$ è frazionario)
>- Scelta una componente $j$ non intera, la variabile di branching sarà $x_j$ e si porrà $\alpha = \lfloor x^*_j(R_i) \rfloor$
>- I vincoli disgiuntivi da aggiungere a quelli di $(S_i)$ per definire i suoi discendenti saranno, perciò:
>$$
>x_j \leq \lfloor x^*_j(R_i) \rfloor \qquad x_j \geq \lceil x^*_j(R_i) \rceil
>$$

![[Programmazione lineare intera-BB-albero.svg|center|420]]

### Esempio
$$
\begin{cases}
\min & x_1 - 2x_2 \\
& -2x_1 + 2x_2 \leq 3 \\
& x_1 + 2x_2 \leq 7 \\
& x_1 + x_2 \leq 6 \\
& x_1, x_2 \geq 0, \text{ intere}
\end{cases}
$$

**Nodo $S_0$** — $Q = \{(S_0)\}$, $U = +\infty$
Poniamo $U = +\infty$, estraiamo $(S_0)$ dalla lista ($Q = \emptyset$) e risolviamo il suo rilassato lineare $(R_0)$.
$x^*(R_0) = (4/3, 17/6)^\top$, quindi $L := L_0 = -13/3$.
$x^*(R_0) \notin S$, scegliamo $x_1$ come variabile di branching: $x_1 \leq 1$ genera $(S_1)$, $x_1 \geq 2$ genera $(S_2)$.

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo1-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo1-albero.svg]]

**Nodo $S_2$** — $Q = \{(S_1), (S_2)\}$, $U = +\infty$, $L = -13/3$
Estraiamo $(S_2)$ dalla lista e risolviamo il suo rilassato $(R_2)$: $x^*(R_2) = (2, 5/2)^\top$, $L_2 = -3$.
$x^*(R_2) \notin S$, scegliamo $x_2$ come variabile di branching: $x_2 \leq 2$ genera $(S_3)$, $x_2 \geq 3$ genera $(S_4)$.

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo2-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo2-albero.svg]]

**Nodo $S_4$** — $Q = \{(S_1), (S_3), (S_4)\}$, $U = +\infty$, $L = -13/3$
Estraiamo $(S_4)$ e risolviamo il suo rilassato $(R_4)$. Osserviamo che $P_4 = \emptyset$, pertanto $(S_4)$ può essere chiuso.
![[Programmazione lineare intera-BB-esempio-passo3-albero.svg|center|667]]

**Nodo $S_3$** — $Q = \{(S_1), (S_3)\}$, $U = +\infty$, $L = -13/3$
Estraiamo $(S_3)$ e risolviamo il suo rilassato $(R_3)$: $x^*(R_3) = (2, 2)^\top \in S$, quindi $(S_3)$ può essere chiuso.
Inoltre, poiché $c^\top x^*(R_3) = -2 < U$ si può aggiornare l'ottimo corrente:
$$
U = -2 \qquad \hat{x} = (2, 2)^\top
$$

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo4-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo4-albero.svg]]

**Nodo $S_1$** — $Q = \{(S_1)\}$, $U = -2$, $\hat{x} = (2,2)^\top$, $L = -13/3$
Estraiamo $(S_1)$ e risolviamo il suo rilassato $(R_1)$: $x^*(R_1) = (1, 5/2)^\top$, $L_1 = -4$.
$x^*(R_1) \notin S$, scegliamo $x_2$ come variabile di branching: $x_2 \leq 2$ genera $(S_5)$, $x_2 \geq 3$ genera $(S_6)$.

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo5-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo5-albero.svg]]

**Nodo $S_6$** — $Q = \{(S_5), (S_6)\}$, $U = -2$, $\hat{x} = (2,2)^\top$, $L = -13/3$
Estraiamo $(S_6)$ e risolviamo il suo rilassato $(R_6)$. Osserviamo che $P_6 = \emptyset$, pertanto $(S_6)$ può essere chiuso.
![[Programmazione lineare intera-BB-esempio-passo6-albero.svg|center|544]]

**Nodo $S_5$** — $Q = \{(S_5)\}$, $U = -2$, $\hat{x} = (2,2)^\top$, $L = -13/3$
Estraiamo $(S_5)$ e risolviamo il suo rilassato $(R_5)$: $x^*(R_5) = (1/2, 2)^\top$, $L_5 = -7/2$.
$x^*(R_5) \notin S$, scegliamo $x_1$ come variabile di branching: $x_1 \leq 0$ genera $(S_7)$, $x_1 \geq 1$ genera $(S_8)$.

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo7-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo7-albero.svg]]

**Nodo $S_8$** — $Q = \{(S_7), (S_8)\}$, $U = -2$, $\hat{x} = (2,2)^\top$, $L = -13/3$
Estraiamo $(S_8)$ e risolviamo il suo rilassato $(R_8)$: $x^*(R_8) = (1, 2)^\top \in S$, quindi $(S_8)$ può essere chiuso.
Inoltre, poiché $c^\top x^*(R_8) = -3 < U$ si può aggiornare l'ottimo corrente:
$$
U = -3 \qquad \hat{x} = (1, 2)^\top
$$

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo8-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo8-albero.svg]]

La $x_{1}$ è fissata ad un valore intero, non può essere ulteriormente vincolata. 

**Nodo $S_7$** — $Q = \{(S_7)\}$, $U = -3$, $\hat{x} = (1,2)^\top$, $L = -13/3$
Estraiamo $(S_7)$ e risolviamo il suo rilassato $(R_7)$: $x^*(R_7) = (0, 3/2)^\top \notin S$, ma $L_7 = -3 \geq U$, quindi $(S_7)$ può essere chiuso. Essendo vuota la lista dei sottoproblemi, l'algoritmo termina. La soluzione ottima è
$$
x^*(PLI) = \hat{x} = (1, 2)^\top \qquad z^*(PLI) = U = -3
$$

>[!multi-column]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo9-regione.svg]]
>
>>[!blank]
>>![[Programmazione lineare intera-BB-esempio-passo9-albero.svg]]

La variabile $x_{1}$ è fissata dai vincoli di segno del problema iniziale e dai vincoli di branching $x_{1} \leq 0 \wedge x_{1} \geq 0 \implies x_{1} = 0$ 

![[Programmazione lineare intera-BB-esempio-finale.svg|center|480]]
L'algoritmo ha completato l'esecuzione dopo aver risolto **9 problemi di programmazione lineare** ($R_0, \dots, R_8$).

>[!question] Osservazioni
>- L'esempio usa le scelte classiche viste sopra: rilassamento lineare, separazione binaria, visita in profondità (LIFO), e nessuna euristica iniziale ($U = +\infty$).
>- Dopo l'aggiornamento con $(S_8)$ il test di arresto 2 non scatta: $U - L = -3 + 13/3 = 4/3 \geq 1$. Per questo serve risolvere anche $(R_7)$.

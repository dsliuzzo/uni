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

Questo però non basta a garantire un unico ciclo, perché la soluzione potrebbe spezzarsi in più cicli disgiunti (**sottocicli**). Il terzo gruppo di vincoli li elimina: per ogni sottoinsieme proprio di nodi $S$, gli archi scelti con entrambi gli estremi in $S$ sono al massimo $|S|-1$, quindi non possono chiudere un ciclo dentro $S$. Qualsiasi sotto insieme di $|S|$ nodi (escluso l'insieme composto da un solo nodo) non posso avere più di $|S|-1$ archi.



---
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
>Notazione:
>- $P = \Omega(PL)$ è la regione ammissibile
>- $x^*(PL)$ è la soluzione ottima di $(PL)$
>- $z^*_{PL} = c^\top x^*(PL)$ è il valore ottimo di $(PL)$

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
I vincoli di interezza sulle variabili distruggono tutte le proprietà matematiche del problema $(PL)$.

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
>Nel grafico (slide 34) sono evidenziati il poliedro $P$ del rilassato, il punto di ottimo del rilassato lineare $x^*(PL)$ (non intero) e l'ottimo del problema intero $x^* = (1,2)$.
>
>>[!attention] AGGIUNTA
>>Le coordinate non sono scritte sulle slide, le ricavo io: $x^*(PL)$ sta all'intersezione di $-2x_1 + 2x_2 = 3$ e $x_1 + 2x_2 = 7$, cioè $x^*(PL) = \left(\tfrac{4}{3}, \tfrac{17}{6}\right)$ con $z^*_{PL} = \tfrac{13}{3}$, mentre $x^* = (1,2)$ ha $z^*_{PLI} = 3$. Essendo un problema di massimo la disuguaglianza è invertita: $z^*_{PLI} \leq z^*_{PL}$.

### Relazioni tra (PLI) e il suo rilassato lineare (PL)
**Relazioni**
1. $P = \emptyset \Rightarrow S = \emptyset$
2. $z^*_{PL} \leq z^*_{PLI}$
3. $x^*(PL) \in \mathbb{Z}^n \Rightarrow x^*(PL) \in S \Rightarrow x^*(PL) = x^*(PLI)$

Infatti:
1. conseguenza della proprietà $S \subset P$
2. conseguenza della definizione di ottimo globale per il problema $(PL)$, tenendo conto che $S \subset P$
3. se la soluzione ottima del rilassato lineare è ammissibile per il problema $(PLI)$, allora è anche la soluzione ottima del problema $(PL)$, come conseguenza della proprietà 2.

Risolvere il rilassato lineare fornisce informazioni sul problema di $(PLI)$:
1. se $(PL)$ è inammissibile, allora $(PLI)$ è inammissibile
2. $z^*_{PL}$ è un **Lower Bound** sul valore ottimo (incognito) del problema $(PLI)$: $L = z^*_{PL} \leq z^*_{PLI}$
3. se $x^*(PL)$ ha coordinate intere, allora è soluzione ottima di $(PLI)$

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

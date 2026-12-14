#appunti #telecomunicazioni 
Raccolta dei protocolli studiati, organizzati per livello ISO/OSI. La teoria generale di ogni livello resta nei rispettivi file ([[Modello ISO OSI]], [[Modello TCP IP]]).

>[!question] Approfondimento — RFC e IETF
>Un **RFC** (*Request For Comments*) è un documento di standardizzazione che descrive come sono definiti e implementati i protocolli di Internet; ogni RFC ha un numero (RFC 793 per il TCP, RFC 768 per l'UDP). La redazione degli RFC e la standardizzazione dei protocolli connessi a Internet è svolta dall'**IETF** (*Internet Engineering Task Force*, `www.ietf.org`), l'ente che si occupa della standardizzazione di qualunque protocollo associabile a Internet.
>
>Il percorso di standardizzazione è: si presenta all'IETF un documento (*draft*) che spiega il protocollo; il draft viene valutato e portato in discussione (grandi aziende e gruppi universitari) e, se va bene, diventa un RFC. Gli RFC di uso comune diventano **STD** (standard):
>$$
>\text{draft} \;\to\; \text{RFC} \;\to\; \text{STD}
>$$

# Metriche di valutazione dei protocolli
## Ritardi
Per la valutazione dei protocolli è necessario definire i ritardi:
- **tempo di trasmissione**$$T (\text{sec}) = \frac{L(\text{bit})}{V_T (\text{bit/sec})}$$ funzione della lunghezza del frame $L$ e capacità del mezzo trasmissivo $V_T$
- **tempo di propagazione**$$\tau (\text{sec})= \frac{d(\text{m})}{V_p (\text{m/sec})}$$funzione della lunghezza del canale $d$ e velocità della propagazione nel mezzo $V_p$ (es. wireless approssimiamo $V_p$ alla velocità della luce)
- **tempo di elaborazione**
  dipende dall'hardware della scheda di rete$$T_E$$
- **tempo di accodamento**
   [[Reti di telecomunicazioni#ritardo di accodamento]]

Inoltre faremo uso del **diagramma di timing** che rappresenta su due linee del tempo i due sistemi:
![[Reti di telecomunicazioni-1791451492256.webp|center|662]]

## Efficienza
Valutiamo l'**efficienza** di un protocollo come:
$$
E = \frac{T}{T_{tot}} \in [0,1]
$$
dove $T$ è il ritardo di trasmissione e il tempo totale $T_{tot}$ contiene sia i tempi necessario che i tempi morti.

Per confrontare l'efficienza dei protocolli possiamo quindi fare uso di distribuzioni di probabilità e formule molto più complesse, in quanto le variabili da confrontare sono numerose (*es.* grandezza della sliding window)
![[Modello ISO OSI-1791558085067.webp|center|513]]

## Throughput
Il **throughput** $S$ è la quantità di dati *utili* consegnati con successo nell'unità di tempo (bit/s), cioè esclude intestazioni, collisioni e ritrasmissioni:
$$
S = \frac{L(\text{bit utili})}{T_{tot}} = E \cdot V_T
$$
Quindi è la velocità effettiva del collegamento, sempre $\le V_T$, e coincide con $V_T$ solo se l'efficienza è $E=1$. Spesso lo si usa **normalizzato** rispetto alla capacità ($S/V_T = E \in [0,1]$), come nei protocolli ad accesso casuale e nel TCP.

# Livello collegamento (livello 2)
Equivalente TCP/IP: [[Modello TCP IP#Livello di accesso alla rete (livello 1)|livello di accesso alla rete]]
Teoria del livello: [[Modello ISO OSI#Livello collegamento (livello 2)]]

## Framing
Teoria sul framing e sui delimitatori di trama: [[Modello ISO OSI#Framing]]

### BSC
>[!protocollo] BSC
>Utilizza una serie di pattern di sincronizzazione SYN, in modo da capire la frequenza con cui vengono inviati i bit. Poi utilizza una sequenza speciale start of header SOH e un'altra sequenza speciale per segnalare l'inizio dei dati STX. Un'altra sequenza speciale indica la fine dei dati ETX.
>![[Reti di telecomunicazioni-1790866272935.webp|center|400]]


>[!important] DLE
>Se nei dati compare per caso un byte uguale a un carattere di controllo, il ricevitore crederebbe che la trama sia finita. Per evitarlo si usa il carattere DLE (Data Link Escape), con la tecnica del character stuffing:
>- i delimitatori diventano coppie `DLE STX` apre i dati, `DLE ETX` li chiude;
>- se nei dati compare un DLE, il trasmettitore lo raddoppia (`DLE DLE`); il ricevitore, quando vede due DLE consecutivi, ne elimina uno e tratta l'altro come dato.
>
>Così un carattere di controllo è valido solo se preceduto da un DLE singolo.
## Controllo del flusso e ritrasmissione (tecniche ARQ)
È necessario regolamentare il flusso dei frame che deve essere inviato, evitando di sovraccaricare la scheda del ricevente.
Teoria su ARQ, FEC, CRC e parità: [[Modello ISO OSI#Controllo degli errori]]

### Stop and wait
>[!multi-column]
>
>>[!protocollo] Trasmettitore
>>Prepara il frame in un tempo pari al ritardo di trasmissione, invia il frame, ne mantiene una copia in un buffer e avvia un timer. Solo nel momento in cui riceve il riscontro (`ACK`) invia il frame successivo. Se il riscontro non arriva entro lo scadere del timer oppure arriva un riscontro negativo, può rinviare la copia del frame precedente. 
>
>>[!protocollo] Ricevitore
>>Mantiene un bit utile a tracciare il **numero di sequenza** (i frame arrivati hanno un numero di sequenza che si alterna tra 0 e 1). Alla ricezione del frame invia un `ACK` al trasmettitore e aggiorna il numero di sequenza.

![[Reti di telecomunicazioni-1791456564669.webp|741]]

Inizialmente il riscontro potevano essere:
- positivo
  se arriva posso andare avanti e rimuovere il frame precedente
- negativo
  quel pacchetto è arrivato corrotto e va rimandato
>[!bug] Il problema principale è se viene perso il riscontro
>Questo problema viene risolto tramite l'implementazione di un timer associato ad ogni frame inviato, che può essere avviato nel momento in cui la sorgente inizia l'elaborazione del frame o dal momento in cui viene immesso nella rete.

![[Reti di telecomunicazioni-1791456808592.webp|659]]

#### Tempo di time out
È fondamentale scegliere bene il tempo necessario al timer prima di rinviare il frame, in quanto, se è un tempo troppo breve, rischiamo di effettuare troppo ritrasmissioni innecessarie; se invece è troppo lungo, la comunicazione è più lenta.
Possiamo definire il tempo di attesa in modo corretto tramite la seguente disuguaglianza
$$t_{out} \geq 2 \tau + 2 T_{e} + T_r$$
#### Numero di sequenza
>[!important] Numero di sequenza
>Anche nello Stop-and-Wait, dove si trasmette e si riceve un solo frame alla volta, è necessario un numero di sequenza, anche di un solo bit. Se l'ACK va perso o arriva in ritardo, allo scadere del timer il mittente ritrasmette il frame, ma il ricevitore non è in grado di stabilire se si tratti di un duplicato del frame precedente o di un nuovo frame. Associando un bit a ogni frame, il ricevitore si aspetta un'alternanza dei valori (0, 1, 0, 1, …): se riceve due volte lo stesso bit, capisce che si tratta di una ritrasmissione e scarta il duplicato, reinviando l'ACK.

![[Reti di telecomunicazioni-1791457573851.webp|683]]


#### CRC
In ogni frame c'è un [[Modello ISO OSI#Controllo degli errori|CRC]], codice generato applicando una funzione su header e payload che caratterizza il pattern di bit cercando di verificarne l'integrità.

#### Efficienza (stop & wait)
Riprendendo l'efficienza
$$
E = \frac{T}{T_{tot}} \in [0,1]
$$
>[!multi-column]
>
>>[!blank]
>>in questo protocollo possiamo considerare $T_{tot}$ come:
>$$T_{tot} = \underbrace{T+\tau+T_E}_{\text{frame}} + \underbrace{T_r + \tau + T_E}_{ACK} = T+T_r + 2 \tau + 2 T_E$$
>dove $T$ ritardo di trasmissione (sorgente impiega $T$ per immettere il pacchetto sul canale), $T_{E}$ tempo di elaborazione dell'ACK, $\tau$ ritardo di propagazione e $T_r$ tempo del riscontro (il destinatario impiega $T_r$ per immettere il pacchetto nel canale).
>
>>[!blank]
>>![[Modello ISO OSI-1791736998136.webp]]


Possiamo quindi riscrivere l'efficienza come
$$
E = \frac{T}{T+T_r + 2 \tau + 2 T_E} = \frac{1}{1+\frac{T_r}{T}+2 \frac{\tau}{T} + 2 \frac{T_E}{T}}
$$
Per valutare correttamente l'efficienza dobbiamo tenere in considerazione la possibilità che il frame debba essere ritrasmesso anche più di una volta, ma questa è una variabile aleatoria, di conseguenza estendiamo il concetto di efficienza aggiungendo il [[2. Variabili aleatorie#Valore atteso|valore atteso]] $E[n_t]$ per misurare il numero medio di trasmissioni necessarie ad avere il primo successo, che può essere approssimato ad una [[Modelli matematici#Prove di Bernoulli (binomiale - geometrico)|geometrica]]:
$$
E[n_t] = \frac{1}{1-p}
$$
dove $p$ è la probabilità di errore di frame (cioè che il frame arrivi alterato al ricevitore).
La formula dell'efficienza diventa quindi
$$
E = \frac{T}{E[n_t] \cdot T_{tot}} = \frac{T}{\frac{1}{1-p} \cdot T_{tot}} = \frac{1}{\frac{1}{1-p} \left(1+\frac{T_r}{T}+2 \frac{\tau}{T} + 2 \frac{T_E}{T}\right)}
$$
Ipotizziamo l'esistenza di un canale non rumoroso, se la probabilità di errore è nullo $p = 0$ e sapendo che in generale $2 \frac{T_r}{T} + \frac{T_E}{T}$ sono trascurabili rispetto al resto dei termini:
$$
E = \frac{1-p}{1+2a} \hspace{8ex} a = \frac{\tau}{T} > 0
$$
dove $a$ rapporto tra la propagazione e la trasmissione, caratteristica del canale.

Il denominatore è maggiore di 1, nella migliore delle ipotesi $p\to 0$, ne concludiamo che con questo tipo di protocolli non possiamo avere una alta efficienza.

>[!question] Perché una geometrica
>Definiamo il BER (bit error rate) a cui diamo un valore medio, ma noi lavoriamo su frame (insiemi di bit).
>Per ipotesi semplificativa (che è effettivamente vero per alcuni tipi di canali) ipotizziamo che la probabilità di errore del singolo bit sia indipendente dai precedenti.
>Ne consegue che per modellare la probabilità di errore del frame>$$P_f = 1-\underbrace{(1-p)^{L_f}}_{\begin{array}{c}\text{probabilità} \\ \text{di frame} \\ \text{senza errori}\end{array}}$$
>dove $L_f$ lunghezza del frame (in numero di bit).
>È come se avessimo$$\underbrace{(1-p) \cdot \dots \cdot (1-p)}_{L_f \text{ volte}}$$
>eventi congiunti -> prodotto di probabilità
>quindi il complemento a 1 è la probabilità di avere un errore.
>
>Chiamiamo $a_i$ (PDF) la probabilità di successo della trama dell'$i$esimo tentativo.
>La probabilità di successo all'$i$esimo tentativo sono [[Modelli matematici#Prove di Bernoulli (binomiale - geometrico)|prove di Bernoulli]], quindi la distribuzione di probabilità è una binomiale$$a_i = p_f^{i-1}(1-p_f)$$
>che rappresenta la probabilità che io abbia $i-1$ errati ($p_f$) e 1 con successo ($1-p_f$)
>Chiamiamo la grandezza $\overline{N}_s$ numero medio (nel discreto) di frame inviati con successo$$\overline{N}_s = \sum_{i=1}^{+\infty} i a_i = \sum_{i=1}^{+\infty} i p_f^{i-1}(1-p_f)$$
>dove $a_i$ è la funzione densità.
>Questa non è altro che la derivata di una serie geometrica.
>Essendo che la serie geometrica converge$$\sum_{i=1}^{+\infty} p^i = \frac{1}{1-p}$$
>Possiamo trovare la sua derivata
>$$
>\displaylines{
>\frac{d}{dp} \left( \sum_{i=1}^{+\infty} p^i \right) = \sum_{i=1}^{+\infty} i p^{i-1} \\
>\frac{d}{dp} \left( \frac{1}{1-p} \right) = \frac{1}{(1-p)^2} \\
>\implies \sum_{i=1}^{+\infty} i p^{i-1} = \frac{1}{(1-p)^2}
>}
>$$
>Tornando alla media possiamo descriverla come:$$\overline{N}_s = (1-p_f) \cdot \frac{1}{(1-p_f)^2} = \frac{1}{1-p_f}$$

### Go back N
Protocollo [[Modello ISO OSI#Controllo degli errori|ARQ]]
Funzionamento simile allo [[#Stop and wait]] ma con $n$ frame.
>[!multi-column]
>
>>[!protocollo] Trasmettitore
>>Invia una finestra di $n$ frame in sequenza, avvia un timer per ciascun frame e poi attende gli ACK. Nel caso in cui non riceve il riscontro e il timer associato ad un frame $i$ termina ritrasmetterà il frame $i$ e tutti i successivi (effetto a cascata), anche se avesse ricevuto l'ACK del frame $i+1$ o successivi, che risulteranno quindi persi
>
>>[!protocollo] Ricevitore
>>Mantiene le informazioni dell'ultimo frame ricevuto. Dato il funzionamento di questo protocollo il ricevitore può essere molto semplice. Il numero di sequenza mantenuto verrà confrontato con il numero di sequenza di quello ricevuto: se il numero ricevuto è maggiore del corrente non ci sono buchi ed è il successivo, se invece è minore ignora ciò che ha

![[Reti di telecomunicazioni-1791462631656.webp]]

#### Sliding window
Il go back N è un protocollo che fa uso di **sliding window**
>[!important] Sliding window
>La **sliding window** è una tecnica che prevede l'utilizzo di un intervallo di pacchetti che il mittente può inviare senza aspettare l’ACK, e che il ricevente è disposto ad accettare.
#### Numero di sequenza
Il **numero di sequenza** diventa ora cruciale per capire quale frame è stato ricevuto: vengono usati $m$ bit per enumerare i frame (*es.* con una finestra di $n = 4$ sono necessari almeno $m=2$ bit per enumerare i frame).

>[!bug] Numero di bit necessari alla enumerazione dei frame
>Nel Go-Back-N, se tutti i frame della finestra (ad esempio 0, 1, 2, 3) arrivano correttamente al ricevitore ma tutti gli ACK vanno persi, i timer del mittente scadono e l'intera finestra viene ritrasmessa. Se la numerazione usasse solo i numeri da 0 a 3 (m = 2 bit), il ricevitore, che si aspetta il frame successivo, il quale ripartirebbe da 0, non potrebbe distinguere una ritrasmissione dal frame nuovo. Per evitare l'ambiguità, il numero di bit m usati per la numerazione deve soddisfare$$2^m > n$$
>dove $n$ è la dimensione della finestra di trasmissione. In questo modo il numero di sequenza atteso non coincide mai con quello del primo frame ritrasmesso. Nell'esempio, con $n = 4$ servono $m = 3$ bit (numeri da 0 a 7): dopo aver ricevuto i frame 0-3 il ricevitore si aspetta il 4, ma riceve di nuovo lo 0, quindi capisce che è una ritrasmissione e lo scarta, reinviando l'ACK.

La scelta della lunghezza $n$ della finestra di tolleranza deve essere tale che prima di finire l'invio del primo treno arrivi il primo riscontro.
#### Efficienza (go back N)
Nel caso migliore il tempo necessario a trasmettere tutti i frame nella finestra è esattamente
$$
n \cdot T
$$
Ma questa è un grossa approssimazione.
Indicando con $n_r$ il numeri di **ritrasmissioni** (non di trasmissioni come nello stop & wait) indichiamo il tempo totale con
$$
T_{tot} = T + n_r(T+t_{out})
$$
Partendo da questa considerazione e sfruttando la linearità dell'operatore valore atteso, possiamo calcolare l'efficienza come
$$
E = \frac{T}{E[T_{tot}]} = \frac{T}{E[T + n_r(T+t_{out})]} = \frac{T}{E[T] + E[n_r(T+t_{out})]}
$$
essendo $T$ non dipendente da nessuna variabile aleatoria $E[T] = T$. Solo $n_r$ è una variabile aleatoria
$$
E = \frac{T}{T+E[n_r](T+t_{out})}
$$
Il valore atteso del numero di ritrasmissioni è pari al valore atteso del numero di trasmissioni a cui sottraiamo la prima trasmissione
$$
E[n_t] = \frac{1}{1-p} \implies E[n_r] = E[n_t] -1 = \frac{1}{1-p} - 1 = \frac{p}{1-p}
$$
Ne concludiamo che
$$
E = \frac{T}{T+ \frac{p}{1-p}(T+t_{out})} = \frac{1-p}{1+ p \frac{t_{out}}{T}}
$$
Il tempo di time out minimo è rappresentato da
$$
t_{out} = 2 \tau + 2 T_{E} + T_R
$$
dove $T_E$ tempo di elaborazione e $T_R$ tempo del riscontro.
Possiamo quindi espandere la formula dell'efficienza
$$
E = \frac{1-p}{1+p\left( \frac{2 \tau + 2 T_E + T_R}{T} \right)} = \frac{1-p}{1+p\left( \frac{2\tau}{T} + \frac{2T_E}{T} + \frac{T_R}{T} \right)}
$$
anche in questo caso possiamo trascurare tempo di elaborazione e tempo di riscontro ottenendo
$$
\frac{1-p}{1+2 a p}
$$
con $a = \frac{\tau}{T}$

Ipotizzando di avere un canale con rumore nullo $p \to 0$ abbiamo un effetto di riduzione sia a numeratore che denominatore e di conseguenza, su piano teorico, possiamo raggiungere efficienza di canale unitaria


### Selective repeat
Protocollo [[Modello ISO OSI#Controllo degli errori|ARQ]]
Funzionamento simile al [[#Go back N]], ma permette di avere una sequenza non ordinata, entro certi limiti

>[!multi-column]
>
>>[!protocollo] Trasmettitore
>>Il trasmettitore utilizza una **sliding window**. Se non riceve ACK o NACK di un determinato frame e questo raggiunge il limite inferiore della finestra questa si blocca.
>
>>[!protocollo] Ricevitore
>>In caso di frame perso invia una `NACK` (negative acknowledgement) che segnala solo il frame perso, ma mantiene i frame successivi. Questo porta ad una maggiore complessità del ricevitore, che deve mantenere le informazioni di più frame per capire dove sono i buchi ed immagazzinare i successivi. Verrà dedicata della bufferizzazione ai frame persi. Ovviamente i frame fuori ordine che vengono accettati sono limitati

![[Modello ISO OSI-1791557561385.webp|center|744]]



## HDLC
>[!protocollo] HDLC
>HDLC (High-level Data Link Communications) è uno standard ISO derivato da SDLC, il protocollo proprietario IBM per reti SNA. Può operare in modi diversi, half-duplex o full-duplex, sbilanciato (master-slave) o bilanciato (peer-to-peer), con vari meccanismi di controllo di errore e di flusso.

Utilizza come delimitatore di inizio e fine la sequenza di bit `01111110`. Per evitare che si ripresenti all'interno del payload utilizziamo la tecnica del **bit stuffing**.
### Modalità di funzionamento

|                  | **NRM**               | **ARM**               | **ABM**   |
| ---------------- | --------------------- | --------------------- | --------- |
| **Station type** | Primaria e secondaria | Primaria e secondaria | Combinati |
| **Initiator**    | Primaria              | Entrambi              | Entrambi  |


- **Normal response mode** (NRM)
  Una stazione primaria è collegata a una o più stazioni secondarie tipicamente in modalità half-duplex. Solo la stazione primaria può inviare i comandi e le stazioni secondarie trasmettono solo a seguito di un permesso (**polling**) esplicito inviato dalla stazione primaria.

- **Asynchronous response mode** (ARM)
  Anche in questo caso come nel NRM il colloquio è di tipo sbilanciato, ma la stazione secondaria ha la possibilità di iniziare una trasmissione senza il permesso esplicito della stazione primaria iniziando così un colloquio full-duplex (poco usata).

- **Asynchronous balanced mode** (ABM)
  Fornisce una modalità di funzionamento bilanciato su configurazioni punto-punto tra stazioni “combinate” che possono, in modalità full-duplex, inviare informazioni in modo indipendente ed asincrono.
  È l'unico modo di funzionamento conforme con lo stack ISO OSI.

### Formato della trama
![[Modello ISO OSI-1791562216870.webp|center|812]]
#### Flag (F)
![[Modello ISO OSI-1791568865830.webp|center|600]]
Tipicamente (se il frame non ha una lunghezza predefinita) è presente sia all'inizio che alla fine del frame.
Fa uso del bit stuffing.
>[!important] bit stuffing
>Per garantire che il flag non compaia mai all'interno del frame, trasmettitore e ricevitore si accordano sulla seguente regola:
>- **in trasmissione**: dopo ogni sequenza di cinque 1 consecutivi nei dati si inserisce uno 0;
>- **in ricezione**: dopo cinque 1 consecutivi si guarda il bit successivo: se è 0 è di riempimento e viene eliminato; se è 1, si tratta del flag.
>
>Poiché nei dati non possono mai comparire sei 1 consecutivi, il flag `01111110` è univoco.

#### Address (A)
![[Modello ISO OSI-1791568990471.webp|center|600]]
Può essere l'indirizzo della stazione destinataria o quello della stazione sorgente.
Nelle modalità sbilanciate (NRM, ARM) è sempre quello della stazione secondaria, mentre nella modalità ABM è quello della stazione destinataria.

Normalmente di 8 bit, ma può essere più grande.
Nel caso in cui ha grandezza maggiore viene riservato l'ultimo bit per segnalare se l'indirizzo continua o è terminato (se pari a 0 continua, se pari a 1 è terminato).

#### Control (C)
![[Modello ISO OSI-1791569200306.webp|center|600]]
Composto da 1 o 2 byte.
Il campo controllo distingue i tipi di trama e contiene le informazioni di controllo relative ad ogni tipo.
I primi bit distinguono il tipo, gli altri contengono il controllo vero e proprio.

Il campo P/F distingue se un frame è utilizzato per richiedere una informazione (Polling) o se viene utilizzato come ultimo frame di una serie (Final).
Il campo RN è un campo il cui valore cambia in base al tipo di frame

- **Information** I
  Sono trame numerate per la trasmissione di informazione d'utente contenuta nel campo.
	- SN contiene il numero di sequenza
	- RN contiene il riscontro delle precedenti trame

- **Supervisory** S
  Sono trame numerate per il controllo dell'invio del flusso di informazione (ad es. riscontri non associati ad informazione in senso opposto).
	- Type contiene il tipo di frame
		- RR | 00 | receiver ready | RN contiene la prossima trama attesa e permette di riscontrare le trame fino a RN-1
		- RNR | 10 | receiver not ready | permette di bloccare l'invio di nuove trame (nel caso in cui il buffer del ricevitore è pieno) e riscontrare fino alla trame RN-1
		- REJ | 01 | reject | richiede la ritrasmissione delle trame da RN in avanti ([[#Go back N]])
		- SREJ | 11 | selective reject | è usato per richiedere la ritrasmissione di una singola trama ([[#Selective repeat]])

- **Unnumbered** U
  Sono trame non numerate usate per l'invio di informazione di controllo (ad es. per l'instaurazione delle connessioni) o per l'invio di informazione in modalità senza connessione.
	- M è composto da 4 byte suddivisi in due sezioni e dà la possibilità di definire fino a 32 comandi
	- X è vuoto

#### Information (Info)
![[Modello ISO OSI-1791569261943.webp|center|600]]
Contiene le informazioni da inviare ai livelli superiori ed ha lunghezza variabile.
È presente solo nelle trame I e nelle trame U usate per trasferimento di informazione in modalità connectionless.
#### FCS
Frame Check Sequence
![[Modello ISO OSI-1791569330532.webp|center|600]]
[[Modello ISO OSI#Controllo degli errori]]
Contiene il codice rivelatore d’errore usato per riconoscere le trame errate.
### Instaurazione della connessione
>[!multi-column]
>
>>[!blank]
>>*es.* di connessione in NRM
>![[Modello ISO OSI-1791570929920.webp|center|493]]
>
>>[!blank]
>>La fase di instaurazione della connessione avviene mediante lo scambio di messaggi che consentono di definire il modo di trasferimento (SNRM, SARM, SABM).
>>Alla fine della fase di trasferimento dati la connessione viene chiusa mediante il comando di DISC.
## Medium access control (MAC)
Per l'utilizzo delle LAN è nata la necessità di suddividere il [[Modello ISO OSI#Livello collegamento (livello 2)|livello 2]] dello stack ISO OSI in due sotto livelli:
- Data-link (visto fino ad ora)
- MAC (Medium Access Control)

Nel caso di reti [[Reti di telecomunicazioni#Topologia di rete|broadcast]] al livello di linea viene aggiunta la funzionalità di accesso multiplo detta **MAC** in quanto se ci sono più dati che concorrono sullo stesso mezzo dobbiamo evitare che collidano (contesa sul mezzo).

Le trasmissioni vengono quindi suddivise in trame e ogni ad ogni stazione viene associato (dal produttore) un indirizzo MAC.
Il MAC address della stazione destinazione viene indicato nel campo destinazione dell’header di trama. Quando una stazione riceve una trama verifica se il valore del campo destinazione della trama corrisponde ad un suo indirizzo. Solo in questo caso copia la trama ricevuta e la passa per ulteriori elaborazioni ai livelli superiori.
![[Modello ISO OSI-1791643795037.webp|center|500]]

L'accesso concorrente delle stazioni al mezzo trasmissivo genera il problema della **collisione**, per questo è fondamentale utilizzare dei protocolli che gestiscano queste situazioni.
![[Modello ISO OSI-1792316076558.webp|center|399]]

>[!important] Protocolli di accesso al mezzo
>![[Protocolli-1792670394746.webp|center|500]]
>Servono quindi dei **protocolli di accesso al mezzo**, anche inefficienti, purché *semplici*: il data rate del mezzo è molto elevato (da 100 Mbit/s in su), quindi conviene limitare lo scambio di informazioni superflue, utili solo al controllo e non al trasferimento effettivo dei dati. Si distinguono per il tipo di controllo:
>- **centralizzato**: un controllore riceve le richieste e decide chi trasmette (es. polling); ha una visione completa del sistema, ma è un singolo punto di fallimento;
>- **distribuito**: ogni stazione decide da sola, senza conoscere lo stato delle altre (es. ALOHA, CSMA, token passing). È intrinsecamente più robusto ai guasti, ma rinuncia alla conoscenza completa dello stato del sistema (code, tempi di attesa), quindi accetta gestioni che possono non essere le migliori.
>
>I protocolli di accesso casuale che seguono sono tutti a controllo distribuito.
>
>**Allocazione statica.** Il canale è diviso in parti fisse, una per ogni nodo:
>- **TDMA**: il tempo è diviso in turni (*slot*) di durata fissa, ciascuno assegnato a un nodo; se il nodo non ha nulla da trasmettere, lo slot resta vuoto;
>- **FDMA**: la banda è divisa in sottobande, una per ogni nodo;
>- **CDMA**: tutti i nodi usano lo stesso canale nello stesso momento, ma ciascuno codifica i propri bit con un codice diverso.
>
>Non ci sono collisioni, ma l'efficienza è bassa con traffico bursty perché la capacità assegnata a un nodo inattivo va persa.
### Protocollo Aloha
In questo protocollo i pacchetti possono essere trasmessi non appena vengono generati (arrivano da un livello superiore), di conseguenza non presupponiamo di eliminare il rischio di collisione, ma di essere in grado di gestirlo.

L'idea alla base dell'Aloha è ritrasmettere un pacchetto dopo un certo tempo **random** se viene rilevata una collisione (*es.* chiamata ad un amico occupato, lo richiamo dopo un po').

>[!question] Perché è importante il tempo random
>Perché se il tempo fosse fisso (o deterministico), le stazioni che collidono si comporterebbero **tutte allo stesso modo**.
>![[Modello ISO OSI-1792316188627.webp|center|400]]
>*es.*: A e B trasmettono insieme → collisione. Entrambe aspettano, diciamo, 5 ms. Dopo 5 ms ritrasmettono di nuovo insieme → nuova collisione. E così via, all'infinito: un livelock.
>Con un'attesa casuale, A e B scelgono (con alta probabilità) istanti diversi, quindi una delle due trasmette per prima e il pacchetto passa senza collidere. La casualità serve a **rompere la simmetria** tra stazioni che non si coordinano tra loro (in Aloha non c'è carrier sensing né un controllore centrale).

- Il range da cui si pesca il tempo va scelto con criterio: troppo piccolo → ancora molte collisioni ripetute, troppo grande → ritardi inutili.
- Anche con tempo casuale la collisione non è esclusa, solo molto meno probabile a ogni tentativo.

Per comprendere come viene gestita la collisione definiamo per prima cosa:
>[!important] Intervallo di vulnerabilità
>Intervallo $V$ entro cui una eventuale comunicazione aggiuntiva può determinare una collisione - può avvenire sia prima che dopo
#### Aloha puro
In questo caso l'intervallo di vulnerabilità è pari a
$$
V = 2T
$$
Vale a dire che per $2T$ devo garantire non ci siano comunicazione di altri (mio inizio coincide con fine di un altro e mia fine non coincida con inizio di un altro).
![[Modello ISO OSI-1792316299341.webp|center|382]]
Se trasmetto e verifico che c'è collisione genero un nuovo tempo randomatico (in un range massimale) nel continuo (distribuzione uniforme). È molto improbabile che due stazioni diverse generino lo stesso numero.

**Performance**
Per modellare matematicamente ciò che avviene nel protocollo Aloha pure possiamo utilizzare la distribuzione di [[Modelli matematici#Modello di Poisson|Poisson]], come approssimazione della binomiale: ci permette di capire **quante trasmissioni cadono in un dato intervallo**, ipotizzando di conoscere la frequenza media.
Stiamo quindi ipotizzando che non ci sia organizzazione tra le varie stazioni e non c'è influenza tra di loro, garantendo così aderenza al modello matematico utilizzato (indipendenza degli eventi e assenza di memoria).

In questo caso la frequenza media dell'arrivo dei pacchetto $\lambda$:
$$
P(\lambda=n) = \frac{\lambda^n}{n!} e^{-\lambda}
$$
Definiamo il **traffico normalizzato** (traffico osservabile sul canale dalla generazione complessiva delle stazioni):
$$
G = \lambda T \ [\text{Erlang}]
$$
$\lambda$ tasso medio di pacchetti inviati sul canale
$T$ intervallo di osservazione
$\text{Erlang}$ come unità di misura: durata temporale di occupazione del canale rapportata ad 1 ora.
Sapendo che un canale support un tot di Erlang posso capire di quanti canali ho bisogno per rispondere ad una certa domanda di occupazione del canale.

Avendo $G$ possiamo calcolare la probabilità di avere $n$ pacchetti immessi sul canale dalle stazioni distribuite in un intervallo di tempo $T$
$$
P(n , T) = \frac{(\lambda T)^n e^{-\lambda T}}{n!} = \frac{G^n e^{-G}}{n!}
$$
Per ottenere un modello di nostro interesse invece di usare un generico tempo $T$ usiamo l'intervallo di vulnerabilità ed $n=0$: vogliamo stabilire la probabilità che all'interno dell'intervallo di vulnerabilità ci siano $0$ pacchetti immessi nel canale
$$
P(n, 2T) = \frac{(2\lambda T)^n e^{-2\lambda T}}{n!} = \frac{2Ge^{-2G}}{n!}
$$
quindi
$$
P(0) = P_s = e^{-2G}
$$
$P_s$ probabilità di successo (avere 0 pacchetti).

Se volessi calcolare quindi il **numero medio di pacchetti trasmessi con successo** $S$
$$
S = G \cdot P_s = G \cdot e^{-2G}
$$
Dove $G$ sono i pacchetti complessivi (di cui una parte collide) che viene moltiplicata per la probabilità di successo
![[Modello ISO OSI-1792317600978.webp|center|420]]
finché il carico è entro certi limiti aumentando il traffico aumentano i pacchetti che non hanno collisioni, ma all'aumentare, la produttività si riduce e la maggior parte dei pacchetti avrà collisione.

In questo modo possiamo stabilire fino a quando possiamo aumentare il traffico, dobbiamo stabilire quanto vale $S_{max}$ derivando $S$ rispetto a $G$
troviamo il valore $G^*$ così da stabilire qual è il valore che mi stabilisce il [[Protocolli#Throughput|throughput]] massimale (quantità di dati che non subiscono collisione)
$$
\displaylines{
\frac{dS}{dG} G \cdot e^{-2G}= e^{-2G}-2G e^{-2G} = 0 \\
G_{max} = \frac{1}{2} \\
\implies S_{max} = \frac{1}{2 e} = 0.1839
}
$$
quindi il throughput massimo è il 18%.

#### Aloha a slot
Ragioniamo nel **discreto**: le stazioni possono trasmettere solo in istanti precisi, all'inizio di uno slot.

**Scelta dello slot**
- Per modellare la variabile uniforme divido l'intervallo $[0,1]$ in $n$ sotto-intervalli, ognuno corrisponde a uno slot disponibile.
- Ogni stazione sceglie a caso uno slot tra gli $n$.
- Se due stazioni scelgono lo **stesso slot** c'è collisione, e la **finestra di contesa** viene allargata: divido l'intervallo in più sotto-intervalli.
- Il raddoppio avviene un numero **limitato** di volte, in base al numero di stazioni.

**Durata degli slot**
- L'ampiezza di uno slot è **sempre** pari al tempo di trasmissione di un pacchetto: $V = T$.
- Quindi raddoppiare i sotto-intervalli **non rende gli slot più corti**: aumenta il numero di slot disponibili, cioè **allunga la finestra di contesa nel tempo**.

![[Modello ISO OSI-1792318474122.webp|center|508]]

>[!important] Backoff esponenziale
>Dopo la $k$-esima collisione la stazione sceglie uno slot uniforme in
>$$
>\{0, 1, \dots, 2^{\min(k,\,\max)} - 1\}
>$$
>e aspetta quel numero di slot prima di ritrasmettere.
>- $k$ = numero di collisioni subite dal pacchetto
>- $\max$ = valore massimo dell'esponente, dipende dal canale
>- la finestra **raddoppia** a ogni collisione fino al tetto $2^{\max}$
>- se dopo il numero massimo di tentativi non si riesce a trasmettere, la trasmissione fallisce (la connessione viene persa)
>
>**Effetto:** più slot candidati $\implies$ meno probabilità che due stazioni scelgano lo stesso slot, ma ritardo medio maggiore.

**Performance**
Tramite questo piccolo cambiamento eliminiamo il problema di collisione per sovrapposizione trattato nell'[[#Aloha puro]], di conseguenza
$$
V = T
$$
l'intervallo di vulnerabilità è dimezzato.
Rimangono comunque valide tutte le altre considerazioni fatte sull'aloha puro fatta eccezione per questa piccola differenza, quindi:
$$
P(n,T) = \frac{G^n e^{-G}}{n!}
$$
quindi la probabilità di successo diventa
$$
P_s = P(0, T) = e^{-G}
$$
Andando a calcolare il [[Protocolli#Throughput|throughput]]
$$
S =G \cdot P_s = G e^{-G}
$$
![[Modello ISO OSI-1792318974122.webp|center|570]]

$$
\displaylines{
\frac{dS}{dG} G \cdot e^{-G}= e^{-G}-Ge^{-G} = 0 \\
G_{max} = 1 \\
S_{max} = \frac{1}{e} = 0.36
}
$$
L'aloha a slot raddoppia le performance
La massima produttività è al 36%
Possiamo aumentare il traffico.
### Protocollo CSMA
*"ascolta prima di parlare*"
Il **CSMA** (Carrier Sensing Multiple Access) deriva direttamente dall'[[#Aloha puro]], con l'aggiunta di un feedback sull'occupazione del canale. Lo strumento che rivela l'occupazione del canale si chiama **carrier sensing** e dà il nome al protocollo. Viene applicato su topologia a **bus bidirezionale** (full duplex).

> [!protocollo] CSMA: ascolta prima di trasmettere Procedura:
> 
> 1. la stazione che vuole emettere ascolta se il canale è occupato da una emissione precedente
> 2. se il canale è libero (**idle**), la stazione emette
> 3. se il canale è occupato (**busy**), la stazione ritarda l'emissione a un istante successivo

Ascoltare il canale aiuta, ma **non basta**: il CSMA **non evita le collisioni**.

>[!bug] Ritardo di propagazione
>Il problema principale è il ritardo di propagazione A causa del ritardo di propagazione due nodi non possono sentirsi reciprocamente all'inizio della trasmissione. Tra due stazioni avviene una collisione se accedono al canale in istanti che distano tra loro meno del tempo di propagazione: $$ t_{2}-t_{1} < \tau $$ dove $t_1, t_2$ sono gli istanti in cui le stazioni (es. A e D) hanno verificato che il canale è libero e iniziano a trasmettere una trama.

In caso di collisione il **tempo speso per trasmettere l'intero pacchetto è sprecato**: B e D continuano a trasmettere le loro trame interamente anche se c'è stata collisione. Conta quindi il ruolo della **distanza** e del ritardo di propagazione nel determinare la probabilità di collisione.

>[!important] Intervallo di vulnerabilità
>Nel CSMA è uguale a $2\tau$, dove $\tau$ è il ritardo di propagazione da estremo a estremo sul bus. $$ V = 2\tau $$ Viene detto anche **periodo cieco**.
>>[!question] Perché $2\tau$
>>Date due stazioni agli estremi opposti del bus, con ritardo di propagazione $\tau$, se A inizia a trasmettere in $t_0$ la sua trama collide con chiunque inizi in $(t_0-\tau,\ t_0+\tau)$:
>>- **dopo A** (in $[t_0,\ t_0+\tau)$): il segnale di A non è ancora arrivato, quindi B trova il canale libero e trasmette
>>- **prima di A** (in $(t_0-\tau,\ t_0)$): è il segnale di B a non essere ancora arrivato ad A, che trova il canale libero e trasmette
>>![[Protocolli-1792836681819.webp|center|400]]
>>Le due finestre hanno ampiezza $\tau$ ciascuna, da cui $V = 2\tau$ (stessa struttura dell'[[#Aloha puro]], dove $V = 2T$).

Diversamente dall'Aloha ($V = 2T$) qui l'intervallo di vulnerabilità **non dipende dalla durata della trasmissione**, ma solo dal ritardo di propagazione.

- $\tau$ = tempo di propagazione con l'utente più lontano
- $T$ = durata della trasmissione

**Procedure di persistenza**
Nel caso di canale occupato, l'istante successivo di emissione è determinato da una **procedura di persistenza**:

- 1-persistente (persistente)
- 0-persistente (non persistente)
- p-persistente

> [!multi-column]
> 
> > [!protocollo] 1-persistente
> > Il terminale ascolta finché il canale è occupato e, appena torna libero, trasmette con probabilità $1$.
> 
> > [!protocollo] Non persistente (0-persistente)
> > Se il canale è occupato il terminale ritarda l'emissione di un tempo random calcolato con l'algoritmo di subentro, poi riprova il canale (come se avesse colliso). Usato nelle wireless LAN.

> [!protocollo] p-persistente
> Il terminale attende che il canale torni libero, quindi:
> 
> - con probabilità $p$ emette
> - con probabilità $1-p$ ritarda l'emissione di un tempo casuale (algoritmo di subentro) e riprova il canale

**Prestazioni**
Per le prestazioni si assume lo stesso modello dell'[[#Protocollo Aloha|Aloha]]:
- $T$ tempo di trasmissione del pacchetto
- $\tau$ tempo di propagazione
- $a = \dfrac{\tau}{T}$

Si assume inoltre la modalità **non persistente** (l'unica che consente di trattare facilmente il traffico sul canale).
Si può mostrare che il [[Protocolli#Throughput|throughput]] è $$ S = \frac{G e^{-aG}}{G(1+2a) + e^{-aG}} $$

![[Modello ISO OSI-1792320159802.webp|center|533]]

Più $a$ è piccolo (propagazione trascurabile rispetto alla trasmissione), più il CSMA si avvicina a $S = 1$ e supera nettamente Aloha e Aloha a slot.

#### CSMA-CD
_"ascolta prima di parlare e mentre parli"_
**Collision Detection**: rispetto al CSMA migliora le prestazioni **riducendo la durata delle collisioni**.

Nel CSMA le stazioni coinvolte in una collisione continuano a trasmettere la trama intera. Il tempo necessario perché se ne accorgano dipende dal tempo di propagazione (piccolo rispetto al tempo di trasmissione nelle LAN).

> [!question] Perché continuare a trasmettere trame che hanno già colliso? Non ha senso: non appena una stazione si accorge della collisione **smette di trasmettere la trama**, riducendo i tempi di occupazione inutile del canale.

È applicabile su **Ethernet** (cavi con doppini): mentre uno trasmette si può stare in ascolto sugli altri, quindi trasmissione e ricezione avvengono nello stesso tempo. Mentre immetto un frame ascolto il canale; se percepisco un altro segnale mi fermo.

- carrier sensing come nel CSMA
- le collisioni sono rilevate in breve tempo
- le trasmissioni che hanno colliso sono abortite, riducendo lo spreco sul canale

> [!important] Wired vs wireless
> 
> - **wired LAN**: collision detection facile, si misurano le intensità dei segnali e si confrontano i segnali trasmessi con quelli ricevuti
> - **wireless LAN**: difficile, il ricevitore si disattiva mentre trasmette

![[Reti di telecomunicazioni-1792596709655.webp|center|313]]

> [!protocollo] Cosa succede in caso di collisione
> 
> 1. la collisione viene **riconosciuta** (collision detection)
> 2. la collisione viene **rinforzata** con una **sequenza di jamming**, per avvisare tutte le altre stazioni
> 3. la comunicazione corrente viene annullata
> 4. si riprova ad accedere dopo un intervallo di tempo casuale $\Delta T$
> 
> Per ridurre l'aumento di traffico dovuto alle ritrasmissioni, $\Delta T$ cresce **esponenzialmente** con il numero di collisioni consecutive: è il [[#Aloha a slot|backoff esponenziale]] già visto.

![[Protocolli-1792837998891.webp|center|456]]
dove
$\tau$ tempo di propagazione da estremo ad estremo del bus
$T_{1}$ tempo di rilevazione della collisione
$T_{2}$ tempo di permanenza nello stato di collisione (tempo necessario all'invio della sequenza di jamming)

Ne deriva il **tempo totale** necessario affinché tutti i terminali interrompano l'emissione
$$
T = 2 \tau + T_{1} + T_{2}
$$
e la lunghezza minima della trama
$$
L_{\min} = (2 \tau + T_{1}) R
$$
>[!question] Lunghezza minima della trama
>Il nodo $A$ deve ancora essere in trasmissione quando la collisione gli viene rilevata (dopo $2\tau + T_{1}$). Se la PDU fosse più corta, $A$ avrebbe già finito di trasmettere senza accorgersi della collisione e non ritrasmetterebbe. Quindi la PDU deve durare almeno $2\tau + T_{1}$; moltiplicando per il ritmo binario $R$ si ottiene la lunghezza minima in bit.

**Prestazioni**
- Nel CSMA una trama che collide occupa il canale per tutta la sua durata $T$.
- Nel CD la collisione viene rilevata e la trasmissione abortita dopo un tempo $\delta T$ (più i pochi bit di jamming), quindi si risparmia una frazione $(1-\delta)$ di $T$ per ogni collisione.
Il [[Protocolli#Throughput|throughput]] migliora quindi ed è descritto dalla seguente formula
$$
 S = \frac{G e^{-aG}}{G(1+2a) + e^{-aG} - G(1-\delta)(1-e^{-aG})} 
$$

![[Protocolli-1792837698678.webp|center|526]]
questo risparmio dipende dalle caratteristiche dell'hardware che ci permette di rilevare la collisione: se il tempo di detection è proporzionale a T non abbiamo una convenienza.
#### CSMA-CA
Protocollo utilizzato nelle reti di tipo wireless LAN.
## Standard IEEE 802
Quando cominciarono a diffondersi le prime LAN, l’IEEE attivò il “progetto IEEE 802” con lo scopo di standardizzare
tali reti.
L’IEEE 802 introduce l’idea che le LAN devono fornire un’**interfaccia unificata** verso il livello rete, pur utilizzando tecnologie trasmissive diverse, perciò il livello in due sottolivelli:
- **LLC** (logical link control)
  sottolivello comune a tutte le tipologie di LAN; Svolge funzionalità di recupero, degli errori, cche sontrollo di flusso, gestione della connessione logica (visti fino ad ora per [[#Livello collegamento (livello 2)|tecnologie di collegamento punto-punto, data link]])
- **MAC** (media access control)
  diverso in funzione del tipo di protocollo di accesso utilizzato a livello fisico; Svolge funzionalità di controllo di accesso, indirizzamento, strutturazione delle informazioni in trame e delimitazione di quest'ultima, controllo di errore
Lo standard inoltre definisce una suddivisione del sottolivello MAC basato sul tipo di tecnologia usato nel [[Modello ISO OSI#Livello fisico (livello 1)|livello fisico]].
![[Protocolli-1792843136292.webp|center|841]]

Inizialmente il progetto 802 prevedeva la presenza di 6 tipologie di livello MAC, ma con il tempo se ne sono aggiunte altre.

| **cod**  | **Nome**   | **Velocità**           | **Topologia**                                   | **Tecnica di accesso** | **Mezzo fisico**                                           | **Lunghezza massima** |
| -------- | ---------- | ---------------------- | ----------------------------------------------- | ---------------------- | ---------------------------------------------------------- | --------------------- |
| $\vdots$ |            |                        |                                                 |                        |                                                            |                       |
| 802.3    | CSMA/CD    | $1-10 \ \text{Mbit/s}$ | [[Reti di telecomunicazioni#Topologia di rete\|bus]]    | [[#CSMA-CD]]           | [[Modello ISO OSI#Mezzi trasmissivi\|doppino o coassiale]] | 500 m                 |
| 802.4    | Token bus  | $10 \ \text{Mbit/s}$   | [[Reti di telecomunicazioni#Topologia di rete\|bus]]    | token                  | [[Modello ISO OSI#Mezzi trasmissivi\|coassiale]]           | 2000 m                |
| 802.5    | Token ring | $4-10 \ \text{Mbit/s}$ | [[Reti di telecomunicazioni#Topologia di rete\|anello]] | token                  | [[Modello ISO OSI#Mezzi trasmissivi\|coassiale o fibra]]   | 3000 m                |
| $\vdots$ |            |                        |                                                 |                        |                                                            |                       |
| 802.11   | wifi       |                        |                                                 | [[#CSMA-CA]]           |                                                            |                       |
### Indirizzi MAC
Ogni livello è caratterizzato da un indirizzo e ne esistono di vario tipo:
- [[Modello TCP IP#Indirizzamento|rete]]
- [[Modello ISO OSI#Framing|logici]]
- [[#Indirizzi MAC|fisici]]

Ogni dispositivo sulla LAN è identificato da un **indirizzo MAC**, utile a discriminare i dispositivi fisicamente collegati sulla stessa rete.
L'indirizzo MAC è associato alla scheda di rete utilizzata (a livello firmware, sono memorizzate nella ROM dell'adattatore della scheda).
È composto da 6 coppie di valori esadecimali, per un totale di 48 bit ed è suddiviso in due parti principali
- 3 coppie che rappresentano il produttore della scheda (Organization Unique Identifier - OUI)
- 3 coppie che rappresentano il numero specifico progressivo, che identifica la scheda (deciso dal costruttore)

La [[Reti di telecomunicazioni#Informazioni utente e di controllo, PDU, SAP|PDU]] del MAC ha degli elementi comuni a tutti i sottolivelli:
![[Protocolli-1792853380174.webp|center|667]]
- **MAC-DSAP**
  indirizzo MAC del nodo destinatario
- **MAC-SSAP**
  indirizzo MAC del nodo mittente
- **LLC-PDU**
  campo info
- **FCS**
  32 bit utili all'identificazione di errori

è importante che la destinazione sia prima della sorgente $\to$ il ricevente può controllare meno bit

Gli indirizzi MAC possono essere di tipo:
- Individuale
- di gruppo
- broadcast
### Standard IEEE 802.3
Lo standard IEEE 802.3 specifica il livello MAC e il livello fisico della rete ethernet, una delle LAN più diffuse al mondo.
Le caratteristiche principali sono:
- topologia a bus (cablaggio a bus o a stella)
- arbitraggio del canale tramite contesa con il protocollo [[#CSMA-CD]]: accesso **casuale** e **distribuito**, con tempo di attesa non limitato superiormente
- velocità di $10 \ \text{Mbit/s}$ nella versione originale, con [[Protocolli#Throughput|throughput]] massimo utile di circa $5-7 \ \text{Mbit/s}$
- **IEEE 802.3u**: versione a $100 \ \text{Mbit/s}$; **IEEE 802.3z**: versione a $1 \ \text{Gbit/s}$

**Sottolivelli del livello fisico**
Dall'alto verso il basso: LLC, MAC, poi
- **PLS** (Physical Signaling)
- **AUI** (Attachment Unit Interface), interfaccia tra PLS e PMA
- **PMA** (Physical Medium Attachment)
- **MDI** (Medium Dependent Interface), interfaccia verso il mezzo fisico

Il livello fisico comprende PLS, AUI, PMA e MDI; l'802.3 comprende MAC e livello fisico.

**Parametri del CSMA/CD in 802.3**
- **carrier sensing** 1-persistente: se il canale è occupato si attende che si liberi e poi si trasmette
- dimensione minima di un pacchetto **64 byte**: è il tempo necessario perché tutte le stazioni possano rilevare un'eventuale collisione
- alla collisione la trasmissione viene abortita, ma solo dopo altri **32-48 bit** di rumore (**sequenza di jamming**)
- [[#Aloha a slot|backoff esponenziale]] con 1 slot $= 2\tau +$ margine di sicurezza. Nel 10Base5, $2\tau$ corrisponde a 450 tempi di bit e 1 slot è di **512 bit**, cioè 64 byte (dimensione minima del frame)
- $X$ è scelto a caso fra $0$ e $2^{\min(K,10)}-1$, con $K \le 16$ numero di collisioni consecutive: sono consentiti fino a **16 tentativi**, dopo i quali la trama viene eliminata dal buffer del livello MAC, che notifica l'evento al livello superiore. In Ethernet quindi una trama può non essere trasmessa a causa della congestione sul canale

Le varianti del livello fisico si indicano così:
$$
x \ B \ y
$$
dove $x$ rappresenta i $\text{Mbit/s}$ in grado di tramettere, $y$ rappresenta l'estensione massima possibile (o il tipo di mezzo fisico) e $B$ rappresenta il tipo di banda: **base** per la banda base (digitale), **broad** per la banda traslata (analogica, es. 10Broad36).
*es.*
$$
10 \ \text{base} \ 5
$$
è un tipo di LAN che consente la trasmissione in $10\ \text{Mbit/s}$ in banda base per un massimo di $500 \ m$.
Fa utilizzo di [[Modello ISO OSI#Mezzi trasmissivi|cavi coassiali thick]].
I segmenti di lunghezza massima 500 m possono essere estesi facendo uso di **ripetitori** (semplice decodifica e reinvio) per estendere l'ampiezza della rete, per un massimo di 4 ripetitori a cascata (2500 m). Ogni segmento consente a 100 nodi di far parte della rete (1000 in totale su 5 segmenti).

*es.*
$$
10 \ \text{base} \ 2
$$
ha una estensione massima di 185 m per segmento dato dall'utilizzo di [[Modello ISO OSI#Mezzi trasmissivi|cavi coassiali thin]] che hanno maggiore dispersione.

*es.*
$$
10 \ \text{base} \ \text{T}
$$
fa utilizzo di [[Modello ISO OSI#Mezzi trasmissivi|twister pair]] e permette quindi l'utilizzo di ripetitori multi porta.
#### MAC frame
![[Protocolli-1792856560970.webp|center|1007]]
- **Preamble**
  7 ottetti `10101010` che permettono alle stazioni riceventi di sincronizzarsi con meccanismi di aggancio di fase (PLL) sul clock di trasmissione del nodo mittente di ciascun pacchetto
- **SFD**
  (Start Frame Delimiter) 1 ottetto `10101011`, delimitatore di inizio della trama
- **Destination address**
  indirizzo MAC, 48 bit (può essere anche di 2 ottetti)
- **Source address**
  indirizzo MAC, 48 bit (può essere anche di 2 ottetti)
- **Length PDU**
  2 byte che descrivono la lunghezza del campo dati
- **Data**
  Payload: la [[#PDU dell'LLC in 802.3|PDU dell'LLC]], da 0 a 1500 ottetti
- **PAD**
  bit di padding (da 0 a 46 ottetti) che permettono il raggiungimento della [[#CSMA-CD|lunghezza minima]] della trama, 64 byte
- **FCS**
  4 ottetti per il controllo di errori; **non** protegge né il preambolo né l'SFD (se questi sono corrotti la trama è scartata in partenza)

La lunghezza della trama va da **64 a 1518 ottetti**. L'**overhead** (informazioni aggiuntive oltre al payload) è di 26 byte.
Il servizio offerto è **senza connessione**.

>[!bug] In caso di rilevamento di errori il frame viene completamente scartato, il reinvio viene demandato agli altri livelli

##### PDU dell'LLC in 802.3
Nel campo dati c'è la PDU dell'LLC (payload del livello MAC), con i campi:
- **DSAP** e **SSAP** (*Destination/Source Service Access Point*): indirizzamento verso il livello superiore. Nel DSAP il primo bit indica indirizzo individuale (0) o di gruppo (1); nell'SSAP indica comando (0) o risposta (1)
- **Control**: stesso formato di [[#HDLC]]. Può essere **I-frame** (`0`, N(S), P/F, N(R)), **S-frame** (`10`, codice, P/F, N(R)) o **U-frame** (`11`, codice, P/F, codice)
- **Information**

**Dimensione minima e lunghezza massima della rete**
Per il CSMA/CD originale su bus a $10 \ \text{Mbit/s}$:
- la minima lunghezza della trama è **512 bit** (uno slot), pari a $51,2 \ \mu s$
- la velocità di propagazione media è di $2 * 10^8\ \text{m/s}$ ($5 \ \mu s/km$), e dipende dal mezzo (qui coassiale thick)
- ne segue una distanza massima teorica di $5 \ km$: $51,2 \ \mu s = 2\tau$, quindi $\tau = 25,6 \ \mu s$, circa $5 \ km$
- per evitare problemi relativi ai ritardi dei ripetitori è fissata una distanza massima a $2,5 \ km$
- due trame consecutive vengono sempre distanziate di un tempo minimo detto **Inter Frame Gap** (IFG, $9,6 \ \mu s$ a $10 \ \text{Mbit/s}$), che permette alle stazioni in ascolto di distinguere la fine di una trama dall'inizio della successiva. L'IFG sostituisce il delimitatore di fine trama, che in 802.3 non c'è
#### 802.3 vs Ethernet
>[!important] 802.3 ed Ethernet non sono la stessa cosa
>- **802.3** usa un livello LLC (802.2) sopra il MAC
>- **Ethernet** colloquia direttamente con il livello di rete (es. IP sta direttamente sopra Ethernet)

**Trama Ethernet**
L'adattatore che trasmette incapsula il datagramma IP (o il pacchetto di un altro protocollo di livello rete, il *payload* di livello 3) in una trama Ethernet:
- **Preambolo**
  7 byte `10101010` seguiti da un byte `10101011` (SFD); serve a sincronizzare i clock di ricevitore e trasmettitore sui dati
- **Address**
  6 byte. Il frame è ricevuto da tutti gli adattatori della LAN e scartato se l'indirizzo non corrisponde. L'indirizzo di destinazione viene **prima** di quello di sorgente: la stazione controlla subito se è la destinataria e solo dopo legge il resto
- **Type**
  indica il protocollo di livello superiore (livello 3: IP, Novell IPX, AppleTalk); serve a sapere a quale processo consegnare il dato letto
- **CRC**
  controllato dal ricevitore; se c'è un errore la trama è semplicemente scartata

**Come si distinguono**
In molte LAN le due trame convivono e si distinguono dal valore del campo da 2 byte dopo gli indirizzi:

| **Standard** | **Campo da 2 byte**                                  | **Valori**         |
| ------------ | ---------------------------------------------------- | ------------------ |
| IEEE 802.3   | **Length**: lunghezza del campo dati                 | da 0 a 1500        |
| Ethernet     | **Protocol type**: protocollo di livello superiore   | maggiori di 1500   |

Il campo *protocol* di Ethernet serve a indirizzare il SAP verso il livello di rete: permette di multiplare più architetture di protocolli sullo stesso MAC, ad esempio `0600` XNS, `0800` IP, `6000`-`6009` DEC.
# Livello rete (livello 3)
Equivalente TCP/IP: [[Modello TCP IP#Livello di rete (livello 2)|livello di rete]]
Teoria del livello: [[Modello ISO OSI#Livello rete (livello 3)]]
Indirizzamento, instradamento e sistemi autonomi: [[Modello TCP IP#Livello di rete (livello 2)|Modello TCP/IP]]
## IPv4
%% sistema ipv4 %%
![[Protocolli-IP-animazione.gif|center|680]]


>[!protocollo] IP
>Il protocollo utilizzato è l'Internet Protocol (IP), il quale provvede a instradare i dati attraverso reti multiple collegate in cascata. In pratica, si assicura di trovare il percorso giusto per trasferire informazioni tra sistemi terminali che appartengono a reti diverse.

Il protocollo IP fornisce un servizio di trasferimento delle unità informative con le seguenti proprietà:
- **senza connessione**
  tratta ciascuna unità informativa indipendentemente dalle altre, ognuna può seguire una strada diversa per arrivare a destinazione e non mantiene informazioni di stato sulle unità dati inoltrate
- **inaffidabile**
  non è garantita la consegna di un’unità informativa a destinazione, un’unità dati può essere persa, duplicata, ritardata o consegnata fuori sequenza

Il compito di garantire qualità del servizio è quindi demandato ad altri livelli.

![[Protocolli-1793875265884.webp|center|481]]
Ogni interfaccia del router (è dotato di più interfacce) deve avere un suo indirizzo di rete specifico. Ogni interfaccia avrà una rete distinta (un indirizzo di rete distinto). Quando abbiamo un determinato indirizzo, sulla base della maschera di rete riusciremo a calcolare la rete a cui appartiene un host.

### Formato dell'unità dati
Le unità dati dello strato IP sono detti **datagrammi**.
L'header del datagramma ha una grandezza variabile da 20 a 60 byte.
![[Protocolli-1793875449416.webp|center|670]]
- **Version** (4 bit)
  Versione del protocollo IP
- **IHL** (4 bit)
  Dimensione dell'header. È composto da soli 4 bit, vengono moltiplicati per 4 e così si ottiene la lunghezza (es. 1111 implica una lunghezza dell'header di 60 byte), se minore di 0101 viene scartato perché $5*4=20$ e la lunghezza minima dell'header è 20
- **Type of service** (8 bit)
  Distinguere flussi di tipo diverso dando importanza ad elementi diversi, es. delay D (tento di inoltrare prima loro sulla rete), throughput T, affidabilità R (se le sue code di bufferizzazione si riempiono e superano la sua dimensione massimale, deve iniziare a scartare pacchetti, non scarta quelli con affidabilità ad 1).
  Sono bit utilizzati per cambiare la politica di gestione del pacchetto. Inoltre il campo precedence, a parità di bit D,T,R definisce un ordine. Da qui nascono algoritmi di scheduling ed emissione di chiamata appositi.
  Il TOS non riguarda l'instradamento ma lo **scheduling** dei pacchetti nei router: con uno scheduling a più code si possono distinguere più classi di traffico, ogni coda garantisce una certa proprietà (es. basso ritardo, alta affidabilità) e in base a quanti pacchetti si prelevano da ogni coda si capisce se è possibile soddisfare il TOS richiesto. Inoltre si può dividere il canale tra le varie code.
- **Total length** (16 bit)
  Dimensione di header+payload. La dimensione massima teorica è $2^{16}-1 = 65535$ byte, tipicamente però non viene usata l'intera grandezza, ma solo 1500 byte, in quanto non conviene avere pacchetti di dimensioni troppo grandi
- **Identification** (16 bit)
  Indica il numero del datagramma, utile alla ricomposizione del pacchetto in caso di frammentazione
- **Flags** (3 bit)
  è un campo di bit di controllo
  -X non usato e posto a 0
  -DF (don't fragment) se posto a 0 indica che il datagramma può essere frammentato
  -MF (more fragment) se posto a 0 indica che è l'ultimo frammento del datagramma
- **Fragment offset** (13 bit)
  Indica la posizione del frammento nel datagramma originario
- **Time to live** (8 bit)
  Counter inizializzato al primo invio del datagramma, ad ogni hop viene decrementato e se arriva a 0 il pacchetto viene scartato
- **Protocol** (8 bit)
  Protocollo del livello superiore a cui inviare il payload
- **Header checksum** (16 bit)
  Controllo di errore sull'header, non sul payload. Se il checksum non torna il datagramma viene semplicemente **scartato**: IP non effettua ritrasmissioni (servizio best effort), un'eventuale ritrasmissione è compito dei livelli superiori (es. TCP). Se il datagramma scartato è un frammento, l'intero datagramma originale non può essere ricostruito e viene scartato anche lui: basta che manchi un singolo frammento.
- **IP source address** (32 bit)
  Indirizzo IP della sorgente
- **IP destination address** (32 bit)
  Indirizzo IP della destinazione
- **Options** (lunghezza variabile a multipli di 8 bit, l'ultima sequenza è delimitata da 0)
  -Record Route Option (RRO), permette al mittente di creare una lista vuota di indirizzi IP, ogni nodo attraversato riempirà il campo vuoto successivo
  -Source Route Option (SRO), consente al mittente di specificare i nodi attraverso il quale vuole che transiti il datagramma
  -Timestamp Option, come RRO, ma ogni nodo aggiunge anche il timestamp del passaggio
- **Padding** (lunghezza variabile)
  rende la lunghezza dell'intestazione un multiplo intero di 32 bit mediante introduzione di zeri
### Frammentazione/aggregazione
Le sottoreti possono avere diverse limitazioni circa la lunghezza massima delle loro unità dati.
La dimensione max dell’unità dati di una sotto-rete è detta, in TCP/IP, Maximum Transfer Unit (**MTU**).
Se il datagramma incontra una sottorete con una MTU di dimensione inferiore a quella scelta per il datagramma, quest’ultimo viene segmentato in più parti detti **frammenti**.
Anche il frammento può essere frammentato a sua volta se incontra sottoreti con MTU ancora più piccole, ma solo per ipv4, non su ipv6

I soli vincoli imposti da IP sono:
- i router devono accettare datagrammi di dimensioni pari a quelli delle MTU delle sottoreti interconnesse
- tutti i sistemi (host e router) devono comunque accettare datagrammi di dimensioni almeno pari a 576 byte (frammentati o non)
- I sistemi devono poter inoltrare datagrammi di 68 byte senza ulteriore frammentazione (60 byte di header al massimo + 8 byte di frammento, che è il minimo

>[!question] Osservazione
>Il router verifica l'integrità del frammento tramite il **checksum** e lo instrada, ma non sa a quale pacchetto appartenga: controlla solo l'integrità. Il datagramma originale viene ricostruito (riassemblaggio) solo a **destinazione**.

![[Protocolli-1793884757859.webp|center|586]]
se si perde un singolo frammento viene perso tutto il pacchetto. Inoltre si ha overhead protocollare, le informazione del protocollo vengono ripetute molte volte se si va a spezzettare in frammenti sempre più piccoli. Il rapporto tra informazioni di controllo e totale ci dà una indicazione su questo. Per questi motivi in ipv6 si tende a limitare questo processo.

>[!important] Overhead protocollare
>Sono i byte che il protocollo aggiunge oltre ai dati utili, cioè l'**header**. Per IP: overhead $=$ IHL $\times 4$ byte, payload $=$ Total Length $-$ overhead. La frammentazione lo fa crescere in due modi:
>- ogni frammento è un datagramma IP con il **proprio header** (almeno 20 byte): da 1 datagramma a $n$ frammenti si passa da 1 a $n$ header;
>- se si perde anche un solo frammento si ritrasmette **tutto** il datagramma, anche i frammenti già arrivati.
>
>Nel momento in cui un datagramma viene frammentato le informazioni dell'header vengono copiate, tranne per il campo total length.
>Per questo motivo non conviene frammentare troppo un datagramma: a ogni frammento si aggiunge un header, quindi il rapporto overhead/byte totali cresce e la trasmissione diventa sempre meno efficiente.

L'ultimo frammento avrà il campo more fragment = 0, mentre tutti i precedenti lo hanno pari a 1.

I datagrammi IP non segmentabili (bit DF=1) non vengono frammentati; ciò comporta la perdita del datagramma se incompatibile con la capacità di trasporto della rete.

Il campo **Fragment Offset** assegnato ad ogni frammento permette al destinatario di risalire alla posizione (in multipli di 8 byte) del frammento nel datagramma originario per poterlo ricomporre.
## IGP (protocolli di routing)
Teoria dell'instradamento, sistemi autonomi e IGP/EGP: [[Modello TCP IP#Instradamento|instradamento]], [[Modello TCP IP#Sistemi autonomi|sistemi autonomi]].

>[!important] Cos'è un IGP
>**IGP** (*Interior Gateway Protocol*) non è un singolo protocollo ma una **categoria**: raggruppa tutti i protocolli di routing usati **all'interno di un [[Modello TCP IP#Sistemi autonomi|sistema autonomo]]** (AS) per costruire le tabelle di instradamento dei router. Quelli che instradano **tra** AS diversi si chiamano invece EGP (es. BGP).
>
>RIP, OSPF, ecc. sono quindi **esempi di IGP**, alternativi tra loro: l'amministratore dell'AS sceglie quale usare (anche più di uno) per i suoi router interni, non si usano tutti insieme.

Per capire i protocolli di routing è fondamentale capire gli algoritmi che questi utilizzano:
- [[Algoritmi#Dijkstra - albero dei cammini minimi a partire da un nodo|Dijkstra]]
- [[Algoritmi#Bellman-Ford|Bellman-Ford]]

### Dijkstra vs Bellman-Ford
- I due algoritmi convergono (in condizioni statiche di topologia e costi dei link) alla **stessa soluzione**
- Bellman-Ford nel caso peggiore è più complesso ($O(|V|^3)$ contro $O(|V|^2)$ di Dijkstra), ma in molti casi pratici i due algoritmi si equivalgono
- [[Algoritmi#Dijkstra - albero dei cammini minimi a partire da un nodo|Dijkstra]] richiede che un nodo conosca l'**intera topologia** della rete e il peso di tutti i rami $\to$ necessità di colloquio tra tutti i nodi
- [[Algoritmi#Bellman-Ford|Bellman-Ford]] richiede la conoscenza dello stato dei rami uscenti da un nodo insieme alle informazioni provenienti dai **nodi vicini** $\to$ necessità di colloquio solo tra nodi adiacenti (implementazione distribuita)

Per Dijkstra i nodi devono inviare messaggi a tutti gli altri nodi della rete: il pacchetto (di tipo link state) deve arrivare a tutti, altrimenti l'informazione non viene presa in considerazione da tutti i nodi. Ogni pacchetto deve arrivare a tutti gli altri, e questo per ogni nodo: il numero di pacchetti diventa **quadratico** sul numero dei nodi.
Bellman-Ford invece permette la comunicazione con i soli nodi adiacenti: si presta ad una implementazione **distribuita e dinamica**, per questo è associato al **distance vector**, mentre Dijkstra ha bisogno di una centralizzazione dei dati (link state).

### Classificazione dei protocolli di routing
Ogni protocollo **IGP** determina le tabelle di instradamento con un proprio algoritmo, ognuno con i suoi pro e contro. Sono **alternative** (un AS ne sceglie uno), raggruppate in due famiglie, [[#Link state|link state]] e [[#Distance vector|distance vector]] (vedi tabella più sotto):
- **link state**: **OSPF**, basato sull'algoritmo **SPF** (*Shortest Path First*, cioè Dijkstra)
- **distance vector**: **RIP** (per mitigare l'infinite hop count RIP v2 usa lo [[#Dijkstra vs Bellman-Ford|split horizon]]), **GGP**, IGRP, EIGRP
- altri citati a lezione: **SPREAD**

>[!question] Osservazione
>**HELLO** non è un'alternativa agli altri: sono i pacchetti usati sia dal link state che dal distance vector per scambiare informazioni con i vicini e mantenere aggiornata la tabella dei vicini. Quando la rete parte i nodi si fanno conoscere ai propri vicini.

**Informazione globale o decentralizzata?**
>[!multi-column]
>
>>[!important] Globale
>>- tutti i router hanno la topologia completa (e consistente) e le informazioni sul costo dei link
>>- algoritmi **link state** (es. [[Algoritmi#Dijkstra - albero dei cammini minimi a partire da un nodo|Dijkstra]])
>>
>>Ogni nodo crea un pacchetto con le informazioni sullo stato che vede. Il prima possibile tutti i nodi devono conoscere la conformazione della rete.
>
>>[!important] Decentralizzata
>>- il router conosce i vicini fisicamente connessi e il costo dei link verso di loro
>>- processo di calcolo **iterativo**, con scambio di informazioni con i vicini
>>- algoritmi **distance vector** (es. [[Algoritmi#Bellman-Ford|Bellman-Ford]])
>>
>>Non abbiamo fretta di far conoscere le informazioni a tutti i nodi: il pacchetto distance vector viene inviato allo scadere di un **timer di aggiornamento** e solo ai vicini.

>[!check] Esempio
>Con un timer di 30 s per ogni nodo, per raggiungere un nodo a 4 hop servono 2 minuti ($4 \times 30$ s).
>Il tempo di aggiornamento va gestito in modo che i tempi siano coerenti con la dinamica della rete.

**Statico o dinamico?**
>[!multi-column]
>
>>[!important] Statico
>>Le rotte cambiano lentamente nel tempo ([[Modello TCP IP#Instradamento statico|instradamento statico]]).
>
>>[!important] Dinamico
>>Le rotte cambiano più rapidamente ([[Modello TCP IP#Instradamento dinamico|instradamento dinamico]]):
>>- aggiornamento periodico
>>- in risposta a variazioni del costo dei link

La maggior parte dei protocolli IGP si basa su due filosofie di routing:

| Distance vector                        | Link state                       |
| -------------------------------------- | -------------------------------- |
| si basa sull'algoritmo di Bellman-Ford | si basa sull'algoritmo di Dijkstra |
| più semplice                           | molto più complesso              |
| impegna meno risorse sul router        | impegna più risorse              |
| meno efficiente                        | molto più efficiente             |
| adatto a reti **piccole**              | adatto a reti **grandi**         |

**Protocolli di routing**

|                              | Algoritmo      | Protocollo            |
| ---------------------------- | -------------- | --------------------- |
| Link state                   | Dijkstra (SPF) | **OSPF**              |
| Distance vector tradizionale | Bellman-Ford   | GGP, **RIP**, IGRP (Cisco) |
| Distance vector avanzato     | DUAL           | EIGRP (Cisco)         |
#### Distance vector
I protocolli di classe **Distance Vector** utilizzano l'algoritmo di [[Algoritmi#Bellman-Ford|Bellman-Ford]] in versione **distribuita**: tutti i nodi della rete possono eseguire in modo sincrono ogni iterazione dell'algoritmo calcolando i propri costi del cammino e inviando dati ai nodi vicini.
La procedura terminerebbe al raggiungimento di $N$ iterazioni, ma l'algoritmo viene rilanciato su base periodica o al verificarsi di un determinato **evento** per implementare degli aggiornamenti della rete.

La condizione di sincronia tra tutti i nodi è difficilmente raggiungibile, di conseguenza i protocolli distance vector implementano una versione asincrona di Bellman-Ford:
ogni nodo esegue in modo asincrono il calcolo
$$
L(n) = \min_{j \in N(s)} [L(j) + w(j,n)]
$$
usando l'ultima stima di $L(j)$ ricevuta dai nodi adiacenti.
L’algoritmo distribuito converge a soluzione se la dinamica delle variazioni è più lenta della velocità di convergenza dell'algoritmo.

>[!question] Osservazione
>Se la rete ha dimensioni elevate si crea un **loop fittizio** (vedi gli effetti collaterali dell'[[Modello TCP IP#Instradamento dinamico|instradamento dinamico]]): è come se l'algoritmo lavorasse su dati che non rappresentano davvero la rete. La rete a una certa distanza potrebbe essere già cambiata, ma l'informazione deve ancora arrivare (infinite hop count). **Alcune stelle che vediamo potrebbero essere già diventate buchi neri.**
>Per questo Bellman-Ford si usa in reti non troppo grandi, mentre la famiglia dei protocolli link state può lavorare su reti più grandi. Ci sono delle modifiche ai distance vector che rendono meno grave questo comportamento.
>Oltre al loop fittizio c'è la **bad news propagation**: le notizie peggiori (es. un link che cade) arrivano in ritardo.

>[!question] Approfondimento
>Una delle modifiche è lo **split horizon** (usato da RIP v2): un router **non annuncia** a un vicino le rotte che ha imparato proprio da quel vicino. Così due router non si rimandano a vicenda una rotta ormai non valida, aumentandone il costo a ogni scambio fino a "infinito" (conteggio all'infinito).

>[!question] Osservazione
>- Nell'implementazione distribuita un nodo che conosce solo un grafo **parziale** ha comunque un costo ottimale rispetto a ciò che conosce, e lo aggiorna man mano che arrivano informazioni dai vicini.
>- Un nodo vede solo ciò che gli dicono i vicini, quindi **non percepisce direttamente i cambiamenti** della rete; con il link state invece ogni variazione viene diffusa a tutti i nodi.

Ogni router mantiene, oltre alla tabella di instradamento, una struttura dati, detta distance vector, per ogni sua linea attiva. Il distance vector contiene informazioni ricavate dalle tabelle di instradamento dei router collegati all'altro estremo della linea. Il distance vector è un insieme di coppie \[indirizzo-distanza], la distanza è espressa tramite metriche classiche, quali numero di hop e costo.
Il calcolo delle tabelle di routing avviene tramite la fusione (merge) di tutti i distance vector associati alle linee attive di un router.

Tutte le volte che un router modifica la sua tabella di routing, la invia ai router adiacenti (cioè direttamente connessi alla stessa rete) sotto forma di pacchetto distance vector.

Ciascun router apprende tramite un protocollo di neighbor greetings le informazioni relative ai nodi adiacenti: invio di pacchetti di HELLO su base periodica. Gli intervalli sono più ridotti rispetto agli intervalli di invio di pacchetti distance vector.

Quando un router memorizza un distance vector nella sua struttura dati locale, verifica se sono presenti variazioni rispetto al distance vector precedentemente memorizzato: in caso affermativo ricalcola le tabelle di instradamento fondendo tutti i distance vector delle linee attive.
I pacchetti che arrivano senza variazioni servono solo al **mantenimento** della rete, quindi l'algoritmo viene riapplicato **solo se il nuovo distance vector contiene cambiamenti**. Questo non influisce sull'invio: i pacchetti distance vector vengono comunque inviati periodicamente, anche se poi chi li riceve può non rieseguire l'algoritmo.

![[Protocolli-distance-vector-schema.svg|center]]

Il protocollo DV prevede che il router operi così:
1. quando riceve un messaggio (distance vector) da un router adiacente, confronta ogni coppia (destinazione, costo) con il contenuto della sua tabella di routing e:
	- se la destinazione **non è in tabella**, crea una nuova entry per la nuova destinazione
	- se la destinazione è in tabella e il **next hop è il router adiacente** che ha fatto l'annuncio, aggiorna il costo ed il next hop nella entry
	- se la destinazione è in tabella e il costo indica un **percorso migliore**, aggiorna il costo e il next hop nella entry
2. ad intervalli regolari trasmette ai router adiacenti un messaggio (distance vector) che riporta tutte le coppie (destinazione, costo) contenute nella tabella di routing

>[!question] Osservazione
>Non serve mantenere il percorso completo verso ogni destinazione: bastano **destinazione, next hop e costo**. Il distance vector ha una riga per ogni rete della configurazione (vettore $L_x$ qui sotto), quindi cresce con il numero di destinazioni e non con il numero di hop dei cammini.

##### Notazioni
Ogni nodo $x$ mantiene al suo interno tre vettori:
$$
W_x = \begin{bmatrix} w(x,1) \\ \vdots \\ w(x,M) \end{bmatrix}
\qquad
L_x = \begin{bmatrix} L(x,1) \\ \vdots \\ L(x,N) \end{bmatrix}
\qquad
R_x = \begin{bmatrix} R(x,1) \\ \vdots \\ R(x,N) \end{bmatrix}
$$
- $W_x$: **vettore dei costi** uscenti dal nodo
- $L_x$: **vettore delle distanze** minime verso le altre reti
- $R_x$: **vettore next hop** verso le altre reti

dove:
- $M$: numero di reti a cui il nodo $x$ è direttamente connesso
- $w(x,i)$: costo associato al ramo uscente dal nodo $x$ verso la rete $i$ ($1 \le i \le M$)
- $N$: numero di reti nella configurazione
- $L(x,j)$: stima della lunghezza del cammino minimo dal nodo $x$ alla rete $j$ (**distance vector**)
- $R(x,j)$: next-hop router nel cammino a minima lunghezza dal nodo $x$ alla rete $j$

##### Algoritmo
- Ogni nodo applica l'algoritmo di [[Algoritmi#Bellman-Ford|Bellman-Ford]] in modo distribuito
- Periodicamente (circa **30 s**) ogni nodo scambia il suo distance vector $L_x$ con quelli dei nodi vicini
- Sulla base delle informazioni contenute in tutti i distance vector ricevuti, il nodo $x$ aggiorna i suoi vettori così:
$$
L(x,j) = \min_{y \in A} [L(y,j) + w(x, N_{xy})] \qquad R(x,j) = y
$$
dove $A$ è l'insieme dei nodi vicini al nodo $x$ e $N_{xy}$ è la rete che interconnette i nodi $x$ e $y$ ($y$ è il vicino che realizza il minimo).
#### Link state
Un protocollo di tipo **Link State** (LS) assume che ogni router disponga della **mappa completa della rete**, su cui calcola gli instradamenti ottimali con l'algoritmo di [[Algoritmi#Dijkstra|Dijkstra]].
- La mappa della rete è costruita direttamente dai router tramite i **Link State Packet** (LSP).
- Quando un router si attiva, determina il costo dei link su ciascuna delle sue interfacce di rete.
- Ogni router, tramite protocolli di **neighbor greetings**, apprende la propria situazione locale (indirizzi delle sottoreti connesse e dei router direttamente raggiungibili, cioè dei nodi adiacenti).
	- Come nel distance vector: se per un po' non ricevo gli HELLO di un vicino, lo considero perso e aggiorno la tabella. Il numero di HELLO mancati necessario a rimuovere un vicino è configurabile.
- Le informazioni di adiacenza sono incluse in un LSP che viene inviato a **tutti gli altri router** della rete.

Il LSP generato da ogni router contiene:
- identificativo del router che emette il LSP
- stato di ogni link connesso al router
- identità di ogni vicino connesso all'altro estremo del link
- costo del link
- **numero di sequenza** del LSP, che serve a distinguere le diverse versioni emesse dallo stesso router e scegliere la più recente: se circola un LSP con numero di sequenza precedente a uno già accettato, lo si scarta perché contiene informazioni vecchie.

Ogni router contiene un **LSP database** in cui memorizza il LSP più recente generato da ogni router; da questo database ogni router si costruisce una mappa della rete con i costi associati, cioè la topologia su cui applicare Dijkstra. La condizione per avviare Dijkstra è aver ottenuto le informazioni di tutti i nodi.

Il LSP database (la mappa logica della rete) **non è ancora la tabella di instradamento**, ma è un'informazione necessaria e sufficiente perché un router la calcoli:
- ogni router calcola la sua tabella di instradamento **indipendentemente** dagli altri, applicando alla mappa l'algoritmo di Dijkstra (o **SPF**, *Shortest Path First*), che trasforma una rete (grafo) in una rete ad **albero** scegliendo i percorsi a costo più basso, con radice nel router che applica l'algoritmo;
- da questo albero si estraggono, per ogni destinazione, il **next hop** e il **costo totale** del percorso.

>[!check] Esempio: LSP database
>>[!multi-column]
>>
>>>[!blank]
>>>![[Protocolli-link-state-grafo.svg|center|260]]
>>
>>>[!blank]
>>>| Router | LSP |
>>>|---|---|
>>>| A | B/2 |
>>>| B | A/2 D/3 E/2 |
>>>| C | D/1 |
>>>| D | B/3 C/1 G/1 |
>>>| E | B/2 F/5 G/2 |
>>>| F | E/5 H/4 |
>>>| G | D/1 E/2 H/1 |
>>>| H | F/4 G/1 |
>
>Ogni riga è il LSP di un router (vicino/costo). Il database è **replicato su ogni router**: non è riferito al singolo nodo sorgente, è la mappa dell'intera rete, uguale per tutti; ciò che cambia da router a router è l'albero che ognuno ci calcola sopra.

>[!check] Esempio: tabella di routing di B
>>[!multi-column]
>>
>>>[!blank]
>>>![[Protocolli-link-state-albero-B.svg|center|260]]
>>
>>>[!blank]
>>>| Destinazione | Linea |
>>>|---|---|
>>>| A | L1 |
>>>| C | L2 |
>>>| D | L2 |
>>>| E | L3 |
>>>| F | L3 |
>>>| G | L3 |
>>>| H | L3 |
>
>In rosso l'albero dei cammini minimi con radice in B; $L_1, L_2, L_3$ sono le linee di B verso A, D ed E.

>[!question] Osservazione
>Differenza con il distance vector: lì i router **cooperano per calcolare le tabelle** di instradamento; qui cooperano per **mantenere aggiornata la mappa** della rete, poi ognuno calcola la propria tabella in modo autonomo.

- In caso di variazioni significative sullo stato dei link, il router invia un **nuovo LSP** in rete. Quindi c'è l'invio periodico come nel distance vector, ma anche un invio **triggerato** da certe condizioni:
	- cambia un peso di un collegamento
	- viene aggiunto un nuovo nodo alla rete (manderà un HELLO packet)
	- cade un nodo/un collegamento (un altro nodo apprende questo da un numero definito di HELLO mancati)
	- 
- Un aspetto critico è la **sincronizzazione** tra i router: se i router hanno LSP database diversi, sono possibili dei **loop**.
##### Operazione di un router
>[!important] Flooding
>Il **flooding** ("inondazione") è una tecnica di diffusione in cui un nodo, ricevuto un pacchetto, lo **ritrasmette su tutti i suoi link** (tranne quello da cui è arrivato). Così il pacchetto raggiunge **tutti i nodi della rete** senza bisogno di tabelle di instradamento. Per evitare che circoli all'infinito, ogni nodo inoltra solo i pacchetti che non ha già visto (es. LSP con numero di sequenza nuovo).

- Il LSP è trasmesso in **flooding** su tutti i link del router.
- Il flooding è pensato per assicurare la diffusione più rapida possibile delle variazioni di topologia.

![[Protocolli-link-state-operazione-router.svg|center]]

Il flooding è **selettivo**, non cieco: il LSP viene ritrasmesso su tutte le interfacce **tranne quella da cui è arrivato** (es. A riceve da D, non c'è bisogno di rimandarlo a D).

![[Protocolli-flooding.svg|center]]

Nel passo 2 A sta solo **inoltrando** il LSP di D, non le sue informazioni: poi A creerà il suo LSP che verrà a sua volta inviato a tutti. Ogni router deve ricevere almeno un LSP per ogni nodo della rete: il meccanismo è molto più oneroso, ma tipicamente **converge prima**.

#### Distance vector vs Link state
>[!multi-column]
>
>>[!important] Distance vector
>>- ogni router invia le informazioni di routing ai **router adiacenti**
>>- l'informazione trasmessa è una **stima** del costo verso tutte le reti
>>- l'informazione è trasmessa su **base periodica** regolare
>>- un router determina il next hop con l'algoritmo di **Bellman-Ford distribuito** sulle stime dei costi ricevute
>
>>[!important] Link state
>>- ogni router invia le informazioni di routing a **tutti gli altri router**
>>- l'informazione trasmessa è il **valore esatto** del costo dei link verso le reti adiacenti
>>- l'informazione è trasmessa **quando avviene un cambiamento**
>>- un router costruisce prima una descrizione della **topologia** della rete e poi usa un algoritmo di routing qualsiasi per calcolare il next hop (tipicamente **Dijkstra**)

## IPv6
>[!protocollo] IPv6
>**IPv6** (*Internet Protocol version 6*, RFC 2460) è la nuova versione del protocollo [[#IPv4|IP]]: ha uno spazio di indirizzamento molto più grande (indirizzi di **128 bit** invece di 32), un'intestazione fissa di 40 byte estendibile con degli *extension header* e supporta in modo nativo autoconfigurazione, sicurezza e mobilità.

### Perché un nuovo protocollo
Un indirizzo IPv4 è composto da 4 byte, quindi si possono gestire al massimo $2^{32}$ indirizzi pubblici. Gli indirizzi di [[Modello TCP IP#Classi di indirizzi IP|classe]] A e B sono pochi e difficili da gestire (parte host troppo grande), quelli di classe C a volte hanno una parte host troppo piccola: tra classe C e classe B c'è un salto molto grande (da 254 a circa 65.000 host).
La IANA ha praticamente esaurito gli indirizzi di classe C e di classe B.

Già alla fine degli anni '80 si iniziava a pensare a IPv6 per il timore di esaurire gli indirizzi; negli anni '90 si arriva alla decisione di implementarlo.
Nel frattempo sono nate delle tecniche che permettono di mitigare il problema, come il [[Modello TCP IP#Indirizzi privati|NAT]]: con la coppia indirizzo-porta un solo indirizzo IPv4 pubblico può servire circa 65.000 host.

Il problema della scarsità degli indirizzi è stato quindi risolto a prescindere, ma è rimasta l'esigenza di un protocollo più performante: IPv6, nato come protocollo "di emergenza", è diventato il nuovo standard, con uno spazio di indirizzamento molto più grande (indirizzi di **128 bit**) che vuole risolvere il problema alla radice.

IPv4 è nato prima di internet come la conosciamo oggi: è disordinato, ha un header di lunghezza variabile, campi di cui non è chiaro il ruolo (es. non si sa se il time to live si misura in hop o in tempo) e non è stato pensato per la sicurezza. IPv6 invece, essendo stato pensato dopo, nasce con i requisiti chiari.

>[!important] Caratteristiche
>Avendo 128 bit di indirizzo:
>- reale **connettività globale**
>- non più reti o host nascosti (non servono gli indirizzi privati)
>- tutti gli host possono essere raggiungibili e quindi fare da "server" (es. il peer-to-peer diventa molto più agevole)
>- è possibile usare sistemi di sicurezza punto-punto

>[!check] Vantaggi
>1. **Pulito**, con intestazione limitata al necessario, e con uno **spazio di indirizzamento immenso** $\implies$ non c'è bisogno di nascondere gli indirizzi, ogni host può avere un indirizzo pubblico. Si possono anche stabilire **connessioni cifrate** tra due nodi (con IPv4 si può, ma con più difficoltà: IPv6 lo supporta in modo nativo).
>2. **Autoconfigurazione**: in IPv4 un PC collegato a un cavo LAN va configurato (indirizzo, maschera, server DHCP…). Con IPv6 si fa **plug and play**: senza inserire alcun dato il nodo può comunicare subito con tutti i nodi della sua rete, per poi passare all'interlocuzione con il router, che gli dà le informazioni per terminare l'autoconfigurazione (indirizzo globale).
>	- **Multihoming**: un dispositivo può connettersi attraverso reti diverse, con indirizzamenti diversi (es. azienda con sedi diverse)
>	- **Renumbering**: se si vuole cambiare il piano di indirizzamento (es. da 2 a 3 subnet), in IPv4 bisogna ridefinire maschere, blocchi ecc.; in IPv6 esistono procedure automatiche in cui i router si accordano tra loro (per questo gli operatori usano IPv6 nel core)
>3. **Intestazione efficiente ed estensibile**:
>	- meno campi e dimensione fissa $\implies$ efficienza di routing (si alleggerisce il lavoro dei router) e migliori prestazioni
>	- all'occorrenza si possono aggiungere delle [[#Extension header|estensioni]], solo quando servono
>	- non è possibile **frammentare** i pacchetti in transito: l'esigenza ci potrebbe essere, ma prima di stabilire un flusso si individua il collo di bottiglia ($\min_i MTU_i$) e ad origine i pacchetti sono dimensionati su quella MTU. Si appesantisce il lavoro di mittente e destinatario ma si sollevano i router dall'onere di frammentare, ed è eliminato il problema della perdita di un singolo frammento
>4. Maggiore utilizzo del **multicast**, che sostituisce il broadcast
>5. **Mobilità** dei nodi: in IPv4, se un host si sposta in un'altra rete, il suo vecchio indirizzo non lo raggiunge più (il routing è geografico); grazie alle estensioni di header ([[#Routing (43)|routing]] e [[#Destination options (60)|destination options]]) in IPv6 un nodo mantiene il suo indirizzo ovunque si trovi (Mobile IPv6)
>6. Uso più **efficiente** della rete

>[!warning] Problemi
>È impensabile sostituire da un giorno all'altro tutti gli apparati con apparati che supportano IPv6: infatti **IPv4** è ancora immensamente utilizzato (vedi [[#Convivenza con IPv4|convivenza con IPv4]]).

>[!check] Esempio (renumbering)
>L'Unical ha un indirizzo di classe B, `160.97.x.y`, partizionato in tante subnet: ad esempio al DIMES sono assegnate le sottoreti da `160.97.24` a `160.97.29`, usate per la rete wireless, del personale, dei laboratori, dei server. Se si volesse cambiare questa numerazione con IPv4 bisognerebbe riconfigurare tutto a mano (o quasi), con IPv6 le procedure di renumbering lo fanno in automatico.

### Convivenza con IPv4
Il problema fondamentale: in periferia, quando si implementa una LAN, si usa ancora IPv4 (è più facile da gestire, le macchine e gli apparati sono sempre stati IPv4). Pensare di switchare da un giorno all'altro non poteva avere successo: le aziende (o un ente come l'Unical) avrebbero dovuto investire troppi soldi per sostituire tutti gli apparati. Inoltre con il NAT l'esigenza di cambiare è diventata meno pressante.

Nel tempo quindi IPv4 e IPv6 **convivono pacificamente**:
- in periferia (le "foglie" della rete) è rimasto IPv4
- IPv6 si sta diffondendo nel **core** della rete, ad esempio nelle reti degli operatori che interconnettono centrali e server farm

Come ultimo step nella trasmissione delle informazioni si passa da IPv6 a IPv4 per raggiungere le foglie della rete (gli operatori portano la connettività ai clienti in IPv4).

### Formato dell'header
Rispetto a [[#Formato dell'unità dati|IPv4]] **IHL, identification, flag, fragment offset e header checksum non sono più presenti** in IPv6: non servono più perché l'header ha lunghezza fissa e i router non frammentano.
L'header IPv6 è di **40 byte** (senza le extension header).
![[Protocolli-IPv6-header.svg|center|620]]
- **Version** (4 bit)
  vale 6, distingue IPv4 da IPv6: a un dispositivo basta leggere i primi bit del pacchetto per capire come gestirlo
- **Traffic class** (8 bit)
  esigenze relative alla qualità del servizio, identifica la priorità del pacchetto (simile al TOS di IPv4): es. traffico urgente o traffico che non deve perdere dati. Possibili applicazioni:
  - differenziare il traffico immesso nella rete di un ISP da un suo cliente
  - l'ISP può modificare questo campo per tutti i pacchetti in uscita verso altre reti, per assegnare una classe di servizio concordata con altri ISP
- **Flow label** (20 bit)
  identifica un flusso (es. di un'applicazione): permette di riconoscere i pacchetti che appartengono a uno stesso flusso, per distinguerli o metterli assieme. Serve a supportare la qualità del servizio (servizi integrati/differenziati), mentre IPv4 non garantisce nulla: es. un router può far passare prima un flusso urgente e ritardare quelli senza esigenze temporali.
- **Payload length** (16 bit)
  è il total length di IPv4, ma conta solo i dati: non abbiamo bisogno di sapere quanto è lungo l'header, è fisso. Misura pacchetti al massimo di 64 KB; con l'opzione **jumbo payload** (vedi [[#Hop-by-hop options (00)|hop-by-hop]]) il pacchetto può essere ben più grande
- **Next header** (8 bit)
  puntatore alla prossima estensione dell'header, se presente; le estensioni possono essere più di una e si puntano a cascata. Se dopo c'è un protocollo di livello superiore, i valori sono compatibili con quelli del campo protocol di IPv4
- **Hop limit** (8 bit)
  è il time to live di IPv4: definisce quanti salti può fare il pacchetto prima di considerarlo non più consegnabile (e scartarlo)
- **Source address** (128 bit = 16 byte)
- **Destination address** (128 bit = 16 byte)

### Extension header
Il payload di IPv6 trasporta i segmenti TCP o UDP che arrivano dall'alto. Senza estensioni, nel campo next header c'è un codice che fa capire che subito dopo ci sono i dati (es. next header = TCP).
Le extension header sono il nuovo modo di implementare le opzioni: si aggiungono dopo l'header di base. Quando si aggiunge un'estensione viene indicata nel campo next header dell'header principale (non c'è scritto "routing", ma il codice che lo identifica); a sua volta l'estensione ha un suo campo next header che dice cosa c'è dopo.
Le estensioni possono essere zero, una o più di una: se sono più di una sono **concatenate** (*daisy chain*).

```
[IPv6 header | NH = TCP]     [TCP header + dati]
[IPv6 header | NH = Routing] [Routing header | NH = TCP] [TCP header + dati]
[IPv6 header | NH = Routing] [Routing header | NH = ESP] [ESP header | NH = TCP] [TCP header + dati]
```

Identificativi delle estensioni (next header):

| Codice | Header |
|---|---|
| 00 | Hop-by-hop options |
| 43 | Routing |
| 44 | Fragment |
| 51 | Authentication |
| 60 | Destination options |
| 50 | Encapsulating security payload |
| 58 | ICMPv6 |
| 59 | nessun next header |
| xx | protocolli di livello più alto, come per IPv4 |

#### Hop-by-hop options (00)
C'è bisogno di spedire informazioni che devono essere lette **da ogni nodo** lungo il percorso del pacchetto. Opzioni usate:
- **router alert**: mandare un avviso a tutti i router del cammino
- **jumbo payload**: spedire pacchetti più grandi di quelli previsti dallo standard, lo si fa sapere a tutti i router del percorso
#### Routing (43)
- Simile all'opzione **loose source route** di IPv4 (vedi le options di [[#Formato dell'unità dati|IPv4]])
- Indica una lista di router che devono essere obbligatoriamente attraversati prima di arrivare a destinazione
- L'header è valutato solo dai router specificati: ognuno di questi aggiorna la destinazione del pacchetto con l'indirizzo IPv6 del prossimo router della lista (migliora le prestazioni rispetto a IPv4)
- È usato per la mobilità (**Mobile IPv6**) e il **multihoming**: un nodo può mantenere il suo indirizzo a prescindere da dove si trovi

>[!check] Esempio (mobilità)
>Il prof ha un indirizzo dell'Unical e va per un periodo in Cina. Se il suo interlocutore sa in quale rete si trova, scrive nel routing header "prima di arrivare all'Unical passa da questo router": il pacchetto va prima lì, il router sa che il nodo è in mobilità ed è registrato lì, quindi non lo rimanda all'Unical ma lo consegna al vecchio indirizzo. (Il meccanismo reale è più complesso.)
#### Fragment (44)
Usato **soltanto dall'host mittente per l'host destinatario**: i router non frammentano più.
Se si incontra un collo di bottiglia (una MTU più piccola) IPv4 frammenta e va avanti; in IPv6 invece il router blocca il pacchetto, lo scarta e rinvia indietro un messaggio di errore che descrive il collo di bottiglia. Il mittente quindi frammenta il pacchetto e rispedisce i frammenti.
Se i frammenti incontrano un altro collo di bottiglia vengono scartati e il processo si ripete, fino a quando i frammenti riescono ad arrivare a destinazione.

IPv6 prevede:
- una **MTU minima di 1280 byte** (68 byte in IPv4): i link senza questa capacità devono gestire frammentazione e riassemblaggio a livello data-link
- che ogni nodo implementi una procedura di **Path MTU Discovery** (non strettamente necessario)
- per inviare pacchetti più grandi della massima MTU consentita si usano i fragment header
#### Destination options (60)
Trasporta informazioni opzionali che saranno valutate **solo dal destinatario** e non dai nodi intermedi.
Usato per supportare la mobilità (Mobile IPv6): se il mittente sapesse che mi trovo in una posizione diversa metterebbe un routing header verso la nuova destinazione, ma per saperlo lo devo informare. Gli invio quindi un pacchetto con questa estensione, al cui interno inserisco l'indirizzo da usare nel routing header, in modo da far andare il pacchetto verso la nuova destinazione. Insieme al routing header risolve il problema del routing "triangolare".
Può occupare 2 posizioni nella daisy chain: prima del routing header (elaborata dai router specificati) o alla fine (elaborata solo dalla destinazione), vedi [[#Ordine delle estensioni|ordine]].
#### Authentication (51) e ESP (50)
Supporto nativo alla sicurezza. Tutte le implementazioni di IPv6 *dovrebbero* garantire il supporto alla sicurezza, in realtà non è così.
- **Authentication header** (51)
  fornisce l'autenticazione: consente di verificare che l'indirizzo del mittente sia autentico e che il pacchetto non sia stato alterato durante il percorso. Il destinatario ha la certezza di ricevere i dati da chi dichiara di averli spediti
- **Encapsulating security payload** (ESP, 50)
  consente di cifrare le informazioni scambiate tra mittente e destinatario: definiti un algoritmo e una chiave di cifratura, solo il destinatario autorizzato sarà in grado di leggere il pacchetto, chi lo intercetta no. Come in IPv4 ha due modalità: **transport** o **tunnel** (es. collegare due reti remote con un tunnel totalmente cifrato)

>[!question] Osservazione
>Negli anni passati c'era una forte opposizione alla diffusione di IPv6, soprattutto da parte degli Stati Uniti, per motivi di sicurezza nazionale: se chiunque può cifrare il traffico in modo nativo, le agenzie (es. NSA) non riescono più a intercettare le informazioni.
#### Ordine delle estensioni
La concatenazione delle estensioni avviene (dovrebbe avvenire) in questo ordine:

| Header | Chi lo elabora |
|---|---|
| IPv6 | |
| Hop by hop | ogni nodo |
| Destination | ogni router specificato nel routing header |
| Routing | specifica la lista di router da attraversare |
| Fragmentation | nodo destinazione |
| Authentication | nodo destinazione (dopo il riassemblaggio) |
| Security (ESP) | cifra il contenuto di tutto ciò che segue |
| Destination | solo il nodo destinazione |
| Upper layer | payload vero e proprio (TCP, UDP, …) |

Quindi un pacchetto IPv6 ha sempre l'intestazione fissa di 40 byte, poi le estensioni solo se servono, altrimenti si passa direttamente al payload.

### Indirizzi IPv6
IPv4 = 32 bit, IPv6 = 128 bit: non 4 volte il numero di indirizzi, ma **4 volte il numero di bit**.
- $2^{128} \approx 3{,}4 \cdot 10^{38}$ nodi indirizzabili (massimo teorico)
- $10^{30}$ indirizzi per ogni persona del pianeta
- in realtà, con la stessa efficienza di assegnazione della rete IPv4, avremmo circa $10^{33}$ indirizzi IPv6
#### Notazione
`X:X:X:X:X:X:X:X`: 8 campi da 16 bit in notazione esadecimale, divisi da `:`.
- non è case sensitive: `2001:0000:1234:0000:0000:00D0:ABCD:0532` = `2001:0000:1234:0000:0000:00D0:abcd:0532`
- gli 0 a sinistra di ogni campo si possono omettere (un campo `0000` diventa `0`): `2001:0:1234:0:0:D0:ABCD:532`
- campi consecutivi di soli 0 si possono omettere lasciando solo `::` (in mezzo ci sono campi di soli 0, quanti ne servono per arrivare a 8 campi): `2001:0:1234::D0:ABCD:532`
- `::` si può usare **solo una volta**, altrimenti non si sa quanti zeri ci sono in ciascun punto: `2001::1234::C1C0:ABCD:876` non è valido

```
2001:760:2:0:0:0:0:0 => 2001:760:2::
FF02:0:0:0:0:0:0:1   => FF02::1
0:0:0:0:0:0:0:1      => ::1
0:0:0:0:0:0:0:0      => ::
```

Gli indirizzi IPv6 negli URL devono essere scritti tra **parentesi quadre** (se non è tra parentesi quadre è un indirizzo IPv4):
`http://[2001:1:4F3A::206:AE14]:8888/index.html`
I programmi che usano gli URL (browser ecc.) sono stati modificati, ma è scomodo per gli utenti: si usa soprattutto per scopi diagnostici. Come in IPv4 è più comodo usare il nome di dominio (DNS).
#### Tipologie di indirizzi
- **Unicast**: indirizzi di nodi, identificano un'interfaccia
- **Multicast**: indirizzi di gruppi di nodi
- **Anycast**: indirizzi di servizi (novità rispetto a IPv4), un servizio che può rispondere da diverse parti: più nodi possono offrire lo stesso servizio e alla richiesta risponde quello più conveniente

>[!check] Esempio (anycast)
>Il servizio DNS è offerto da tanti server sparsi per il mondo: un server vicino e uno in Canada darebbero la stessa risposta, ma conviene rivolgersi a quello più vicino (tempi più brevi, meno strada). Se la richiesta è inviata a un indirizzo anycast invece che a un server specifico, arriva al server più comodo.
#### Architettura degli indirizzi
Il tipo di indirizzo si riconosce dal prefisso (da calcolare sui primi 16 bit, es. `2000`–`3FFF` $\to$ `0010 0000 0000 0000` – `0011 1111 1111 1111`: prefisso `001`).

| Prefisso | Hex | Size | Allocazione |
|---|---|---|---|
| 0000 0000 | 0000–00FF | 1/256 | Reserved |
| 0000 0001 | 0100–01FF | 1/256 | Unassigned |
| 0000 001 | 0200–03FF | 1/128 | NSAP |
| 0000 010 | 0400–05FF | 1/128 | Unassigned |
| 0000 011 | 0600–07FF | 1/128 | Unassigned |
| 0000 1 | 0800–0FFF | 1/32 | Unassigned |
| 0001 | 1000–1FFF | 1/16 | Unassigned |
| **001** | **2000–3FFF** | 1/8 | **Aggregatable**: IANA to registries |
| 010, 011, 100, 101, 110 | 4000–CFFF | 5/8 | Unassigned |
| 1110 | D000–EFFF | 1/16 | Unassigned |
| 1111 0 | F000–F7FF | 1/32 | Unassigned |
| 1111 10 | F800–FBFF | 1/64 | Unassigned |
| 1111 110 | FC00–FDFF | 1/128 | Unassigned |
| 1111 1110 0 | FE00–FE7F | 1/512 | Unassigned |
| **1111 1110 10** | **FE80–FEBF** | 1/1024 | **Link-local** |
| **1111 1110 11** | **FEC0–FEFF** | 1/1024 | **Site-local** |
| **1111 1111** | **FF00–FFFF** | 1/256 | **Multicast** |

La maggior parte dello spazio è ancora non assegnata.
#### Indirizzi unicast
Gli indirizzi unicast sono associati a un'interfaccia:
- **Unspecified**
  `0:0:0:0:0:0:0:0` o semplicemente `::`, indica l'assenza di indirizzo: si usa quando non si conosce il proprio indirizzo e si riempie il campo mittente di zeri. Può essere usato nella richiesta iniziale DHCP per ottenere il mio indirizzo e nella Duplicate Address Detection (DAD). Come `0.0.0.0` in IPv4 (`::/0` indica la rotta di default)
- **Loopback**
  `0:0:0:0:0:0:0:1` o semplicemente `::1`, identifica il nodo stesso: è il localhost di IPv4 (`127.0.0.1`). Per controllare se lo stack IPv6 funziona: `ping6 ::1`
- **IPv4 compatible**
  la coesistenza tra IPv4 e IPv6 non è scontata (es. se devo inviare un pacchetto da un nodo IPv4 a un nodo IPv6, che indirizzi scrivo?), per gestirla nascono degli indirizzi speciali. Permettono di inserire indirizzi IPv4 in indirizzi IPv6: i primi **96 bit sono a 0**, negli ultimi 32 si appende l'indirizzo IPv4. Utilizzati per la transizione IPv4-IPv6
  `0:0:0:0:0:0:192.168.0.1` = `::192.168.0.1` (in esadecimale `::C0A8:1`)
- **IPv4 mapped**
  permettono di definire indirizzi IPv6 per nodi che supportano **solo IPv4**: i primi **80 bit sono a 0**, i successivi **16 a 1** (`FFFF`), gli ultimi 32 sono l'indirizzo IPv4. Anche questi per la transizione IPv4-IPv6
  `0:0:0:0:0:FFFF:192.168.0.1` = `::FFFF:192.168.0.1` (in esadecimale `::FFFF:C0A8:1`)
- **Indirizzi scoped**: link-local e site-local, con range d'azione limitato al link o al site (vedi [[#Link-local e site-local|sotto]])
- **Aggregatable global**: gli indirizzi globali, i veri indirizzi pubblici visibili da qualunque parte

>[!question] Osservazione
>Nelle slide 37 e 38 la forma esadecimale di `192.168.0.1` è scritta `C0A8:1E01`, ma `1E01` corrisponde a `30.1` (`0x1E` = 30): `192.168.0.1` in esadecimale è `C0A8:0001`, quindi `::C0A8:1` e `::FFFF:C0A8:1`.
#### Subnet prefix e host identifier
Un indirizzo unicast IPv6 si compone di due parti:

| Subnet prefix (64 bit) | Host identifier (64 bit) |
|---|---|
| `XXXX:XXXX:XXXX:XXXX` | `XXXX:XXXX:XXXX:XXXX` |

Mentre in IPv4 net id e host id hanno lunghezze diverse (classi, CIDR), qui la separazione è **fissa e netta**: 128 bit divisi esattamente in due parti uguali.
Il subnet prefix (net id) deve essere assegnato da qualcuno: assegnare un indirizzo pubblico a un'organizzazione significa assegnarle solo questa parte. La parte host id invece (come in IPv4) è lasciata alla libertà di chi gestisce il nodo, e può essere scelta:
- manualmente
- a partire dal MAC address dell'interfaccia, ricalcolato per essere usato come parte host (**EUI-64**)

**Formato EUI-64**
L'interface ID identifica univocamente un'interfaccia (deve essere univoco su un link) e può essere ricavato dall'identificatore **EUI-64**, evoluzione del [[#Indirizzi MAC|MAC address]]: identifica produttore e numero di serie di un'apparecchiatura, ma con 64 bit invece di 48.
Esiste una procedura per passare dall'EUI-48 (MAC address) all'EUI-64: si divide il MAC address nei due set da 24 bit (produttore e seriale) e in mezzo si inserisce la sequenza `FF-FE` (`11111111 11111110`, una serie di 1 conclusa da uno 0). Per ottenere l'interface ID si complementa poi il bit **U/L** (7° bit del primo byte).
```
IEEE 802 Address   cccccc00 cccccccc cccccccc xxxxxxxx xxxxxxxx xxxxxxxx
EUI-64 Address     cccccc00 cccccccc cccccccc 11111111 11111110 xxxxxxxx xxxxxxxx xxxxxxxx
Interface ID       cccccc1c cccccccc cccccccc 11111111 11111110 xxxxxxxx xxxxxxxx xxxxxxxx
```

>[!check] Esempio
>MAC address: `00-AA-00-3F-2A-1C`
>EUI-64: `00-AA-00-FF-FE-3F-2A-1C`
>complementando U/L: `02-AA-00-FF-FE-3F-2A-1C`
>in notazione IPv6: `02AA:00FF:FE3F:2A1C`

**Privacy**
Così però l'interface ID resta sempre lo stesso (anche se il prefisso cambia nel tempo) e l'indirizzo IPv6 permette di **tracciare** un utente: il problema c'era già con gli indirizzi IPv4 statici, ma il MAC address è più associabile alla persona.
Inoltre se faccio viaggiare in internet un indirizzo che contiene l'indirizzo fisico della mia macchina sto comunicando un'informazione che può essere usata contro di me: chi volesse fingersi me potrebbe costruire pacchetti con il mio indirizzo come mittente (**spoofing**).
Questa ipotesi è stata quindi abbandonata quasi subito: oggi l'host id si scrive comunque prendendo il MAC dell'interfaccia, ma **rielaborandolo** con un algoritmo che ne costruisce una variazione abbastanza casuale (RFC 3041: stringa pseudocasuale di 64 bit, il cui seed è un'elaborazione dell'indirizzo MAC).
Non è più garantita l'univocità, ma la probabilità che nello stesso link (stesso prefisso) due macchine generino lo stesso host id è praticamente pari a 0.
#### Link-local e site-local
Il net id si usa anche per definire link e site:
- un **link** è una rete fisica unica, ad esempio una LAN (anche VLAN o WLAN) o un collegamento punto-punto; i nodi sullo stesso link sono detti **neighbor** (vicini)
- un **site** è un gruppo di link gestiti da un'unica autorità, es. il campus di un'università (parallelo IPv4: site = rete/AS, link = sottoreti del site, es. Unical = site e le LAN dei dipartimenti = link)

Si chiamano **scoped address** (novità di IPv6) perché hanno un raggio d'azione diverso: il link è più piccolo del site.

>[!multi-column]
>
>>[!important] Link-local
>>- scope = link locale (LAN, VLAN)
>>- esiste e ha senso solo ed esclusivamente dentro quel link, non può essere instradato fuori (alternativa agli indirizzi privati di IPv4)
>>- configurato **automaticamente** su ogni interfaccia, usando l'interface identifier
>>- fornisce ad ogni nodo un indirizzo IPv6 per iniziare le comunicazioni
>>
>>`FE80:0:0:0:<interface id>`
>>
>>| 10 bit | 54 bit | 64 bit |
>>|---|---|---|
>>| `1111111010` | 0 | interface ID |
>
>>[!important] Site-local
>>- scope = site (una rete di link)
>>- usato solo fra nodi dello stesso site, non fuori (es. Internet): molto simile agli indirizzi privati IPv4
>>- **non** configurato di default
>>- permette un piano di indirizzamento per un intero sito: es. numerare un site prima di connetterlo a Internet, indirizzamento privato (stampanti locali)
>>
>>`FEC0:0:0:<subnet id>:<interface id>`
>>
>>| 10 bit | 38 bit | 16 bit | 64 bit |
>>|---|---|---|---|
>>| `1111111011` | 0 | subnet ID | interface ID |
>>
>>subnet id = 16 bit = 64K subnet

Un nodo in un link genera da sé la parte host id e, dato che il prefisso link-local è fisso, si costruisce il suo indirizzo link-local: a quel punto può comunicare con tutti i nodi della sua LAN. Per questo con IPv6 è facile l'uso **plug and play** della rete. Ogni interfaccia ha il suo indirizzo (es. un PC con bluetooth, Wi-Fi, 5G e NFC si genera 4 indirizzi).

>[!check] Esempio
>`fe80::7f:5ee1:5788:ee3d` (indirizzo link-local del PC di Claudia): prefisso `fe80::/64` e interface ID `007f:5ee1:5788:ee3d`. Non contiene `FF-FE`, quindi non è un EUI-64 ricavato dal MAC ma un identificativo pseudocasuale.

Con l'indirizzo link-local il nodo può poi parlare con l'interfaccia del router che sta sulla sua rete (se la LAN è collegata a internet) e farsi dare il prefisso globale (vedi l'indirizzo multicast *all routers*, [[#Multicast|sotto]]).
Allo stesso modo, conoscendo il subnet ID del site, con l'indirizzo site-local posso comunicare con tutti i nodi del site; con il link-local solo con quelli del mio link.

>[!attention] AGGIUNTA
>Gli indirizzi site-local (`FEC0::/10`) sono stati in seguito deprecati (RFC 3879) e sostituiti dagli *unique local address* `FC00::/7`. Non è nelle slide.

Site-local e link-local sono quindi indirizzi privati che lavorano a livello di site o di link. Se voglio uscire dal site devo passare agli indirizzi **aggregatable global**.
#### Aggregatable global
Sono gli indirizzi con validità globale, assegnati dalla IANA (come in IPv4, la IANA distribuisce gli indirizzi ai registri). La politica di assegnazione è ancora in discussione, al momento è usata una policy provvisoria:
- **/23** Regional Registries (RIR)
- **/32** Local Internet Registries
- **/48** Site $\to$ $2^{16}$ = 65536 subnet per site
- **/64** Link

![[Protocolli-IPv6-allocazione.svg|center|600]]

>[!check] Esempio (Italia)
>La IANA gestisce `2001::/16`; RIPE NCC (il RIR europeo) ha ottenuto 4 blocchi /23: `2001:0600::/23`, `2001:0800::/23`, `2001:0A00::/23`, `2001:1400::/23`.
>Il GARR (il consorzio che gestisce la connettività di università e centri di ricerca italiani) ha ricevuto da RIPE NCC il blocco `2001:0760::/32` e lo ripartisce con prefissi /48 tra i consorziati (es. CASPUR, Roma Tre, l'Unical). Ogni università usa i 16 bit da 48 a 64 per indirizzare le sue subnet, gli ultimi 64 sono dell'host.
#### Multicast
Multicast = uno a tanti, ha la stessa semantica del multicast di IPv4, cambia il formato.
**IPv6 non prevede l'indirizzo broadcast**: al suo posto si usano gli indirizzi multicast, soprattutto nei link locali. Gli scoped address sostituiscono il TTL di IPv4 (limitano fin dove arriva il pacchetto).

`FF<flags><scope>::<group id>`

| 8 bit | 4 bit | 4 bit | 112 bit |
|---|---|---|---|
| `11111111` (FF) | flag | scope | group ID |

- **flag**: 0 permanente / 1 temporaneo
- **scope**: node (1), link (2), site (5), organization (8), global (E)
- **group ID**: identifica un gruppo multicast in un dato scope

>[!check] Esempio (group ID All-Nodes = 1)
>- `FF01::1`: tutte le interfacce sullo stesso nodo
>- `FF02::1`: tutte le interfacce sullo stesso link
>- `FF05::1`: tutte le interfacce sullo stesso site
>- `FF0E::1`: tutte le interfacce su internet $\to$ semantica di broadcast totale. Nella pratica è **disabilitato** (i router lo bloccano) per evitare attacchi DoS: una macchina qualsiasi potrebbe inviare pacchetti a tutto il mondo. È come il `255.255.255.255` di IPv4, disabilitato anche lì.

Alcuni indirizzi multicast riservati:

| Indirizzo | Scope | Tipo |
|---|---|---|
| `FF01::1` | node | All Nodes |
| `FF02::1` | link | All Nodes |
| `FF01::2` | node | All Routers |
| `FF02::2` | link | All Routers |
| `FF05::2` | site | All Routers |
| `FF02::1:FFXX:XXXX` | link | Solicited-Node |

Quando un nodo vuole comunicare con tutti i router del suo link (es. per conoscere il prefisso globale) invia a `FF02::2` e gli risponderà uno dei router; per tutti i router del site usa `FF05::2`.
#### Anycast
- Non sono distinguibili dagli indirizzi unicast: sono indirizzi unicast assegnati a un insieme di interfacce (normalmente di nodi diversi)
- Ai nodi deve essere detto esplicitamente che gli si sta assegnando un indirizzo anycast
- Indicano il server più vicino a un mittente: il pacchetto si ferma al primo server (es. DNS) che incontra
- Alcuni indirizzi anycast sono riservati per usi specifici: router subnet, Mobile IPv6 home-agent discovery
#### Indirizzi di un host
Un host può possedere più indirizzi IPv6. Deve riconoscere come propri:
- un indirizzo link-local per ogni interfaccia
- gli indirizzi unicast/anycast assegnati (manualmente o automaticamente), almeno un unicast globale che lo identifica nella rete
- l'indirizzo di loopback
- l'indirizzo del gruppo multicast All-Nodes
- gli indirizzi Solicited-node multicast per ogni indirizzo unicast/anycast assegnato
- gli indirizzi multicast di tutti gli altri gruppi di cui fa parte (se opportunamente configurato)

Questi indirizzi sono ripetuti per ognuna delle sue interfacce, perché ognuna appartiene a un link (e quindi a un site): il nodo deve saper processare tutti i pacchetti che arrivano a uno qualsiasi di questi indirizzi.
#### Selezione dell'indirizzo
Un nodo può usare vari prefissi di rete, quindi può avere più indirizzi IPv6 sulla stessa interfaccia (anche più indirizzi globali). Quale usa come sorgente e destinazione di un flusso? La scelta si fa principalmente con queste regole:
- **usare lo scope giusto** in base alla destinazione (il più piccolo possibile): se il destinatario è sul mio link uso il link-local, se è nel mio site il site-local, se è in un altro site il globale
- **usare l'indirizzo più simile a quello di destinazione** (IPv4 o IPv6): se il destinatario è un nodo solo IPv4 si cerca di usare IPv4; se non si può, IPv6 con indirizzi IPv4 compatibili, e viceversa

L'algoritmo di scelta può essere sovrascritto dallo stack o dall'applicazione. Tutto questo lo gestisce lo stack protocollare del nodo (hardware e software), che implementa entrambi gli stack IPv4 e IPv6 o uno solo dei due.
## ARP e RARP
>[!protocollo] ARP e RARP
>**ARP** (Address Resolution Protocol, RFC 826) e **RARP** (Reverse Address Resolution Protocol, RFC 903) sono protocolli di supporto a [[#IPv4|IP]] che si occupano della **traduzione degli indirizzi**:
>- **ARP**: dato un [[Modello TCP IP#Indirizzamento|indirizzo IP]] restituisce l'indirizzo fisico (di livello 2) associato
>- **RARP**: dato un indirizzo fisico restituisce l'indirizzo IP associato
>
>Sono usati sia dagli **host** che dai **router**.

### Perché serve una traduzione
Nel [[Modello TCP IP]] il [[Modello TCP IP#Livello di accesso alla rete (livello 1)|livello di accesso alla rete]] non è definito: chi realizza una rete è libero di usare qualunque tecnologia di livello 2.
Il protocollo IP ([[Modello TCP IP#Livello di rete (livello 2)|livello 2 TCP/IP]]) è invece il **linguaggio comune** di internet: si può connettere qualsiasi tipo di rete, a patto che in mezzo ci sia un router con le interfacce adatte.
L'obiettivo del livello rete è quindi far comunicare reti con tecnologie **eterogenee**, e la forza di internet sono proprio i protocolli di traduzione.

Ogni nodo della rete ha certamente un indirizzo IP, ma il livello di collegamento non capisce gli indirizzi IP. Gli indirizzi di livello 2 che contraddistinguono un sistema nell'ambito della sottorete dipendono dalla tecnologia:
- [[#Indirizzi MAC|indirizzi MAC]] nelle LAN (es. indirizzo Ethernet della scheda di rete)
- identificatori di [[Reti di telecomunicazioni#Circuito virtuale|circuito virtuale]] (X.25, Frame Relay, ATM)
- numero telefonico

>[!multi-column]
>
>>[!important] Indirizzo MAC
>>Legato alla scheda di rete: non cambia in qualunque posto venga usato il computer (struttura OUI + numero progressivo, vedi [[#Indirizzi MAC]]).
>
>>[!important] Indirizzo IP
>>Ha struttura **gerarchica** (parte rete, parte host) e natura **geografica**: deve cambiare quando l'host si sposta in un'altra rete.

Ogni tecnologia ha il suo indirizzo fisico e il suo modo di assegnarlo: gli indirizzi IP sono noti, mentre gli indirizzi fisici cambiano da rete a rete. Nasce quindi la necessità di **tradurre** indirizzi logici in indirizzi fisici e viceversa.

**Imbustamento di IP su LAN**
Quando un datagramma IP scende al livello 2 viene inserito nel campo dati della trama: il payload della [[Reti di telecomunicazioni#Informazioni utente e di controllo, PDU, SAP|PDU]] MAC è la PDU IP. L'header della trama contiene però gli indirizzi MAC di destinazione e sorgente, che il livello IP non conosce.
Se un flusso di dati attraversa $n$ reti diverse, a ogni hop il pacchetto IP viene decapsulato e incapsulato in una trama diversa ([[Reti di telecomunicazioni#Incapsulamento/decapsulamento|incapsulamento/decapsulamento]]).

![[Protocolli-ARP-imbustamento.svg|center|560]]

>[!question] Problema
>Conoscendo l'indirizzo IP del destinatario, come si ricava il suo indirizzo fisico nella sottorete?

La funzionalità di ARP e RARP è legata unicamente alla rete a cui è collegato il calcolatore: **ogni sottorete usa i suoi protocolli ARP/RARP**, perché le sottoreti sono potenzialmente tutte eterogenee.
ARP e RARP fanno da **cuscinetto** tra indirizzi IP e indirizzi fisici: nell'architettura vista a lezione sono collocati nello strato **3b**, tra IP (strato 3c) e le tecnologie di rete sottostanti.

### Mapping tra indirizzi
La traduzione può essere effettuata in maniera:
- **statica**
  ogni nodo contiene una tabella, inserita a mano, che associa a ogni indirizzo IP un indirizzo fisico. È un'operazione altamente inefficiente, soprattutto se la rete varia nel tempo
- **dinamica**
  la tabella viene costruita automaticamente tramite il protocollo ARP. Contiene indirizzo IP, indirizzo fisico e tempo di vita della voce (valore tipico 20 min)

Nel mapping dinamico bisogna distinguere il tipo di rete:
>[!multi-column]
>
>>[!protocollo] Broadcast ARP
>>Usato nelle reti [[Reti di telecomunicazioni#Topologia di rete|broadcast]] (LAN): si sfrutta la possibilità di inviare una trama **broadcast**, ascoltata da tutti i nodi. Se un nodo si guasta la rete continua a funzionare normalmente.
>
>>[!protocollo] ARP server
>>Usato nelle reti **non broadcast** (es. ATM): un server mantiene la tabella di associazione e viene interrogato ogni volta che serve risolvere un indirizzo. Il mapping è dinamico perché le macchine possono *registrarsi* presso il server.

>[!bug] Limiti dell'ARP server
>- l'indirizzo dell'ARP server deve essere noto a tutte le macchine della rete
>- se c'è un solo server e si guasta non si riesce più a risolvere nessun indirizzo (problema di **affidabilità**)
>- se ci sono più server nascono problemi di coordinamento tra di essi

### Broadcast ARP
Il nodo A vuole inviare un datagramma al nodo B, che appartiene alla stessa rete IP. A conosce il proprio indirizzo IP e fisico e l'indirizzo IP di B, ma **non l'indirizzo fisico di B**, che gli serve per imbustare la trama.
>[!protocollo] Funzionamento
>1. A invia in broadcast una **ARP request** che contiene il proprio indirizzo fisico e logico e l'indirizzo IP di B ("chi è l'host B?")
>2. tutti i nodi ascoltano la richiesta, ma solo B riconosce il proprio indirizzo IP e risponde ad A con una **ARP reply** che contiene il suo indirizzo fisico
>3. A ha ora tutti gli elementi per inviare a B una trama dedicata (non broadcast)

![[Protocolli-ARP-request-reply.svg|center|660]]

>[!important] ARP cache
>Al termine della procedura A e B annotano nella propria **ARP cache** la coppia indirizzo IP - indirizzo fisico dell'altro: da questo momento se B vuole parlare con A non deve rieseguire il protocollo. Prima di ogni comunicazione si consulta la cache e solo se l'indirizzo non c'è si invia una ARP request.

- Essendo la rete broadcast, **tutti** i nodi che vedono passare la request scoprono gli indirizzi del mittente e li annotano nella cache, anche se non sono interessati alla comunicazione; lo stesso vale per la reply e gli indirizzi di B. È sufficiente che ogni nodo abbia comunicato almeno una volta perché tutti abbiano la tabella completa.
- La cache è **volatile**: allo scadere di un timer la coppia viene eliminata e le richieste ripartono. Internet è altamente dinamica: lo stesso indirizzo IP può essere associato nel tempo a schede con indirizzi fisici diversi, quindi una voce vecchia potrebbe non essere più veritiera.

>[!bug] ARP funziona solo nella rete locale
>I router **non inoltrano** le trame broadcast di livello 2: se ogni ARP request venisse inoltrata, si genererebbe una valanga di richieste broadcast su tutte le reti. Per comunicare con un nodo di un'altra rete serve il [[#Proxy ARP]].

### Pacchetto ARP
![[Protocolli-ARP-pacchetto.svg|center|660]]

- **Hardware type** (2 byte)
  tipo di rete: a ogni LAN è associato un numero (Ethernet $= 1$)
- **Protocol type** (2 byte)
  protocollo di livello rete (IPv4 $=$ `0800` in esadecimale)
- **Hardware size** (1 byte)
  lunghezza in byte dell'indirizzo fisico (Ethernet $= 6$). Serve perché tecnologie eterogenee hanno indirizzi fisici di lunghezza diversa
- **Protocol size** (1 byte)
  lunghezza in byte dell'indirizzo IP (IPv4 $= 4$)
- **Operation** (2 byte)
  distingue ARP request ($1$) da ARP reply ($2$)
- **Indirizzo fisico del mittente** (6 byte per Ethernet)
- **Indirizzo IP del mittente** (4 byte per IPv4)
- **Indirizzo fisico del destinatario**
  **vuoto** nelle ARP request, perché è proprio l'informazione cercata
- **Indirizzo IP del destinatario** (4 byte per IPv4)

**Incapsulamento**
ARP **non** si appoggia su IP: il pacchetto ARP viene inserito direttamente nel campo dati della trama di livello 2 (header | pacchetto ARP | FCS), e l'header della trama indica che il contenuto è un pacchetto ARP (campo type, vedi [[#802.3 vs Ethernet]]).
- Nella ARP request la trama è inviata all'indirizzo di **broadcast** di livello 2 (tipicamente tutti 1), perché deve essere elaborata da tutte le macchine. La richiesta contiene gli indirizzi di livello 2 e 3 del mittente, così chi risponde sa a chi inviare la reply.
- Nella ARP reply vengono riempiti **tutti** i campi; in particolare compare l'indirizzo di livello 2 di chi risponde, cioè l'informazione richiesta.

### Come decide l'host
Come fa A a sapere se B è nella propria sottorete? Attraverso la **netmask**.
>[!important] ARP: ricapitolando
>L'host esegue un **AND logico** tra l'indirizzo IP della destinazione e la propria netmask:
>- se il risultato è l'indirizzo della propria sottorete, invia una ARP request per risolvere l'indirizzo della destinazione
>- altrimenti il pacchetto va inviato al **router di default**: se il suo indirizzo MAC non è noto, l'host invia una ARP request per risolvere l'indirizzo IP del router

### Proxy ARP
Se un host della rete 1 vuole comunicare con un host della rete 2 (di cui conosce l'indirizzo IP), la ARP request non riceve risposta, perché il router non la inoltra.
Soluzioni:
1. **proxy ARP**: il router che interconnette le due reti è configurato per rispondere alle ARP request per gli host della rete 2. L'host sorgente salva nella cache la corrispondenza tra l'IP dell'host remoto e l'indirizzo fisico del router
2. l'host sorgente si accorge (tramite la [[#Come decide l'host|netmask]]) che la destinazione è su una rete remota e invia il messaggio all'indirizzo locale di default, cioè il router; in questo caso il router non deve conoscere già la corrispondenza, ma può inviare a sua volta una ARP request nella rete 2

>[!protocollo] Proxy ARP
>L'host A non sa che B si trova su una rete remota e invia una ARP request come se B fosse nella sua sottorete. Il router R intercetta la richiesta e risponde al posto di B con il **proprio indirizzo fisico**: R "fa credere" ad A di essere il destinatario e poi inoltra il datagramma verso B (usando a sua volta ARP).
>Il router ha 2 indirizzi IP, 2 indirizzi MAC (due adattatori) e 2 moduli ARP.

![[Protocolli-proxy-ARP.svg|center|600]]

### RARP
RARP esegue la procedura inversa: associa un indirizzo IP a un indirizzo fisico. È usato all'**accensione** dai sistemi che conoscono l'indirizzo fisico della propria interfaccia ma non il proprio indirizzo IP:
- sistemi senza disco rigido, che non possono "ricordare" il loro indirizzo IP (il boot avviene da una ROM con le informazioni minime installate dal produttore e l'immagine del sistema operativo viene scaricata da un file server remoto)
- sistemi a cui non è stato assegnato un indirizzo IP e che si connettono a internet tramite un ISP

>[!protocollo] Funzionamento
>1. l'host (che deve avere un client RARP) invia una **RARP request** contenente il proprio indirizzo fisico, con indirizzo di destinazione tutti 1 (*limited broadcast*)
>2. un **server RARP**, che deve essere presente nella sottorete, cerca il mapping nel suo file di configurazione e risponde con una **RARP reply** in **unicast** contenente l'indirizzo IP dell'host

Il **pacchetto RARP** è uguale al [[#Pacchetto ARP]], con le differenze:
- **Operation**: RARP request ($3$), RARP reply ($4$)
- **indirizzo IP del mittente** e **indirizzo IP del destinatario** sono vuoti nelle RARP request

>[!question] Osservazione
>Oggi RARP non si usa più: se una scheda di rete non conosce il proprio indirizzo IP lo richiede a un **server DHCP**. Il problema è quindi risolto a livello applicativo.

### ARP spoofing
ARP è vitale per il funzionamento di internet ed è quindi un bersaglio per gli attaccanti.
>[!bug] Debolezze di ARP
>- la tabella ARP viene aggiornata a ogni ARP reply ricevuta
>- le richieste non vengono tracciate
>- gli annunci ARP non sono autenticati
>- le macchine si fidano l'una dell'altra
>
>Una macchina "canaglia" (*rogue*) può quindi fingersi un'altra macchina (**spoofing**).

**Attacco**: la macchina malevola invia, senza che ci sia stata una richiesta, una ARP reply che associa il **proprio** indirizzo fisico all'indirizzo IP della vittima. Chi la riceve aggiorna la cache e da quel momento invia all'attaccante i pacchetti destinati alla vittima (**intercettazione**). In una rete broadcast la reply falsa viene memorizzata da tutti i nodi.

**Poisoned ARP cache (man in the middle)**
*es.* l'attaccante `192.168.1.106` (MAC `00:11:22:33:44:03`) avvelena le cache di due host:
- invia a `192.168.1.1` (MAC `00:11:22:33:44:01`) il messaggio "`192.168.1.105` is at `00:11:22:33:44:03`"
- invia a `192.168.1.105` (MAC `00:11:22:33:44:02`) il messaggio "`192.168.1.1` is at `00:11:22:33:44:03`"

Nelle cache dei due host l'indirizzo IP dell'altro è ora associato al MAC dell'attaccante: tutti i dati scambiati passano per l'attaccante, che si trova nel mezzo della comunicazione.

![[Protocolli-ARP-poisoning.svg|center|540]]

>[!important] Contromisure
>- **voci statiche** nella cache: risolvono il problema, ma sono quasi impossibili da gestire
>- controllo delle **occorrenze multiple dello stesso MAC** (un MAC associato a più indirizzi IP, come nell'esempio)
>- **software di rilevamento**: Anti-arpspoof, Xarp, Arpwatch

## ICMP
>[!protocollo] ICMP
>**ICMP** (*Internet Control Message Protocol*, RFC 792) è un protocollo **senza connessione** di supporto a IP. Nella pila TCP/IP si trova **a lato** di IP (nella tabella dell'[[Modello TCP IP#Architettura|architettura]] è affiancato a IP), ma anche **sopra** IP, perché i suoi messaggi viaggiano dentro datagrammi IP. Dal punto di vista logico potrebbe sembrare un protocollo del livello superiore (tra rete e trasporto), ma in realtà aiuta IP a funzionare, quindi appartiene al **livello di rete**.

ICMP è **parte integrante di IP** ed è incluso in ogni sua implementazione:
- i messaggi ICMP viaggiano in rete come il traffico utente, **incapsulati** nella parte dati di un datagramma IP: da questo punto di vista ICMP starebbe *sopra* IP;
- i messaggi sono gestiti dal **software IP**, non dagli applicativi utente, e sono scambiati tra entità IP remote: da questo punto di vista starebbe *sotto* IP.

ICMP è quindi un **sub-strato** di IP (trasporta messaggi tra due entità IP), ma funzionalmente sta **sopra** IP, perché i suoi messaggi ne governano il funzionamento.

ICMP è usato dai **router** per:
- segnalare ai sistemi coinvolti eventuali **situazioni anomale**;
- controllare il trasferimento delle informazioni (in modo semplificato, on/off);
- effettuare **misure di prestazioni**: su ICMP si basano utility come il ping (vedi sotto), che fanno capire se un nodo è raggiungibile o quali dispositivi intermedi si attraversano.

>[!question] Protocolli con e senza connessione
>- **Con connessione**: la comunicazione avviene solo se prima c'è un accordo, cioè la comunicazione deve essere accettata (come una chiamata: se non risponde non c'è accordo).
>- **Senza connessione** (*connectionless*): la comunicazione avviene senza alcun accordo tra mittente e destinatario (come una lettera spedita).
>
>IP è connectionless: i pacchetti sono inviati senza un accordo con il destinatario. Anche ICMP è connectionless.

### Possibili anomalie
Il tipo di messaggio inviato dà informazioni sull'anomalia:
- un router non riesce a instradare o a consegnare un datagramma (ad es. non trova il destinatario: prima di cestinare il pacchetto manda un messaggio ICMP al mittente per indicare che la comunicazione è fallita);
- un dispositivo di rete non funziona correttamente o non funziona del tutto (incluse le linee di collegamento);
- l'host di destinazione è temporaneamente o permanentemente disconnesso dalla rete;
- il contatore del *Time to Live* arriva a zero;
- i router o le linee intermedie sono talmente congestionati da non poter gestire il traffico in transito.

### Notifica degli errori
**Solo notifica**
ICMP segnala l'errore al sistema di origine, ma **non** dice come rimediare: è l'origine che collega la segnalazione al programma applicativo per risolvere il problema.

**Solo all'origine**
La notifica va solo al router o all'host che ha originato il datagramma, non ai sistemi intermedi: il datagramma contiene solo gli indirizzi di mittente e destinazione, non la strada percorsa. Se la causa è un sistema intermedio, ICMP non può identificarla.

### Formato del messaggio ICMP
Il messaggio ICMP è incapsulato nel campo dati del datagramma IP (*IP Data*), dopo l'intestazione IP.

![[Protocolli-ICMP-formato.svg|center|606]]
- **Tipo** e **Codice**: identificano il tipo di messaggio ICMP;
- **Checksum**: controllo di errore sul messaggio;
- **Dati dipendenti dal tipo** ($*$): la motivazione dell'errore notificato, cioè informazioni su come trovare il pacchetto che l'ha causato (messaggi di errore) oppure informazioni che dipendono dal tipo di richiesta (messaggi di richiesta di informazioni);
- **ICMP data** (lunghezza variabile): intestazione e primi $8$ byte di dati del datagramma originale.

### Messaggi e datagrammi
**Per datagramma**
Ogni messaggio ICMP riguarda uno **specifico datagramma** (IP è senza connessione) e ne contiene un identificativo.

**No errori su errori**
Non si generano messaggi ICMP per errori causati da datagrammi che trasportano a loro volta ICMP: è l'unica differenza nel trattamento di questi datagrammi.

### Messaggi ICMP
In base al valore del campo Tipo si ha un messaggio (un errore) diverso:

| **Tipo** | **Descrizione**              | **Tipo** | **Descrizione**                  |
| -------- | ---------------------------- | -------- | -------------------------------- |
| 0        | Echo Reply                   | 12       | Parameter Problem for a Datagram |
| 3        | Destination Unreachable      | 13       | Timestamp Request                |
| 4        | Source Quench                | 14       | Timestamp Reply                  |
| 5        | Redirect (change a route)    | 15       | Information Request              |
| 8        | Echo Request                 | 16       | Information Reply                |
| 11       | Time Exceeded for a Datagram | 17       | Address Mask Request             |
|          |                              | 18       | Address Mask Reply               |

#### Echo Request / Reply
Un host che vuole sapere se un altro è raggiungibile e attivo invia un Echo Request verso quella destinazione (con dati casuali o prefissati; si possono scegliere lunghezza dei dati e numero di messaggi). L'ICMP della destinazione risponde con un Echo Reply rimandando gli stessi dati, così il richiedente può anche stimare ritardo minimo, medio e massimo e integrità dei dati.
##### Ping
Invia uno o più pacchetti verso una destinazione e misura l'**RTT**, cioè quanto tempo passa tra la sorgente e l'interfaccia raggiunta. Se ne mandano più di uno per avere una statistica più stabile (minimo, massimo e medio) e calcolare le latenze. Serve a capire se una destinazione è **raggiungibile**, ma la diagnosi è debole:
- la destinazione può essere raggiungibile ma **protetta**: un *firewall* o l'amministratore che ha disabilitato la risposta bloccano il ping. In passato una mancata risposta poteva voler dire che la destinazione era davvero irraggiungibile (fisicamente); può succedere ancora, ma non c'è modo di distinguerlo dalla protezione;
- la risposta richiede che funzionino sia l'andata sia il ritorno: una mancata risposta non dice **dove** sia il problema (decine di cause possibili). Si migliora facendo ping da sorgenti diverse, per capire se la destinazione è protetta o non collegata.

Il ping si usa anche per fare attacchi, anche se ci sono strumenti migliori.

##### Traceroute
Ricostruisce la **strada** dei pacchetti verso una destinazione, per capire su quale collegamento c'è un problema. È un ping modificato (*incrementale*): invia un pacchetto con **TTL $=1$**, il primo router porta il TTL a 0, scarta il pacchetto e risponde con un ICMP **Time Exceeded**, rivelando il proprio indirizzo. Si ripete con TTL $=2$, $3$, … finché si raggiunge la destinazione: ogni pacchetto fa un passo in più del precedente, e il TTL finale dice quanti hop servono. Anche qui la diagnosi non è sempre efficace, ad es. se andata e ritorno seguono percorsi diversi e un nodo solo sul ritorno è guasto.

#### Destination Unreachable
Un router informa il mittente che non riesce a instradare un datagramma, con il motivo: rete o host non raggiungibili o sconosciuti, frammentazione necessaria ma vietata dal bit DF ([[#Frammentazione/aggregazione|frammentazione]]), rete o host non raggiungibili con il tipo di servizio richiesto, divieto amministrativo, ecc.

#### Source Quench (rallentamento)
La destinazione avvisa la sorgente che il traffico supera le sue capacità; di solito ne genera uno per ogni datagramma scartato, con il suo identificativo. La sorgente riduce il numero di datagrammi inviati finché non ne riceve più, poi torna gradualmente al ritmo originale. Con l'evoluzione del TCP è caduto in disuso: i messaggi ICMP occupano banda e aggraverebbero la congestione, che si preferisce gestire nel livello di trasporto ([[#Controllo di congestione|controllo di congestione]]).

#### Redirect
Un router avvisa l'host sorgente che la strada scelta non è la migliore o è sbagliata, e gli indica un percorso alternativo: integra l'aggiornamento delle tabelle di instradamento e permette agli host di imparare nuove strade. Normalmente lo ricevono solo gli host, non i router.

#### Time Exceeded
Il router che vede esaurirsi il *Time to Live* di un datagramma lo elimina e invia questo messaggio alla sorgente (il TTL evita che un datagramma giri in un anello o resti in rete troppo a lungo).

#### Parameter Problem
Errori nell'intestazione di un datagramma (un difetto nel software dell'host o di un router attraversato).

#### Timestamp Request / Reply
Richiesta e risposta dell'ora: nel messaggio viaggiano i marcatori temporali dell'istante in cui la macchina sorgente ha inviato la richiesta (*originate*), di quello in cui la destinazione l'ha ricevuta (*receive*) e di quello in cui ha spedito la risposta (*transmit*). Così si possono sincronizzare gli orologi dei due host con precisione accettabile.

#### Information Request / Reply
Usati in origine per ottenere l'indirizzo Internet della propria rete; oggi si usano RARP e BOOTP ([[#ARP e RARP|ARP e RARP]]).

#### Address Mask Request / Reply
L'host chiede ai router la maschera di sottorete ([[Modello TCP IP#Subnetting|subnetting]]).

# Livello trasporto (livello 4)
Equivalente TCP/IP: [[Modello TCP IP#Livello di trasporto (livello 3)|livello di trasporto]]
Teoria del livello: [[Modello ISO OSI#Livello trasporto (livello 4)]]

## UDP
>[!protocollo] UDP
>L'**UDP** (*User Datagram Protocol*, RFC 768) è il protocollo di trasporto **più semplice**: usa il servizio di comunicazione e le funzionalità di IP facendo colloquiare processi remoti, e deve solo garantire il **mapping tra processi applicativi e livello di trasporto** (non orientato alla connessione).

[[Modello TCP IP#Livello di trasporto (livello 3)|Internet checksum]] (calcolo e verifica del campo checksum UDP)
### Funzioni
UDP aggiunge due funzionalità a quelle di IP:
- l'**indirizzamento** delle applicazioni, cioè il de/multiplexing delle informazioni tra le varie applicazioni tramite il concetto di porta ([[Modello TCP IP#Indirizzamento SAP e porte|indirizzamento]]);
- un **blando controllo d'errore sull'header** dei messaggi, cioè una checksum (opzionale) per verificare l'integrità dei dati. È “blando” perché non è obbligatorio e il controllo del messaggio è demandato al livello applicativo.

### Servizio
>[!important] Servizio offerto da UDP
>UDP fornisce un servizio di tipo **datagram**, che **non garantisce la consegna** e non esercita nessun controllo sul flusso e riordinamento delle unità informative emesse dall'applicazione:
>- **connectionless** (pacchetti fuori sequenza): non serve concordare una sessione con la destinazione, si inviano direttamente i pacchetti;
>- **non affidabile** (pacchetti persi): si invia e basta, senza preoccuparsi dell'arrivo dei segmenti; con una logica *best effort* come quella di IPv4, la perdita di un pacchetto non può essere rilevata;
>- **senza controllo di flusso** (saturazione del ricevitore): se i segmenti sono inviati troppo velocemente non c'è modo di sapere se il destinatario riesce a gestirli. Il destinatario lento può scartarli perché non riesce a bufferizzarli, ma il mittente non lo sa mai e non diminuisce il flusso: non si regola il flusso in base alle risorse del destinatario.
>
>Non prevede meccanismi di **recupero da errori** (ad es. ritrasmissioni in caso di errori o perdite): eventuali meccanismi di ritrasmissione, se necessari, sono gestiti direttamente dall'applicazione.

### Applicazioni
UDP è usato da quegli applicativi che non necessitano di un trasferimento affidabile e per i quali l'overhead dovuto alla fase di apertura di un servizio di trasporto orientato alla connessione non sarebbe giustificato. Tra questi: DNS (*Domain Name System*), NFS (*Network File System*), SNMP (*Simple Network Management Protocol*), RIP (*Routing Information Protocol*).

Se le reti su cui passano i dati hanno tassi di errore molto bassi, l'UDP è una buona scelta: la comunicazione funziona bene e il processo applicativo non degrada, mentre gli eventuali controlli (ad es. sui ritardi) sono demandati ai protocolli di livello applicativo, che hanno un loro modo di garantire la qualità.

UDP è usato anche dai servizi che **non possono tollerare il controllo di flusso** del TCP, come i servizi di trasporto di flussi *stream* (voce o video, traffico multimediale), dove UDP è più leggero seppur meno affidabile. In questo caso di solito alle funzionalità di UDP si aggiungono quelle del protocollo **RTP** (*Real Time Protocol*), che ha come compito principale quello di aggiungere all'header UDP la **numerazione dei pacchetti** e il **time-stamp**.

### Pacchetto UDP
UDP accetta dal livello superiore dati **senza vincoli sulla loro lunghezza**, eventualmente li frammenta e li invia in datagrammi IP distinti. Come ogni segmento di trasporto, viaggia come dati di un datagramma IP (incapsulamento in [[Modello TCP IP#Indirizzamento SAP e porte|indirizzamento]]).

### Formato del segmento UDP

L'unità dati UDP (*datagramma utente*) ha **lunghezza variabile**, viene imbustata in IP e indirizzata con il campo *Protocol* pari a **17**. L'intestazione UDP è lunga **8 byte**, contro i 20 byte dell'intestazione TCP.

![[Modello TCP IP-trasporto-6.svg|center]]
L'header occupa due righe da 32 bit (8 byte) (sotto ci sono i dati dell'applicazione). Le due porte identificano i processi, *length* e *checksum* servono al controllo.

#### Port number (16 bit ciascuno)
Indirizzi delle porte **sorgente** e **destinazione**.

#### Length (16 bit)
Lunghezza in byte del datagramma UDP (**header $+$ dati**): il valore minimo è 8 byte, quando la parte dati è vuota. L'informazione è **ridondante**: l'header UDP ha lunghezza fissa di 8 byte, quindi la lunghezza della parte dati si potrebbe ricavare dal campo *Total length* dell'header IP sottraendo la lunghezza dell'header IP e gli 8 byte dell'header UDP.

#### Checksum (16 bit)
Campo **opzionale** per il controllo di errore: quando non si usa (in reti altamente affidabili) si riduce il carico di processamento di un datagramma. Ma siccome IP non fa controllo di errore sui dati, la checksum è l'**unico strumento** per verificare che i dati siano giunti a destinazione correttamente.

La checksum copre **tutto il datagramma utente UDP** (header e dati) e anche il cosiddetto **pseudo-header**, che è considerato solo ai fini del calcolo della checksum ma **non viene trasmesso** a destinazione. Lo pseudo-header è costituito da alcuni campi dell'header IP: gli indirizzi IP sorgente e destinazione (32 bit ciascuno), il campo Protocol (8 bit) che identifica il protocollo UDP, più la lunghezza del datagramma utente UDP (16 bit) e 8 bit di padding per avere una lunghezza totale multipla di 16 bit. Il calcolo segue l'[[Modello TCP IP#Livello di trasporto (livello 3)|Internet checksum]].

![[Protocolli-UDP-1.svg|center]]
La figura mostra i 96 bit dello pseudo-header: le due righe di indirizzi IP e una riga con padding (zeri), Protocol e lunghezza UDP. Non fanno parte del datagramma: sono ricostruiti da sorgente e destinazione solo per calcolare la checksum.

La checksum applicata allo pseudo-header permette di verificare che il datagramma sia giunto **alla destinazione corretta**: il solo controllo sull'header UDP non fornirebbe questa garanzia, perché non contiene l'informazione sul sistema di destinazione. Se uno di questi dati fosse sbagliato, non si arriverebbe mai al processo destinazione (si è sbagliata la macchina oppure le informazioni di controllo).

La checksum UDP ripete un controllo già fatto al livello 2: è il prezzo dell'[[Modello ISO OSI|isolamento dei livelli]].

### UDP e congestione
>[!multi-column]
>
>>[!blank]
>>La figura mostra il trasmettitore (TX) che invia a un ricevitore (RX) lungo l'asse del tempo; lo spessore delle frecce è la velocità di invio. Il TX parte **a piena velocità**; quando ha meno dati da inviare la velocità scende; quando i dati aumentano di nuovo la rete si congestiona e parte dei pacchetti viene **persa**. Dato che l'RX non manda alcun **feedback**, il sovraccarico del ricevitore non viene notificato e UDP **non riduce il carico** (il *packet rate*) neppure in congestione.
>
>>[!blank]
>>![[Protocolli-UDP-2.svg|center|650]]


## TCP
>[!protocollo] TCP
>Il **TCP** (*Transmission Control Protocol*) è un protocollo **“con connessione”** che fornisce un servizio **affidabile end-to-end** tra coppie di processi su host remoti. Il TCP effettua funzioni di:
>- indirizzamento di uno specifico utente all'interno di un host (multiplazione e de-multiplazione delle informazioni);
>- trasferimento di un flusso informativo continuo e bi-direzionale (*byte stream*), ma non strutturato, tra host remoti (funzione di *segmentation & reassembly*);
>- gestione delle connessioni;
>- controllo e recupero di errore;
>- controllo di flusso;
>- controllo di congestione;
>- riordinamento delle unità informative.

Rispetto all'UDP il TCP fa molte più cose, quindi ha bisogno di più **strutture dati** e più **informazioni di controllo** (header di almeno 20 byte contro gli 8 dell'UDP).

### Formato del segmento TCP

L'header è lungo **20 byte** se il campo opzioni non viene utilizzato. Il campo dati può essere vuoto (segmenti di acknowledgment, di connessione, ecc.). Il TCP usa un **unico formato** sia per l'informazione d'utente sia per l'informazione di servizio (apertura e chiusura della connessione, controllo di errore e di flusso).

![[Modello TCP IP-trasporto-7.svg|center]]
Le prime cinque righe (20 byte) sono sempre presenti, *Options* e *Padding* compaiono solo se servono. Il campo *Control* racchiude i sei bit di controllo (URG, ACK, PSH, RST, SYN, FIN); i campi SN e RN (numeri di sequenza e di riscontro) e *Window* servono ad affidabilità e controllo di flusso.

#### Source Port e Destination Port (16 bit ciascuno)
Definiscono l'indirizzo logico del processo sorgente e del processo destinatario dei dati.

#### Sequence Number – SN (32 bit)
Numero di sequenza in trasmissione: contiene il numero di sequenza del **primo byte** di dati contenuti nel segmento, a partire dall'inizio della sessione. Se $SN=m$ e il segmento contiene $n$ byte, il prossimo SN sarà $m+n$. Il numero di sequenza è quindi associato al **byte iniziale**, non al segmento.

#### Acknowledgement Number – RN (32 bit)
Numero di sequenza in ricezione: nei segmenti in cui il bit ACK è 1 contiene il numero di sequenza del **prossimo byte** che il ricevitore si aspetta di ricevere. Il riscontro è **cumulativo**: l'ack di un SN $X$ indica che sono stati ricevuti tutti i byte fino a $X$ escluso $X$. Per convenzione l'ack contiene quindi il numero del byte **da ricevere**, non di quello ricevuto: se si è ricevuto fino al byte 10, l'ack contiene 11. In caso di connessioni interattive bidirezionali gli ack sono inviati in *piggybacking* (nei segmenti di risposta che contengono dati di utente). Il meccanismo ricorda quelli del livello 2: ack cumulativo come nel Go-Back-N e piggybacking ([[#Controllo del flusso e ritrasmissione (tecniche ARQ)|tecniche ARQ]]). SN e RN sono usati per il controllo di errore e di flusso.

>[!question] Come SN e ack rendono affidabile il TCP
>Ad ogni byte di dati si assegna un numero di sequenza; in ogni segmento si inserisce l'SN del primo byte contenuto. I segmenti in direzione opposta portano anche un numero di acknowledgment, cioè l'SN del successivo byte atteso dal ricevitore. Quando il TCP trasmette un segmento dati ne conserva una copia in una **coda di ritrasmissione** e fa partire un **timer**; quando riceve l'ack per quei dati cancella il segmento dalla coda, mentre se l'ack non è ricevuto prima della scadenza del time-out il segmento viene **ritrasmesso**. Così il TCP mantiene la corretta sequenza dei segmenti in ricezione.
> %% TODO: la slide aggiunge "prima di inviare una nuova sequenza di byte aspetta che la precedente venga riscontrata", che sembra in contrasto con la finestra scorrevole (sliding window): da verificare col prof. %%

#### Offset (4 bit)
Numero di **parole di 32 bit** contenute nell'intestazione TCP (da Source Port a Padding). L'intestazione non supera i 60 byte (15 parole) ed è multiplo di 32 bit.

#### Reserved (6 bit)
Riservato per usi futuri, contiene zeri.

#### Control bit (6 bit)
Il campo *Control* contiene i **flag**, cioè sei bit di controllo:
- **URG**: vale 1 quando il campo Urgent Pointer contiene un valore significativo; indica dati urgenti, trasmessi al di fuori del controllo di flusso con un meccanismo di segnalazione end-to-end tra processi remoti. A differenza di PSH agisce anche sulla **coda del destinatario**: il segmento ha precedenza su tutto il resto ed è il primo a essere gestito non appena arriva;
- **ACK**: vale 1 quando il campo Acknowledgement Number contiene un valore significativo, cioè quando il segmento porta un riscontro;
- **PSH**: vale 1 quando l'applicazione esige che i dati forniti vengano trasmessi e consegnati all'applicazione ricevente prescindendo dal riempimento dei buffer allocati fra applicazione e TCP e viceversa (di solito il riempimento del buffer scandisce la trasmissione e la consegna dei dati). Il segmento **scavalca la normale coda di invio** del mittente, ma è una forzatura solo lato mittente e non permette di scavalcare tutto il processo;
- **RST**: vale 1 quando un malfunzionamento impone il reset della connessione (la chiude e la riattiva);
- **SYN**: indica l'inizio della connessione; vale 1 solo nel primo segmento inviato durante la fase di sincronizzazione fra le entità TCP (*3-way handshaking*, [[#Gestione della connessione|gestione della connessione]]);
- **FIN**: indica la fine della connessione; vale 1 quando la sorgente ha esaurito i dati da trasmettere.

#### Window (16 bit)
Larghezza della finestra per il controllo di flusso: il TCP ricevente riporta al TCP trasmittente il valore di una “window”, che contiene il numero di byte che, a cominciare dal valore del campo Acknowledgement Number, il TCP ricevente è disposto a ricevere. Il controllo di flusso è orientato al byte ([[#Controllo di flusso|controllo di flusso]]). Con l'**apertura e chiusura della finestra** si gestiscono sia il **controllo di flusso** sia il **controllo di congestione**: l'aumento e la diminuzione della window sono regolati da algoritmi che cambiano in base alla versione del TCP.

#### Checksum (16 bit)
Sequenza che permette al TCP ricevente di verificare la correttezza del segmento; protegge l'**intero segmento** più alcuni campi dell'header IP, cioè uno **pseudo-header di 96 bit**. È il complemento a 1 della somma in complemento a 1 di tutte le word da 16 bit nell'header e nel testo (come l'Internet checksum, [[Modello TCP IP#Livello di trasporto (livello 3)|Internet checksum]]); se un segmento contiene un numero dispari di byte, l'ultimo byte è riempito di zeri a destra (*padding*) per formare una word di 16 bit, e il pad non è trasmesso come parte del segmento.

![[Modello TCP IP-trasporto-8.svg|center]]
Lo pseudo-header ha 12 byte ed è considerato solo per il calcolo della checksum: contiene gli indirizzi IP sorgente e destinazione, il campo Protocol e la lunghezza del segmento. **TCP length** è la lunghezza dell'header TCP più la lunghezza dei dati in byte: non viene trasmessa esplicitamente ma calcolata, e non tiene conto dei 12 byte dello pseudo-header.

#### Urgent Pointer (16 bit)
Indica i dati urgenti all'interno del segmento: contiene il numero di sequenza dell'**ultimo byte** di dati che devono essere consegnati con urgenza al processo ricevente. Tipicamente sono messaggi di controllo che esulano dalla comunicazione in senso stretto; a tale traffico ci si riferisce di solito con il nome di *out-of-band*.

#### Options (lunghezza variabile)
Presenti solo raramente; la più importante è l'MSS. Le più note sono *End of Option List*, *No-operation* e *Maximum Segment Size* (MSS, di default 536 byte). L'**MSS** serve per comunicare al TCP trasmittente la dimensione massima del segmento accettabile in ricezione; il campo è inviato soltanto nella richiesta iniziale di connessione (cioè nei segmenti con bit SYN settato); se non si usa questa opzione è ammessa una qualsiasi dimensione del segmento.

#### Padding (lunghezza variabile)
Contiene sempre degli zeri: serve come riempitivo per far sì che l'intestazione abbia una lunghezza multipla di 32 bit.

### Indirizzamento TCP
Porte, socket e assegnazione dei numeri di porta sono comuni a UDP e TCP: [[Modello TCP IP#Indirizzamento: SAP e porte|indirizzamento]].

### Gestione della connessione

Il TCP è orientato alla connessione: ci sono le fasi di **instaurazione** della connessione, **trasferimento dati** e **abbattimento** (rilascio) della connessione. Prima di iniziare il trasferimento di informazioni verso un utente remoto deve essere instaurata una connessione, tramite un meccanismo di sincronizzazione noto come **three-way handshake** (stretta di mano in 3 fasi).

**Perché serve la sincronizzazione.** IP non è affidabile: i datagrammi possono essere persi, ritardati, duplicati o consegnati fuori sequenza, e il TCP ritrasmette i segmenti persi dopo un certo timeout. La sincronizzazione serve a risolvere le situazioni anomale che ne derivano:
- un segmento appartenente a una “vecchia” connessione può arrivare a un host dopo che tra gli stessi processi è stata instaurata una nuova connessione;
- un host “cade” e perde traccia delle connessioni ancora in atto.

>[!important] Numero di sequenza iniziale (ISN)
>**Obiettivo**: evitare la presenza di segmenti duplicati ritardati (con lo stesso numero di sequenza), cioè assicurarsi che un pacchetto e tutti i suoi riscontri siano “morti” dopo un tempo $T$, il **MSL** (*Maximum Segment Lifetime*). È il TTL di IP a garantire che un segmento non resti troppo a lungo in rete (nelle code dei router), da cui il limite MSL.
>
>**Soluzione**: ogni host usa un **clock** (non sincronizzato con gli altri) che incrementa un contatore binario a passi regolari, con una cadenza che dipende dalla velocità della rete (a 2 Mbit/s è di $4\,\mu$s, cioè $1/(2\text{M}/8)$, l'inverso della velocità in byte/s: ogni $4\,\mu$s si numera un byte).
>- il valore del clock è usato per numerare i byte generati;
>- il contatore deve avere un numero di bit maggiore o uguale a quello dei numeri di sequenza (32 bit);
>- il clock deve continuare a funzionare anche quando l'host va in *crash*.
>
>**Requisiti**: ogni volta che si instaura una nuova connessione l'host trasmittente sceglie in modo **pseudo-casuale** un numero di sequenza iniziale (**ISN**) di 32 bit, pari al valore del suo contatore (tra 1 e $2^{32}=4.294.967.296$). Gli ottetti successivi sono numerati sequenzialmente a partire dall'ISN scelto durante il three-way handshake. Lo spazio dei numeri di sequenza deve essere abbastanza ampio perché, quando i numeri si ripetono, i vecchi datagrammi con lo stesso numero siano già scomparsi dalla rete.

Non si parte da 0 o da 1: sarebbe troppo prevedibile e renderebbe semplici gli attacchi. Sorgente e destinazione si mettono d'accordo anche sull'ISN, che **non è lo stesso** nelle due direzioni (sorgente $\to$ destinazione e destinazione $\to$ sorgente): nell'instaurazione della sessione ciascun host manifesta la volontà di iniziare la comunicazione a partire dal proprio ISN, e fa conoscere anche il proprio spazio di buffer.

Il tempo di permanenza in rete va fissato in modo da evitare che, mentre in una sessione si trasmette un segmento con un certo numero di sequenza, arrivi un segmento molto vecchio con lo stesso numero. I numeri di sequenza crescono della quantità di byte di ogni segmento e, superato il massimo ($2^{32}$), la numerazione ricomincia (è **ciclica**): può capitare di avere lo stesso numero di sequenza anche se appartiene al “giro” precedente. Lo si evita dimensionando l'MSL: la permanenza in rete deve essere minore del periodo con cui si ripete la numerazione.

Dato che i segmenti restano in rete per non più del MSL, si vuole che il **MSL sia minore del tempo di ciclo del clock**. A 2 Mbit/s servono circa $4\,\mu\text{s}\cdot 2^{32}\approx 4{,}7$ ore per compiere un ciclo completo di valori di ISN; anche a 100 Mbit/s il ciclo dura circa 5,7 minuti, comunque molto più del MSL, che è dell'ordine delle decine di secondi (120 s). Si può quindi assumere che l'ISN sia unico. Questo vale sulle reti “classiche”: su reti particolari i discorsi cambiano e 120 s potrebbero non essere adatti. %%skip a lezione (12, slide 7): Bisogna inoltre evitare che i numeri di sequenza vengano assegnati a nuovi segmenti per un tempo $T$ dopo il loro potenziale uso come ISN: ogni segmento occupa uno o più numeri di sequenza nello spazio da 1 a $2^{32}$, e i numeri usati restano “occupati” per MSL secondi dopo un crash (*quiet time*), per essere sicuri che quei segmenti siano scomparsi dalla rete.%%

**Three-way handshake: instaurazione.**
La sincronizzazione consiste nell'invio, da parte di ciascuna entità TCP, del proprio **ISN** e nella ricezione di una conferma dall'altra parte:
1. A $\to$ B   SYN: il mio numero di sequenza è $X$;
2. A $\leftarrow$ B   ACK: il tuo numero di sequenza è $X$;
3. A $\leftarrow$ B   SYN: il mio numero di sequenza è $Y$;
4. A $\to$ B   ACK: il tuo numero di sequenza è $Y$.

I passi 2 e 3 sono **combinati in un unico messaggio**, perciò la procedura è detta **three-way** (o *three-message*) **handshake**.

![[Protocolli-TCP-2.svg|center|896]]
La figura mostra l'apertura della connessione nel tempo (verso il basso): in rosa le primitive tra TCP e livello applicativo (ULP, *Upper Layer Protocol*), in blu i tre segmenti dell'handshake, in verde i primi dati.
- **1–2**: perché dal lato server ci sia un processo in ascolto su una porta, il TCP va attivato con la primitiva **PASSIVE_OPEN**, che predispone il server alla ricezione di richieste di connessione. Dal lato client, quando si vuole effettivamente aprire una connessione, si passa al TCP locale la primitiva **ACTIVE_OPEN**, che contiene il socket di destinazione.
- **3**: il primo segmento del client è un **SYN** (bit SYN a 1); il campo ISN contiene il numero iniziale scelto dal TCP del client.
- **4**: il server risponde con un **SYN-ACK** (bit SYN e ACK a 1): l'ISN contiene il numero iniziale scelto dal server (dal valore del suo contatore), mentre l'Ack Number riscontra il segmento precedente (ISN ricevuto più 1): il TCP riscontra sempre indicando il byte **successivo** all'ultimo ricevuto.
- **5**: l'apertura si completa con un segmento vuoto con l'**ACK** finale del client, che riscontra il SYN-ACK del server (numero riscontrato pari al numero di sequenza del destinatario più 1).
- **6, 8**: il client invia al livello applicativo la primitiva *Connection opened* e comincia a trasmettere dati. Il SN dei messaggi 5 e 8 è lo stesso perché l'invio degli ACK **non incrementa** il SN.
- **7, 9**: il destinatario comincia a trasmettere solo dopo aver ricevuto il terzo segmento e aver inviato al proprio livello applicativo la primitiva *Connection opened*.

**Maximum Segment Size.** Quando il TCP trasmittente invia il primo segmento (SYN) per instaurare una connessione, può inserire nel segmento l'**MSS**, cioè la massima dimensione del campo dati di utente che è in grado di trattare. Il TCP ricevente risponde comunicando la propria MSS; con questo scambio le due entità stabiliscono l'MSS comune, cioè **il minore tra i due** (è la negoziazione richiamata nella segmentazione, [[#Trasferimento dati TCP|trasferimento dati]]). L'MSS è legato quindi anche allo spazio di buffer rimanente dell'host. La scelta dell'MSS dipende da due fattori:
- la dimensione della **memoria** a disposizione delle entità TCP;
- la **MTU** (*Maximum Transfer Unit*) della sottorete a cui è connesso l'end-system, resa nota a IP e TCP dal software che interfaccia TCP/IP alla sottorete (il *driver di rete*).

L'MSS si calcola sottraendo all'MTU la dimensione degli header IP e TCP (in genere le opzioni non si usano e gli header sono di 20 byte ciascuno). Se il trasmittente non specifica l'MSS nel SYN si usa il valore di default di **536 byte**: sommato ai 40 byte di header IP e TCP dà un datagramma IP di **576 byte**, che tutti i sistemi di Internet devono necessariamente accettare e gestire. Oggi si tende a usare MSS molto più grandi per aumentare l'efficienza e la velocità del collegamento (con IPv6 si arriva a una MTU di 1280 byte).

**Rilascio di una connessione.** Avviene con un meccanismo analogo, un three-way handshake modificato. Una connessione TCP è bidirezionale e può essere vista come **due flussi indipendenti**, uno per direzione: nel rilascio le due vie sono chiuse indipendentemente.
- Quando un programma applicativo non ha più dati da trasmettere ordina al TCP di chiudere la connessione “in una direzione”. Il TCP finisce di trasmettere gli eventuali dati rimasti nel buffer, ne aspetta il riscontro e invia un **FIN** (bit FIN a 1) al TCP ricevente.
- Il TCP ricevente risponde con un **ACK** e poi avvisa il suo livello applicativo che non ci sono più dati (questa fase può richiedere tempo, se c'è un'interazione umana).
- Intanto i dati possono continuare a fluire nella direzione ancora aperta, e il TCP che ha chiesto la chiusura continua a inviare i riscontri, finché anche l'altra direzione non viene chiusa.

Normalmente servono **4 segmenti** (2 FIN e 2 ACK), ma il primo ACK e il secondo FIN possono viaggiare nello stesso segmento, e allora ne bastano 3:

|  | **Caso 1** | **Caso 2** |
| --- | --- | --- |
| 1) A $\to$ B | FIN (ho finito, non ho più dati) | FIN (ho finito, non ho più dati) |
| 2) A $\leftarrow$ B | ACK (OK) | ACK (ho ancora dei dati da trasmettere) |
| 3) A $\leftarrow$ B | FIN (ho finito anch'io) | FIN (ho finito anch'io) |
| 4) A $\to$ B | ACK (OK) | ACK (OK) |

![[Protocolli-TCP-3.svg|center|698]]
La figura mostra la chiusura delle due direzioni: A chiude la sua con FIN (2) e riceve l'ACK (3); B avvisa la sua applicazione (4) e, quando anche questa non ha più dati (5), chiude l'altra direzione con il proprio FIN (6), riscontrato da A (7).

Il rilascio è **più complesso** dell'instaurazione: informare un'applicazione che è arrivata una richiesta di chiudere una direzione e ottenere una risposta può richiedere un tempo considerevole (ad es. se c'è un'interazione umana). Il meccanismo non garantisce la corretta chiusura in ogni caso, e il TCP rimedia con dei **timeout** pari a 2 MSL: se il FIN non è seguito da un ACK, dopo un tempo sufficiente la connessione full-duplex viene chiusa. L'altra parte può non accorgersene subito, ma prima o poi si rende conto che nessuno risponde e chiude a sua volta.

**Reset.** Se una connessione non può essere chiusa con la procedura normale per situazioni anomale, o se un'applicazione è forzata a chiudere immediatamente, il TCP prevede una procedura di **reset**: si invia un segmento con il bit **RST** a 1, e alla sua ricezione la connessione è terminata subito, senza scambio di altri messaggi; il TCP ne informa i programmi applicativi.


### Trasferimento dati TCP

![[Protocolli-TCP-4.svg|center|683]]
La figura riprende lo schema dei livelli ([[Modello TCP IP#Indirizzamento SAP e porte|indirizzamento]]) e mostra le due interfacce del TCP: verso l'applicazione l'interfaccia è a **stream** (flusso continuo di byte), verso il livello rete è a **blocchi** (i segmenti, consegnati a IP come unità distinte).

**Segmentazione.** Il TCP accetta dal livello applicativo un flusso continuo di dati non strutturati (*byte stream*), li frammenta e li invia in unità dati distinte, detti **segmenti**. La lunghezza massima dei segmenti (**MSS**, *Maximum Segment Size*) viene negoziata durante la fase di apertura della connessione ed è comunque inferiore a 64 kbyte, dato che il segmento deve poter utilizzare il payload di un unico pacchetto IP, e dipende dall'**MTU** (*Maximum Transmission Unit*).

Il flusso informativo che arriva dal livello applicativo viene quindi spezzettato in segmenti di dimensione massima pari all'MSS. Sorgente e destinazione conoscono l'MSS perché il TCP è orientato alla connessione: prima di trasmettere, la sorgente fa una richiesta verso la destinazione (*three-way handshake*) e in questa **negoziazione** le due parti si mettono d'accordo sull'MSS; solo dopo si può iniziare a spezzettare l'informazione. Dividendo la dimensione del file originale per l'MSS si ottiene il numero di segmenti in cui viene diviso. Il TCP fa così da intermediario tra il flusso di dati dell'applicazione e la suddivisione in pacchetti dei livelli inferiori.

![[Protocolli-TCP-segmentazione-mss.svg|center]]
La figura mostra a sinistra i dati da trasmettere che arrivano dall'applicazione come un flusso unico. Il TCP ne stacca porzioni di dimensione al massimo pari all'MSS e ognuna diventa un **segmento** che parte sulla linea verso la rete.

**Buffer.** Il TCP utilizza dei **buffer software** per immagazzinare i byte di dati finché si costruisce il segmento. Tipicamente è il TCP a decidere quando un segmento va trasmesso, anche se l'applicazione ha dei mezzi (la funzione *push*) per forzare la trasmissione prima che il TCP intervenga in modo automatico. Anche dal lato ricevente il TCP raccoglie i byte in un buffer, che successivamente (quando il buffer si riempie o un flag URG viene ricevuto) trasmette al livello superiore sotto forma di un flusso continuo di byte; l'applicazione ricevente assorbe i byte dal buffer in base alla sua velocità di elaborazione.

![[Protocolli-TCP-buffer-ack.svg|center]]
La figura mostra la sorgente S e la destinazione D, con in mezzo la rete IP (*IP backbone*) vista come una **black box**. Il segmento TCP viene inviato nella rete e, dopo un certo tempo, la destinazione risponde con un **ACK**.
- **Buffer di trasmissione**: per dare affidabilità la sorgente, non sapendo se il segmento arriverà a destinazione, deve **bufferizzarlo**. Quando invia un segmento non lo toglie dal buffer: lo toglie solo quando ne riceve il **riscontro** (i segmenti in coda sono numerati in ordine di invio, e la cella barrata, il segmento 1, è quello riscontrato e rimosso).
- **Buffer di ricezione**: anche la destinazione ha un buffer. La sorgente non si blocca a ogni segmento (come nello stop-and-wait) ma ne manda più di uno con una certa velocità, senza sapere come si comporta il destinatario. Se il destinatario è lento a decapsulare, grazie al buffer continua a ricevere segmenti senza perderli.
- **ACK**: ricevuto il segmento 10, la destinazione risponde con ACK 11, cioè il numero del prossimo byte atteso ([[#Formato del segmento TCP|formato TCP]]).
- **URG**: un segmento urgente **scavalca la coda di ricezione** e viene consegnato subito al processo applicativo (flag URG, [[#Control bit (6 bit)|bit di controllo]]).

Le code sono comunque di dimensione **limitata** (troncate), e il protocollo ha modo di segnalare al processo applicativo che si stanno inviando o ricevendo troppi segmenti.

**Orientato al byte.** Il TCP è un protocollo orientato al byte e non al messaggio, quindi i **confini** tra i messaggi non devono essere mantenuti in ricezione: se il processo sorgente fa un'operazione di scrittura di 4 blocchi di 512 byte ciascuno su un flusso TCP, il processo ricevente può ricevere i dati in 4 blocchi di 512 byte, o in 2 blocchi di 1024 byte, o in 1 blocco da 2048 byte, o in altri modi. Ogni byte è numerato con un numero di sequenza di 32 bit. Anche se si parla di MSS, in realtà il protocollo di trasporto manda una certa **quantità di byte**: quando ritrasmette i dati ragiona in termini di byte da inviare, non di segmenti da MSS.

%%
11, slide 38–41: "al momento skip" (push, dati urgenti, full-duplex).

**Push.** In generale il riempimento dei buffer di trasmissione e ricezione determina il trasferimento dei dati, ma il livello applicazione ha modo di intervenire per forzare l'invio di alcuni dati. L'applicazione sorgente può richiedere al TCP sorgente l'**invio immediato** dei dati verso il TCP destinazione: in questo caso usa il flag **PUSH**. Ad esempio, se un utente è collegato in telnet su un terminale remoto, dopo aver digitato una linea e premuto Carriage Return è necessario che la linea venga immediatamente inviata all'host remoto senza bufferizzarla in attesa della linea successiva.

**Dati urgenti.** A volte è necessario inviare dei dati urgenti (*out of band*) senza aspettare che l'entità ricevente finisca di elaborare i dati precedentemente trasmessi (molti dati possono essere in viaggio, nei router sul path e nella coda di input dell'host remoto). Ad esempio, in una sessione Telnet un utente potrebbe inviare un segnale di interrupt (DEL o CTRL-C) che termini immediatamente l'applicazione remota, e il segnale deve poter essere inviato senza aspettare che l'host remoto elabori tutti i dati già inviati.

I dati urgenti hanno **priorità** su tutti gli altri dati già inviati e vengono trasmessi al processo remoto immediatamente; quando i dati urgenti sono stati elaborati, il processo remoto riprende in esame i dati “normali”. Il meccanismo usato dal TCP consiste in tre passi:
1. l'applicazione sorgente “setta” il bit URG del segmento per avvertire il TCP sender di smettere di accumulare i dati e inviare “immediatamente” tutto quello che ha bufferizzato verso il TCP destinazione;
1. appena i dati urgenti sono ricevuti dal TCP remoto, l'applicazione ricevente viene **interrotta** (riceve un “signal” in terminologia UNIX) in modo che smetta qualsiasi operazione e legga i dati urgenti;
1. la fine dei dati urgenti è marcata dall'applicazione sender, che inserisce nel campo **Urgent Pointer** il numero di sequenza dell'ultimo byte di dati urgenti.

**Full-duplex e finestra scorrevole.** Le operazioni di segmentazione e riassemblamento possono avvenire **in parallelo**, cioè il TCP è un protocollo **full-duplex punto-punto**. Il trasferimento dati avviene secondo un meccanismo di **sliding window**: all'invio di un segmento il sender fa partire un timer; quando il segmento arriva a destinazione il receiver invia un segmento con il riscontro del segmento ricevuto; se il timer del sender scade prima della ricezione del riscontro, il sender ritrasmette il segmento. Il TCP utilizza un **unico formato** di trame ([[#Formato del segmento TCP|formato TCP]]) sia per la trasmissione di informazione d'utente sia per l'informazione di servizio (apertura e chiusura della connessione, messaggi per il controllo di errore e di flusso).
%%

### Controllo di flusso

Il controllo di flusso è una procedura attuata in modo coordinato tra sorgente e destinatario per **limitare il flusso dei dati** in funzione delle risorse disponibili **nei sistemi terminali**, prescindendo dal traffico in rete. Lo scopo è evitare che il mittente invii segmenti a un destinatario che “in quel momento” non può riceverli, per mancanza di risorse di elaborazione o di memoria. È indispensabile in Internet, dove comunicano calcolatori di dimensioni e capacità diverse: il più lento deve poter rallentare l'altro.

È implementato con lo stesso meccanismo del controllo di errore, a **finestra scorrevole** (*sliding window*) di tipo **credit allocation**, con riscontri solo positivi (PAR, *Positive Acknowledge with Retransmission*). Rispetto a meccanismi come lo [[#Stop and wait|Stop & Wait]], che prevedono un riscontro per ogni unità dati, le finestre permettono di aumentare la portata del collegamento. Il TCP vede i dati come una sequenza di byte, quindi il meccanismo è **orientato al byte** (e non alla trama o al pacchetto) e l'ampiezza della finestra è **variabile**: la finestra è, istante per istante, il numero massimo di byte che si possono trasmettere verso il destinatario.

>[!important] Finestra in trasmissione e in ricezione
>- la **finestra in trasmissione** è il numero di byte che possono essere inviati senza ricevere un riscontro;
>- la **finestra in ricezione** è il numero di byte che possono essere accettati fuori sequenza.
>
>Nel TCP le due finestre hanno la **stessa dimensione**.
>
>>[!important] Advertised Window
>>La dimensione non è decisa dal mittente: è il destinatario a comunicarla nel campo *Window* (16 bit) “ogni volta” che emette un segmento, quindi varia dinamicamente nel tempo. Per questo si chiama **Advertised Window** (finestra “pubblicizzata” dal destinatario al mittente).

All'inizio della connessione il mittente emette un numero di byte pari alla dimensione $W$ della finestra e poi si ferma in attesa di un riscontro. I riscontri possono essere **cumulativi**: il destinatario indica nell'Acknowledgement Number il *prossimo* byte che si aspetta, cioè conferma che *tutti* i byte precedenti sono arrivati correttamente, e comunica la nuova dimensione $W$. Una volta stabilita la connessione, **tutti** i segmenti devono trasportare informazioni di riscontro.

Il destinatario scrive nel campo *Window* la larghezza $W$ (in byte) della finestra che il mittente dovrà usare da quel momento, finché non arriva un segmento con un valore diverso. Un riscontro con **Ack Number** $=x$ e **Window** $=W$ significa che:
- sono riscontrati tutti gli ottetti ricevuti fino a quello numerato $x-1$;
- il trasmittente può trasmettere, senza attendere altri riscontri, fino a ulteriori $W$ ottetti, cioè fino all'ottetto $x+W-1$ (la finestra si sposta in avanti).

Di solito la finestra di ricezione (RW) è un multiplo dell'MSS, $n\cdot\text{MSS}$, per evitare una segmentazione poco efficiente. Ad esempio, con RW $=301$ byte e MSS $=100$ byte il trasmittente sarebbe indotto a formare anche segmenti da 1 byte, a cui aggiungere gli header TCP e IP (20 byte ciascuno) e quello di livello 2 (8 byte con PPP): per inviare 1 byte se ne inviano 49.

La finestra comunicata dal ricevitore rappresenta quindi anche la quantità di dati che il destinatario è disposto a ricevere, in funzione della sua capacità di calcolo e della sua memoria. Il ricevitore può variarla **dinamicamente** e limitare il ritmo di trasmissione se non riesce a gestirlo; il trasmettitore però la modificherà solo dopo aver ricevuto dati corretti e in sequenza che abbiano “riempito” le finestre offerte prima.

>[!check] Controllo di flusso: esempio 1
>MSS di 100 byte e finestra RW $=3\cdot\text{MSS}=300$ byte; in un certo istante il ricevitore accetta i byte da 101 a 400.
>![[Protocolli-TCP-5.svg|center]]
>Il trasmettitore invia i byte da 101 a 200, che però non vengono passati subito all'applicazione (ad es. perché il TCP è uno dei tanti processi su cui cicla il sistema operativo): la RW effettiva si riduce a 200 byte. Il trasmettitore invia poi i byte da 201 a 300; a questo punto il TCP ricevente passa tutti i byte al livello superiore e svuota la finestra, che torna a 300 byte accettando i byte da 301 a 600 (Ack 301). Nella figura le celle tratteggiate sono i byte inviati e non ancora riscontrati (a sinistra) o ricevuti e non ancora consegnati (a destra).

>[!check] Controllo di flusso: esempio 2
>![[Protocolli-TCP-6.svg|center]]
>La figura mostra il buffer di ricezione da 4 KB che si riempie: dopo due blocchi da 2 KB il ricevitore annuncia W $=0$ e il trasmettitore si blocca. Quando l'applicazione ricevente legge 2 KB, il ricevitore rimanda lo stesso ACK con W $=2048$, e il trasmettitore può riprendere a inviare fino a 2 KB.

>[!check] Controllo di flusso: esempio 3
>Finestra iniziale di 1400 byte (byte 1001–2400), segmenti da 200 byte. Ogni riga è un evento:
>
>| **Trasmettitore** | **Segmenti / riscontri** | **Ricevitore** |
>| --- | --- | --- |
>| finestra 1001–2400 | SN$=1001$, $1201$, $1401$ $\to$ | ricevuti 600 byte (1001–1600) |
>|  | SN$=1601$, $1801$ $\to$ | disponibilità per altri 200 byte |
>| finestra incrementata di 200 byte: 1601–2600 | $\leftarrow$ A$=1601$, W$=1000$ | ricevuti altri 400 byte |
>|  | SN$=2001$, $2201$, $2401$ $\to$ |  |
>| finestra esaurita (fino a 2600) |  | ricevuti altri 600 byte |
>| finestra incrementata di 1400 byte: 2601–4000 | $\leftarrow$ A$=2601$, W$=1400$ | disponibilità per altri 1400 byte |
>
>La finestra del trasmettitore avanza solo quando arriva un riscontro (A) e si allarga o si restringe secondo la W annunciata: dopo il primo riscontro può inviare fino al byte $1601+1000-1=2600$, dopo il secondo fino al byte $2601+1400-1=4000$.

**Puntatori della finestra.**
![[Protocolli-TCP-7.svg|center|894]]
La figura mostra lo spazio dei numeri di sequenza visto dai due lati. Dal lato emittente, tra ISN e SND.UNA ci sono gli ottetti già riscontrati, tra SND.UNA e SND.NXT quelli inviati e in attesa di riscontro, e da SND.NXT fino a SND.UNA$+$SND.WND quelli che si possono ancora trasmettere. Dal lato ricevente la struttura è la stessa, con RCV.NXT e la finestra RCV.WND.

**Sindrome della silly window.** Nelle prime implementazioni del TCP si riscontrava un problema, la *silly window syndrome*, quando l'applicazione sorgente passa i dati al TCP a grossi blocchi mentre l'applicazione ricevente assorbe i byte lentamente (ad es. uno alla volta). Il ricevitore vede ogni volta 1 byte libero nel buffer e, con l'ACK e il campo Window, sollecita la trasmissione di un segmento con un solo byte: tanti segmenti da un byte sprecano risorse per l'elevatissimo overhead.
![[Protocolli-TCP-8.svg|center]]
La figura mostra il problema: dopo che il buffer da 4 K si è riempito, l'applicazione ricevente legge un byte alla volta, il ricevitore annuncia finestre da 1 o 2 byte e il trasmettitore risponde con segmenti da 1 byte, ognuno con tutto il suo header.

Se il ricevitore comunicasse la liberazione del buffer nel momento esatto in cui se ne libera anche un solo byte, la sorgente invierebbe 1 solo byte di dati e il resto del segmento sarebbe overhead di protocollo: un pacchetto praticamente inutile. Per questo il **ricevitore** omette questa informazione e invia il window update solo quando ha abbastanza spazio disponibile.

Per superare il problema (Clark, 1982) si sono introdotti due meccanismi:
- **lato ricevitore**: non si inviano *window update* per piccole variazioni della finestra; il ricevitore aspetta di avere a disposizione almeno 1 MSS o la metà della finestra di ricezione. In pratica il ricevitore “mente”, indicando il buffer pieno finché non si è svuotato per metà o per almeno 1 MSS;
- **lato trasmettitore**: il sender evita di emettere segmenti troppo piccoli, cioè cerca di creare segmenti non più piccoli di $\frac{1}{2}$ MSS (se non è sollecitato con la primitiva di PUSH).

### Throughput
Il [[Protocolli#Throughput|throughput]] $S$ (byte/s) di una connessione TCP dipende dalla dimensione $W$ della finestra (byte), dal ritardo di propagazione $D$ (s) tra sorgente e destinazione e dal bit rate $R$ (byte/s) della sorgente. Il throughput normalizzato, ignorando l'overhead del segmento, è
$$
S=\begin{cases} 1 & \text{se } W > RD \\[2pt] \dfrac{W}{RD} & \text{se } W < RD \end{cases}
$$
Il primo byte impiega $D$ per arrivare e il riscontro altri $D$ per tornare: in questi $2D$ la sorgente potrebbe trasmettere $2DR$ byte, ma è limitata da $W$ finché non riceve almeno un riscontro. Se $W>RD$ il riscontro arriva prima che la finestra si chiuda e si ha il throughput massimo; se $W<RD$ il sender si ferma dopo $W$ byte in attesa del riscontro, e il throughput normalizzato massimo è $W/RD$.

$R$ è il data rate del canale logico e $D$ il ritardo di comunicazione tra sorgente e destinazione: $RD$ rappresenta un **limite fisico** della rete, cioè i byte “nominali” del canale di comunicazione, mentre $W$, regolata dal protocollo, sono i byte effettivamente usati. Il rapporto $W/RD$ dà quindi un'idea del throughput: se si riduce $W$, si riduce $S$. Il protocollo lavora sempre con $S\le 1$: idealmente vorremmo aumentare $W$, ma una volta raggiunto $S=1$ l'invio di pacchetti si scontra con il limite fisico del canale.


![[Protocolli-TCP-9.svg|center|563]]
La figura mostra $S$ al crescere del prodotto $R\cdot D$ (scala logaritmica): finché $RD$ è minore della finestra il throughput è massimo, poi cala come $W/RD$. La finestra massima è $2^{16}-1=65535$ byte. In una Ethernet da 1 Gbps lunga 100 m $RD<10^3$ bit, in un link satellitare a 1,544 Mbps $RD<10^6$: in entrambi i casi la finestra di default va bene. In un link SDH a 155 Mbps tra due punti distanti $RD<10^7$ e la finestra classica non basta: si usa un **fattore di scala** che allarga la finestra fino a $2^{20}-1\approx 10^6$ byte.

**Dimensione della finestra.**
In alcuni casi $RD$ non è allineato a $W$ ed è $W$ il fattore limitante. Per non buttare tutto il lavoro di ottimizzazione del protocollo fatto sui dispositivi hardware (il campo Window resta di 16 bit) si è introdotta una modifica, la window scale option: $W$ viene interpretato in modo diverso in base al contesto.
La finestra da 64 KB può essere un problema per le linee con **alto prodotto banda-ritardo** (*High Bandwidth Delay Product*, $RD$), ad es. le connessioni satellitari: con alti ritardi e alte velocità la finestra si svuota velocemente, ma il sender non può inviare altro finché non riceve un riscontro. Soluzioni:
- l'RFC 1323 propone la **Window scale option**, che permette di negoziare un fattore di scala $2^{S}$ per il campo Window: con lo shift massimo $S=14$ la finestra arriva a $65535\cdot 2^{14}\approx 2^{30}$ byte (circa 1 GB);
- l'RFC 1106 propone di usare il **Selective Repeat** al posto del Go-Back-N, introducendo i NACK per chiedere la ritrasmissione di un segmento specifico.


### Self-clocking
Il controllo di flusso end-to-end adatta il ritmo di emissione della sorgente al **ritmo di arrivo degli ACK** dei segmenti precedenti. Questo ritmo è determinato dal **collo di bottiglia** (*bottleneck*) del percorso di andata e ritorno, che può essere la rete o il ricevitore. I bottleneck possono essere:
- **logici**, causati dalla congestione nei buffer dei router;
- **fisici**, causati dalla banda limitata dei collegamenti (più facili da gestire);
- **dovuti al ricevitore**, per la sua limitata capacità di elaborazione.

Il controllo di flusso ha quindi una funzione **auto-sincronizzante** (*self-clocking*): il sender usa gli ACK come “clock” per immettere nuovi segmenti in rete. Il tasso di generazione dei segmenti dipende dal tasso degli ACK, che dipende dal link più lento del percorso (bottleneck in rete) o dalla velocità del ricevitore (bottleneck al ricevitore). Una **riduzione della frequenza dei riscontri** è quindi indice di un peggioramento del funzionamento della rete (potenziale congestione), dovuto a un bottleneck nel ricevitore o nella rete.

>[!question] Approfondimento
>Le tecniche che vediamo non sono adatte alla mobilità e alla degradazione del canale, ma semplicemente a una occupazione eccessiva del buffer.

![[Protocolli-TCP-10.svg|center]]
La figura mostra il caso del **bottleneck in rete**: lo spessore del tubo è proporzionale al data rate, con sorgente e destinazione su reti veloci collegate da un link lento. Ogni segmento è un rettangolo di area proporzionale al numero di bit, quindi sul link lento si allunga e si abbassa (la dimensione orizzontale è il tempo).
- $P_b$ è la minima spaziatura tra i segmenti sul link più lento; all'arrivo la spaziatura resta la stessa anche se il data rate aumenta, perché il tempo di interarrivo non cambia: $P_r=P_b$.
- Se la destinazione riscontra i segmenti appena arrivano, la spaziatura degli ACK è quella di arrivo dei segmenti: $A_r=P_r$.
- Un time slot $P_b$ che contiene un segmento dati contiene a maggior ragione un ACK, quindi $A_b=A_r$: gli ACK tornano alla sorgente con il ritmo del bottleneck, e la sorgente invia nuovi segmenti a quel ritmo.

Con il **bottleneck al ricevitore** (che assorbe lentamente, per limiti di elaborazione o perché sovraccarico di segmenti di altre connessioni) il link più lento della rete è relativamente veloce, mentre il “tubo” a destinazione è stretto: gli ACK sono generati alla velocità di assorbimento della destinazione, e i segmenti vengono generati alla velocità con cui la destinazione riesce a gestirli.

### Controllo e recupero di errore

La strategia del TCP per il recupero di errore è di tipo **Go-Back-N** con riscontri solo positivi (PAR) ed è basata sulle finestre in trasmissione e in ricezione ([[#Controllo del flusso e ritrasmissione (tecniche ARQ)|tecniche ARQ]]). Ogni segmento contiene una **checksum** che il ricevitore usa per verificare l'integrità dei dati: se il segmento è corretto viene inviato un acknowledge, altrimenti viene semplicemente **scartato** e sarà ritrasmesso dopo un timeout. La checksum copre l'intero segmento più lo pseudo-header: se il controllo di integrità non va a buon fine il ricevitore non può generare un riscontro positivo, e nella sorgente scade il timer del segmento. Il dimensionamento di questo timer ha gli stessi problemi visti per il [[#Tempo di time out|time out]] delle tecniche ARQ (ad es. il Go-Back-N).

Il recupero da errore è basato su un **timeout**: la ritrasmissione di un segmento è innescata dalla mancata ricezione dell'ACK entro un tempo predefinito, l'**RTO** (*Retransmission TimeOut*). Il mittente, dopo aver inviato un segmento, aspetta l'RTO e, se non riceve un riscontro, assume che il segmento si sia perso. Due eventi provocano la ritrasmissione: il segmento si è **perso**, oppure arriva a destinazione **non corretto** (checksum errata).

![[Protocolli-TCP-11.svg|center]]
La figura mostra un esempio di recupero: il segmento 701 si perde, mentre 801 e 901 arrivano. B non può riscontrarli (gli ack sono cumulativi e manca 701), quindi in A scade il timeout e il 701 viene ritrasmesso. A quel punto B ha tutti i byte fino a 1000 e risponde con un unico riscontro, ack 1001.
#### Dimensionamento dell'RTO
Il dimensionamento dell'RTO è critico per le prestazioni del TCP:
- minore è il timeout, prima si reagisce a una perdita; ma se è **troppo piccolo**, i segmenti in ritardo per congestione sono considerati persi e ritrasmessi, il che aumenta la congestione e quindi le ritrasmissioni, finché la portata tende a zero;
- se è **troppo grande**, la risposta a una perdita è troppo lenta, con perdita di efficienza e minore velocità di trasferimento.

Il timeout è fissato con uno schema **adattativo**, in base al valore stimato del **RTT** (*Round Trip Time*), cioè il tempo tra l'invio di un segmento e la ricezione del suo ACK. L'RTT è la somma di tre contributi: il ritardo di trasferimento in un verso, quello nell'altro verso e il tempo di risposta del destinatario. In Internet il ritardo è molto variabile: una connessione può attraversare una LAN veloce o più sottoreti lente in continenti diversi, e il ritardo dipende dalla congestione momentanea. Fare il recupero di errore sottorete per sottorete darebbe stime più precise, ma richiederebbe la cooperazione tra sottoreti diverse (impossibile) e il controllo di errore in ogni sistema intermedio (da evitare).

Il TCP aggiorna quindi l'RTO **dinamicamente** in base all'RTT misurato, scegliendo un valore maggiore o uguale al valore medio osservato. Una media semplice però può essere affetta da errori:
- gli ACK possono non essere immediati (riscontri cumulativi, non riferiti a uno specifico datagramma);
- dopo una ritrasmissione non si sa se l'ACK si riferisce alla trasmissione iniziale o alla ritrasmissione;
- lo stato di congestione della rete può cambiare molto rapidamente.

Il modo più semplice per misurare l'RTT: la sorgente S, quando invia un segmento nella backbone IP (la “nuvola”) verso la destinazione D, segna un timestamp e avvia il timer RTO; quando torna il riscontro segna un altro timestamp e fa la differenza. Così la misura comprende la somma di tutti i ritardi, nei nodi intermedi e nella destinazione, anche senza sapere dove si trovano. L'RTO deve essere almeno pari all'RTT: un RTO $<$ RTT non ha senso (il timer scadrebbe sempre), ma neanche un RTO $\gg$ RTT, perché non si avrebbe tempo di reazione. Però l'RTT varia in base alle condizioni imprevedibili della black box IP, che cambiano di continuo e anche molto spesso: con un singolo campione è molto probabile sottostimarlo o sovrastimarlo, e per questo si usa la SRTT.

**Smoothed RTT.** Si usa una media pesata esponenziale, la **SRTT** (*Smoothed Round Trip Estimate*), che privilegia i campioni di RTT più recenti. Il mittente avvia un timer quando inizia a trasmettere un segmento; alla ricezione di un riscontro valido calcola l'RTT corrente e aggiorna la stima:
$$
SRTT(k+1) = (1-\alpha)\, SRTT(k) + \alpha\, RTT(k+1), \qquad 0\le\alpha\le 1 \ (\text{di solito } 0{,}1\le\alpha\le 0{,}2)
$$
$\alpha$ (*smoothing factor*) è un **parametro di progetto**: più è vicino a 1, più peso ha l'ultima osservazione. Valori grandi danno un aggiornamento veloce, valori piccoli rendono la stima insensibile a brevi variazioni del ritardo. Con $\alpha$ costante si considerano comunque tutte le osservazioni, ma con peso decrescente: più si va indietro nel tempo, meno un campione è significativo.
$$
SRTT(k+1) = \alpha\,RTT(k+1) + \alpha(1-\alpha)RTT(k) + \alpha(1-\alpha)^2RTT(k-1) + \dots + \alpha(1-\alpha)^k RTT(1) + (1-\alpha)^{k+1}SRTT(0)
$$
>[!check] Esempio
>Per $\alpha=0{,}2$: $$SRTT(k+1)=0{,}2\,RTT(k+1)+0{,}16\,RTT(k)+0{,}128\,RTT(k-1)+\dots$$

>[!attention] Convenzione su $\alpha$
>Le slide scrivono questa formula con il peso sulla stima vecchia, $SRTT(k+1)=a\,SRTT(k)+(1-a)\,RTT(k+1)$ con $0{,}8\le a\le 0{,}9$ (è la forma dell'RFC 793). Non è sbagliata: è la stessa media con $a=1-\alpha$. Dalla slide 9 del 13 in poi invece il peso $\alpha$ sta sul campione nuovo ($\alpha=1/8$), quindi qui tutto è uniformato a questa convenzione.

>[!question] Osservazione — media esponenziale e SJF
>È la stessa **media esponenziale** usata in Sistemi operativi per la [[1. Gestione dei processi#Lunghezza del prossimo CPU burst|stima del CPU burst nello SJF]]: $\tau_{n+1}=\alpha\,t_n+(1-\alpha)\,\tau_n$, con la stima $\tau$ al posto della SRTT e il burst misurato $t_n$ al posto dell'RTT misurato. In entrambi i casi la grandezza da prevedere è aleatoria e la si stima dai campioni passati, pesando di più quelli recenti. Anche l'espansione è la stessa, con $(1-\alpha)^{n+1}\tau_0$ come ultimo termine al posto di $(1-\alpha)^{k+1}SRTT(0)$.

L'RFC 793 fissa l'RTO proporzionale a SRTT:
$$
RTO(k+1)=\min\bigl[\,UBOUND,\ \max\bigl[\,LBOUND,\ \beta\cdot SRTT(k+1)\bigr]\bigr]
$$
dove **LBOUND** (tipicamente 1 s) e **UBOUND** (tipicamente 1 min) sono i limiti inferiore e superiore, e $\beta$ è il *delay variance factor*, da scegliere con $1{,}3<\beta<2{,}0$. Il limite inferiore dovrebbe essere misurato in frazioni di secondo (per le LAN veloci) e quello superiore dovrebbe essere 2 MSL, cioè 240 s. Upper bound e lower bound servono a non far andare l'RTO oltre certi limiti.

![[Protocolli-TCP-12.svg|center|459]]
La figura mostra un esempio di **bottleneck**: una rete privata con una LAN a 10 Mbit/s è collegata a Internet da un link di accesso a 1,5 Mbit/s. Tutto il traffico verso i server passa da quel link, che è il collo di bottiglia: è lui a determinare i ritardi (e quindi l'RTT) delle connessioni. L'evoluzione dell'RTT dà informazioni su come sta evolvendo la rete, e quindi la possibilità di agire in modo preventivo.

#### Problemi della stima di RTO
Il calcolo dell'RTO dell'RFC 793 ha due problemi:
- la misura accurata dell'RTT è difficile quando ci sono **ritrasmissioni**: i segmenti ritrasmessi possono falsare la stima, perché il momento in cui si ritrasmettono può variare per diversi motivi (ad es. il backoff esponenziale) e l'effetto collaterale è calcolare male l'RTT;
- l'algoritmo per SRTT è inadeguato, perché assume erroneamente che la **varianza** dell'RTT sia piccola e costante: con bottleneck molto variabili la media mobile non basta, la varianza è così significativa che nella formula servono sia la media sia la varianza.

Li risolvono rispettivamente con l'[[#algoritmo di Karn]], che nel calcolo di SRTT **ignora i riscontri dei segmenti ritrasmessi**, e con l'[[#algoritmo di Jacobson]], che incorpora la misura della **varianza dell'RTT**. Quest'ultimo è importante soprattutto sui link a bassa velocità, dove la variazione delle dimensioni dei pacchetti causa un'ampia variazione dell'RTT: migliora l'utilizzazione di un link da 9,6 kbps dal 10% al 90%.

**Stima della varianza dell'RTT.** Il metodo standard non è adatto quando la varianza del ritardo è elevata:
- se il bit rate della connessione è basso, il ritardo di trasmissione può essere elevato rispetto a quello di propagazione, e la varianza dipende dalla dimensione dei datagrammi IP (dai dati e non dalla rete). Il [[#Ritardi|tempo di trasmissione]] è $T=L/V_T$: con una capacità $V_T$ piccola basta una variazione non elevata della dimensione $L$ del pacchetto per avere una grande variazione del ritardo, cioè un valore molto distante dalla media. Nei collegamenti a bassa capacità il sistema “sente” quindi molto di più la deviazione standard;
- variazioni repentine di traffico e carico possono provocare brusche variazioni dell'RTT;
- il ricevitore può inviare i riscontri in modo cumulativo o dopo un certo tempo di elaborazione.

L'RFC 793 specifica il timeout come il doppio della stima:
$$
SRTT[k+1]=(1-\alpha)\,SRTT[k]+\alpha\, RTT[k+1] \qquad (\text{tipicamente } \alpha=1/8=0{,}125), \qquad RTO=\beta\, SRTT=2\,SRTT
$$
È un approccio molto cauto, ma porta a sovrastimare. Un $\beta=2$ costante non risponde ai cambiamenti della varianza: in realtà SRTT oscilla in modo casuale attorno al valor medio con una deviazione standard $SDEV(RTT)$, e si hanno due problemi.
- **Sovrastima dell'RTO**: in una rete non congestionata l'RTT resta quasi costante a lungo; se all'improvviso un pacchetto si perde, dopo RTT secondi l'ACK non è arrivato ed è quasi certo che il pacchetto sia stato scartato, ma bisogna comunque aspettare ancora prima di ritrasmetterlo.
- **Sottostima dell'RTO**: dalla teoria delle code, se il carico di rete aumenta, l'RTT medio aumenta e la sua varianza cresce ancora di più (entrambi inversamente proporzionali a $1-\rho$). Un RTO pari al doppio dell'RTT misurato può risultare troppo piccolo, anche minore dell'RTT reale: i pacchetti in ritardo per congestione (che arriveranno) vengono ritrasmessi, aumentando la congestione. Secondo Jacobson succede con carichi superiori al 30%.

#### Algoritmo di Jacobson

Jacobson propose quindi un $\beta$ grossolanamente proporzionale alla deviazione standard della distribuzione del tempo di arrivo degli ACK.
La misura convenzionale della variazione è la [[3. Statistica#Varianza campionaria|varianza]] (e quindi la deviazione standard) di Metodi probabilistici:
$$
\sigma^2=\frac{1}{n}\sum_{i=1}^{n}\bigl(RTT_i-SRTT\bigr)^2
$$
dove la somma è sugli $n$ campioni $RTT_i$ misurati e SRTT fa la parte della media.
Stimare la deviazione standard però è troppo complesso (quadrati e radici quadrate). Jacobson suggerì di usare la **deviazione media** MDEV dei campioni (l'errore di predizione medio), cioè la [[3. Statistica#Media campionaria|media campionaria]] dello scarto, in valore assoluto, tra RTT e valore medio:
$$
MDEV(X)=E\bigl[\,|X-E[X]|\,\bigr], \qquad MDEV(RTT)=\frac{1}{n}\sum_{i=1}^{n}\bigl|RTT_i-SRTT\bigr|
$$

Se gli errori di predizione hanno distribuzione [[Modelli matematici#Distribuzione normale di Gauss|normale]], $MDEV=\sqrt{2/\pi}\cdot SDEV\approx 0{,}8\cdot SDEV$: MDEV è quindi una buona approssimazione della deviazione standard ed è molto più facile da calcolare. Si sostituisce cioè una misura della dispersione (la deviazione standard) con un'altra che, come si è visto sperimentalmente, la approssima bene ma si implementa in modo molto più semplice: si preferisce un metodo euristico semplice a una soluzione esatta più costosa da calcolare. La sostituzione però vale solo in alcuni casi: se l'RTT è distribuito come una normale si può usare MDEV al posto della deviazione standard perdendo poche informazioni.

>[!question] Osservazione — varianza campionaria
>La formula di $\sigma^2$ è la [[3. Statistica#Varianza campionaria|varianza campionaria]] di Metodi probabilistici, con due differenze: al posto della media campionaria $\overline{X}$ c'è la stima SRTT (che è una media esponenziale, non aritmetica), e si divide per $n$ invece che per $n-1$, quindi non è lo stimatore corretto (per $n$ grande la differenza è trascurabile).

L'RTO diventa
$$
RTO(k+1)=SRTT(k+1)+u\cdot MDEV(RTT), \qquad u=4
$$
Se per lungo tempo c'è poca differenza tra i campioni di RTT e la stima ($MDEV\to 0$), SRTT è una buona stima, e se un riscontro impiega più di SRTT ad arrivare è giusto ritrasmettere. Se invece l'RTT ha un'alta varianza, la stima è poco affidabile ed è opportuno un **margine di sicurezza** proporzionale all'incertezza. Se la dispersione è piccola o nulla si ricade nella forma di prima: con $MDEV=0$ resta $RTO=SRTT$, cioè la formula dell'RFC 793 (con $\beta=1$) è un caso degenere di questa.

>[!question] Osservazione — intervallo di confidenza
>Se gli RTT hanno distribuzione normale con valore medio $M_{RTT}$ e deviazione standard $\sigma_{RTT}$, la frazione di campioni che cade entro un certo numero di deviazioni standard dalla media è l'integrale della densità su quell'intervallo, e si legge dalle tabelle della normale. È importante capire quanto ci si scosta dalla media: la curva ha code che vanno all'infinito e non si può prenderla tutta, ma dal punto di vista ingegneristico serve una stima che comprenda gli RTT più significativi. È l'idea dell'[[3. Statistica#Intervallo di confidenza per la media (normale)|intervallo di confidenza]] con un certo **livello di confidenza**: $u$ fa la parte del quantile, e la coda che resta fuori determina l'errore (i riscontri che arrivano dopo l'RTO e provocano ritrasmissioni inutili).

>[!important] Calcolo dinamico dell'RTO (Jacobson)
>1. Stima dell'RTT: $SRTT(k+1)=(1-\alpha)SRTT(k)+\alpha RTT(k+1)=SRTT(k)+\alpha\bigl(RTT(k+1)-SRTT(k)\bigr)$, con $\alpha$ tipicamente $0{,}1$–$0{,}2$.
>1. Errore di predizione: $SERR(k+1)=RTT(k+1)-SRTT(k)$, quindi $SRTT(k+1)=SRTT(k)+\alpha\, SERR(k+1)$: la nuova predizione è la vecchia più una frazione dell'errore.
>1. Deviazione media, stimata con la stessa media esponenziale e indicata con SDEV (qui è la deviazione media *smussata*, non la deviazione standard): $SDEV(k+1)=(1-h)SDEV(k)+h\,|SERR(k+1)|$.
>1. Timeout: $RTO(k+1)=SRTT(k+1)+u\cdot SDEV(k+1)$.
>
>Valori: $\alpha=0{,}125$ (1/8), $h=0{,}25$ (1/4), $u=4$. All'inizio Jacobson propose $u=2$, poi passò a $u=4$ perché la moltiplicazione per 4 si fa con un solo shift e perché minimizza timeout e ritrasmissioni inutili: meno dell'1% dei pacchetti arriva con più di 4 deviazioni standard di ritardo. I campioni che cadono nelle code sono molto rari, e $u=4$ è un buon parametro per rendere abbastanza rari i campioni “fuori media”.

>[!attention] AGGIUNTA — quanto vale la coda
>Rispetto all'intervallo di confidenza di Metodi probabilistici ci sono due differenze. L'RTO limita un **singolo** RTT e non la media, quindi si usa $\sigma$ e non $\sigma/\sqrt{n}$. Inoltre l'intervallo è **unilaterale**: interessa solo la coda destra (i riscontri in ritardo), quindi il quantile è a una coda, $z_{\alpha}$ invece di $z_{\alpha/2}$ (qui $\alpha$ è quello della statistica, non il peso della SRTT). Con $SDEV\approx 1{,}25\cdot MDEV$ il margine $u\cdot MDEV$ vale circa $0{,}8\,u$ deviazioni standard e, se gli RTT sono normali:
>- con $u=2$ è circa $1{,}6\,\sigma$: oltre l'RTO cade circa il $5{,}5\%$ dei campioni;
>- con $u=4$ è circa $3{,}2\,\sigma$: oltre l'RTO cade circa lo $0{,}07\%$ dei campioni.
>
>Senza ipotesi sulla distribuzione, dato che l'RTT è $\ge 0$ vale la [[3. Statistica#Cantelli per densità|disuguaglianza di Cantelli]], $Pr\{RTT\le\mu+k\sigma\}\ge 1-\frac{1}{1+k^2}$: con $k=4$ garantisce solo $1-1/17\approx 94\%$. Il “meno dell'1% oltre 4 deviazioni standard” di Jacobson è quindi un dato sperimentale, non una garanzia valida per ogni distribuzione.

Con l'algoritmo di Jacobson gli RTO calcolati sono piuttosto **conservativi** rispetto agli RTT misurati finché i campioni variano, poi convergono verso l'RTT quando i campioni si stabilizzano (la stima SDEV si riduce).

**L'algoritmo standard**
Il sender TCP mantiene due variabili di stato, SRTT e RTTVAR (*round-trip time variation*); si assume una granularità del clock di $G$ secondi. Le regole sono:
1. finché non si è misurato un RTT, il sender dovrebbe porre RTO $=3$ s (RFC 1122), applicando comunque il backoff sulle ritrasmissioni ripetute;
2. alla prima misura $R$ dell'RTT l'host deve porre $SRTT\leftarrow R$, $RTTVAR\leftarrow R/2$, $RTO\leftarrow SRTT+\max(G,\ K\cdot RTTVAR)$, con $K=4$;
3. a ogni misura successiva $R'$ deve porre
$$
RTTVAR\leftarrow(1-\beta)\,RTTVAR+\beta\,|SRTT-R'|, \qquad SRTT\leftarrow(1-\alpha)\,SRTT+\alpha R'
$$
(RTTVAR si aggiorna con il valore di SRTT *prima* del suo aggiornamento), con $\alpha=1/8$ e $\beta=1/4$ (questo $\beta$ è il peso di RTTVAR, non il *delay variance factor*), e poi $RTO\leftarrow SRTT+\max(G,\ K\cdot RTTVAR)$;
4. se l'RTO calcolato è minore di 1 s, dovrebbe essere arrotondato a 1 s: un minimo più grande mantiene il TCP conservativo ed evita ritrasmissioni spurie;
5. si può fissare un valore massimo per l'RTO, purché sia almeno 60 s.

**Backoff esponenziale**
Restano due questioni: quale RTO usare per un segmento **ritrasmesso** (si usa il backoff esponenziale) e quali campioni di RTT dare in ingresso all'algoritmo di Jacobson (lo decide l'algoritmo di Karn). Quando scade il timeout il sender ritrasmette il segmento; secondo l'RFC 793 originale usa sempre lo stesso RTO per tutte le ritrasmissioni successive. Non è consigliabile se il timeout è dovuto alla congestione, perché la aggraverebbe: conviene variare l'RTO delle sorgenti coinvolte, per evitare ritrasmissioni contemporanee, e **aumentarlo** a ogni ritrasmissione dello stesso segmento (*backoff*). Quando un timeout scade si usa quindi un approccio cauto: l'RTO si aggiorna con il backoff esponenziale, cioè a ogni ritrasmissione l'RTO precedente si moltiplica per $q$ finché il segmento non va a buon fine:
$$
RTO_{i+1}=q\cdot RTO_i, \qquad q=2 \ (\text{binary exponential backoff})
$$
Il valore $q=2$ non ha senso su tutte le reti (ad es. su dispositivi IoT): dipende dal tipo di rete su cui si lavora.

Normalmente l'RTO si raddoppia fino a un fattore moltiplicativo di 64, raggiunto alla settima trasmissione; oltre, la connessione viene reinizializzata (reset). L'RTO torna al valore precedente solo dopo il riscontro di un segmento trasmesso una sola volta. Se il segmento non arriva neanche così la sessione viene abortita: il TCP, al contrario dell'UDP, non accetta la perdita di un pacchetto.

#### Algoritmo di Karn
Serve a scegliere quali campioni di RTT usare per la stima di SRTT. In caso di ritrasmissione il TCP non sa se il riscontro si riferisce alla prima trasmissione o alla ritrasmissione, e un errore di attribuzione può causare un timeout troppo elevato (perdita di efficienza e ritardi inutili) o troppo breve (ritrasmissioni eccessive e nuovi errori di misura). Secondo Karn:
- nel calcolo di SRTT e SDEV **non devono** entrare i campioni relativi a segmenti ritrasmessi: il TCP aggiorna le stime solo con i segmenti trasmessi una sola volta. L'unica eccezione è l'opzione *timestamp*, che rimuove l'ambiguità;
- l'RTO dei segmenti ritrasmessi si calcola con il **backoff esponenziale**, finché non arriva il riscontro di un segmento non ritrasmesso; a quel punto si riattiva l'algoritmo di Jacobson.

### Controllo di congestione
Il controllo di congestione ha lo scopo di **evitare** (*congestion avoidance*) o **risolvere** (*congestion control*) le situazioni di sovraccarico nella inter-rete, limitando il traffico offerto alla rete. Le difficoltà sono diverse:
- IP non ha alcun meccanismo per rilevare e controllare la congestione;
- il TCP è un protocollo end-to-end e può rilevare e controllare la congestione solo in modo **indiretto**;
- la conoscenza dello stato della rete da parte delle entità TCP è imperfetta, a causa dei ritardi variabili;
- le entità TCP non cooperano tra loro, anzi **competono** per le risorse: vanno in competizione anche i flussi di una stessa sorgente.

![[Protocolli-TCP-13.svg|center|789]]
La figura mostra le due vie con cui la sorgente può sapere della congestione: un **feedback diretto dalla rete** (un router avvisa la sorgente) oppure un **feedback via receiver**, cioè dedotto da come risponde la destinazione. Il TCP, che è end-to-end, può usare solo il secondo.

Il meccanismo *sliding window* del controllo di flusso funziona da estremo a estremo: serve a evitare che un trasmettitore veloce sovraccarichi un ricevitore lento, ma non tiene conto della congestione di rete, e il collo di bottiglia può essere la rete e non il ricevitore. Tuttavia, in modo implicito e con alcune limitazioni, può proteggere sia il destinatario sia la rete:
- in caso di congestione, per una data finestra arrivano al mittente meno riscontri e quindi si emettono meno segmenti: con il rallentamento di varie coppie sorgente-destinazione la rete smaltisce meglio la congestione già in atto;
- le misure di RTT per il timeout, se fatte correttamente, evitano ritrasmissioni inutili che aumenterebbero la congestione. In congestione l'RTT tipicamente **aumenta**, in base alle code dei router vicini al punto congestionato: ogni nuovo segmento può arrivare a un router con il buffer pieno, che deve scegliere se rifiutare il segmento arrivato o eliminare qualcosa dal buffer, e come effetto indiretto il segmento cancellato (da ritrasmettere) vede aumentare il suo RTT;
- il ricevitore può usare la stima dell'RTT come misura della congestione per decidere la finestra da comunicare;
- il backoff delle ritrasmissioni coopera a ridurre la congestione.

Calibrando bene i parametri, quindi, si fa non solo controllo di flusso ma anche controllo di congestione. Le prime implementazioni usavano anche [[#ICMP|ICMP]], che può rallentare il mittente con messaggi di *Source Quench* quando il destinatario deve rifiutare datagrammi per mancanza di memoria; con rapide variazioni di traffico questo meccanismo si rivelò insufficiente nelle reti ad alta velocità (LAN), e dalla seconda metà degli anni '80 si propose un controllo di congestione basato **solo sui timeout**, senza ICMP.

Nota: la sorgente non può capire se il ritmo degli ACK riflette lo stato della rete (congestione) o della destinazione (flusso), [[#Self-clocking|self-clocking]]. Il controllo di flusso non distingue il tipo di bottleneck e non può scegliere la contromisura più adatta: il TCP usa allora la stima dell'RTT come misura di congestione, e lo **scadere del timeout** è considerato un **sintomo di congestione**. Questo approccio non è in grado di determinare da dove deriva il bottleneck, ma sa che c'è, quindi riduce il rate dei pacchetti inviati.

>[!question] Osservazione — TCP e wireless
>In wireless, se si confondesse la **degradazione del canale** con un bottleneck, si rallenterebbe di molto l'invio dei segmenti. Per una degradazione istantanea del canale (che poi tornerà migliore) non ha senso limitare l'invio dei pacchetti in modo esagerato: per questo il TCP, così com'è, non va bene per il wireless.

Sono stati definiti dei meccanismi aggiuntivi, presenti nelle varie versioni del TCP:

| **Meccanismo** | **TCP Berkeley** | **TCP Tahoe** | **TCP Reno** |
| --- | --- | --- | --- |
| Stima della varianza dell'RTT | ✓ | ✓ | ✓ |
| Backoff esponenziale dell'RTO | ✓ | ✓ | ✓ |
| Algoritmo di Karn | ✓ | ✓ | ✓ |
| Slow Start | ✓ | ✓ | ✓ |
| Congestion Avoidance | ✓ | ✓ | ✓ |
| Fast Retransmit |  | ✓ | ✓ |
| Fast Recovery |  |  | ✓ |

I primi tre sono in [[#Controllo e recupero di errore|controllo di errore TCP]]; gli altri agiscono sulla dimensione della finestra del sender.

#### Slow Start
Proposto da Jacobson, evita la congestione nella fase di **avvio** della connessione espandendo gradualmente la finestra del sender: regola l'emissione dei segmenti all'inizio per raggiungere il ritmo a regime senza causare congestione. Si definisce una **congestion window** (*cwnd*, misurata in segmenti) che aumenta progressivamente; la finestra effettivamente usata dal sender (*allowed window*) è
$$
awnd=\min\,[\,RW,\ cwnd\,]
$$
dove $RW$ sono i crediti (in segmenti) concessi nell'ultimo ACK ($=RCV.WND/MSS$). Controllo di flusso e controllo di congestione lavorano quindi **in parallelo**: la cwnd è una struttura dati della sorgente, mentre RW è decisa dalla destinazione (campo *Window*), e facendo il minimo prevale l'uno o l'altro, in logica cautelativa. Al primo segmento (all'avvio della connessione o alla ripartenza dopo un timeout) $cwnd=1$ (si può partire anche da 2); per ogni segmento riscontrato cwnd aumenta di 1 fino a un massimo $M_{wnd}$
$$cwnd=\min[\,M_{wnd},\ cwnd+1\,]$$
La finestra di congestione massima evita la **cannibalizzazione della banda**, cioè che alcuni elementi della rete cerchino di prendersi tutta la banda disponibile.

![[Protocolli-TCP-slow-start-lavagna.svg|center]]

![[Protocolli-TCP-cwnd-rw-lavagna.svg|center]]

![[Protocolli-TCP-14.svg|center|651]]
La figura mostra la crescita della finestra nell'esempio delle slide (MSS $=100$ byte): all'arrivo del primo ACK il TCP apre cwnd a 2 e invia 2 segmenti; quando questi sono riscontrati la finestra avanza di 1 segmento per ogni ACK, quindi può inviare 4 segmenti, poi 8, e così via. La cwnd **raddoppia a ogni RTT**: la crescita è esponenziale.

Lo slow start impiega $RTT\cdot\log_2(MaxWin)$ a raggiungere la finestra massima $MaxWin$; se la rete è congestionata gli ACK impiegano più tempo ad arrivare e lo slow start diventa più lento.

>[!question] Byte trasmessi in slow start
>Al tempo 0 si trasmette 1 segmento di lunghezza MSS, al tempo RTT 2 segmenti, al tempo 2RTT 4 segmenti; al tempo $k\cdot RTT$ si spediscono $2^k$ segmenti, cioè $2^k\cdot MSS$ byte. In un tempo $N\cdot RTT$, se resta $CW<RW$ (con $CW=MSS\cdot 2^k$), il totale dei byte trasmessi è
>$$
>\sum_{k=0}^{N} 2^k\cdot MSS = MSS\cdot\frac{1-2^{N+1}}{1-2} = MSS\,(2^{N+1}-1) \quad \text{byte}
>$$
>La somma parte da $k=0$ perché la finestra iniziale è $cwnd=1=2^0$: al tempo 0 parte un solo segmento, e i termini sono $N+1$ (i tempi $0,\ RTT,\ \dots,\ N\cdot RTT$). Se la finestra iniziale fosse $cwnd=2=2^1$ (si può partire anche da 2) la somma partirebbe da $k=1$ e varrebbe $\sum_{k=1}^{N}2^k\cdot MSS=MSS\,(2^{N+1}-2)$, cioè un MSS in meno.
>
>A un certo punto lo slow start deve terminare: si va **a regime**, cioè si raggiunge la saturazione. La finestra di ricezione è un certo numero di volte l'MSS, $RW=m\cdot MSS$. L'ipotesi che la rete non si congestioni serve perché, se si registra una perdita (e quindi c'è una slow start threshold), alcuni segmenti vengono inviati in slow start e altri in congestion avoidance, e i conti seguenti non valgono più. Se $RW=m\cdot MSS$ e la rete non si congestiona, lo slow start finisce quando $CW>RW$:
>$$
>2^n\cdot MSS > m\cdot MSS \;\Rightarrow\; 2^n>m \;\Rightarrow\; n>\log_2 m
>$$
>dove $n$ è il numero di RTT dopo il quale i byte trasmessi per RTT restano costanti (CW ha raggiunto il valore di regime). Detto $n_{inf}=\lfloor\log_2 m\rfloor$ l'intero immediatamente inferiore a $\log_2 m$, in slow start si trasmettono $MSS\,(2^{n_{inf}+1}-1)$ byte; per $n>n_{inf}$ si trasmettono $m\cdot MSS$ byte per RTT, quindi in $h\cdot RTT$ ne passano $h\cdot m\cdot MSS$. In $L\cdot RTT$ secondi, con $RW=m\cdot MSS$, il TCP trasmette
>$$
>\begin{cases}
>MSS\,(2^{L+1}-1) & \text{se } L\le n_{inf}\\[2pt]
>MSS\,(2^{\lfloor\log_2 m\rfloor+1}-1)+(L-n_{inf})\, m\cdot MSS & \text{se } L>n_{inf}
>\end{cases}
>$$
>Se il timeout non scatta mai e il ricevitore dà sempre la massima RW, il tempo per trasmettere un file di $B$ byte è $L\cdot RTT$ con $L$ intero:
>- se $B\le MSS\,(2^{n_{inf}+1}-1)$ (il file passa tutto in slow start): $B=MSS\,(2^{L+1}-1) \Rightarrow L=\left\lceil\log_2\!\left(1+\frac{B}{MSS}\right)-1\right\rceil$;
>- altrimenti la trasmissione avviene in parte in slow start e in parte a regime, dove restano $B-MSS\,(2^{\lfloor\log_2 m\rfloor+1}-1)=(L-n_{inf})\,m\cdot MSS$ byte:
>$$
>L=\lfloor\log_2 m\rfloor+\left\lceil\frac{B-MSS\,(2^{\lfloor\log_2 m\rfloor+1}-1)}{m\cdot MSS}\right\rceil
>$$
>
>>[!check] Esempio
>>$MSS=1$, $RW=10$ quindi $m=10$. Ogni RTT si spediscono $\min(CW,RW)$ segmenti:
>>
>>| Turno (RTT) | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
>>|---|---|---|---|---|---|---|---|
>>| Segmenti inviati | 1 | 2 | 4 | 8 | **10** | 10 | 10 |
>>| Totale | 1 | 3 | 7 | 15 | 25 | 35 | 45 |
>>
>>- Al turno 4 il raddoppio darebbe 16, ma $16>10$: si va **a regime**.
>>- $n_{inf}=\lfloor\log_2 10\rfloor=3$ (ultimo turno di slow start, $2^3=8\le 10<16$).
>>- In slow start passano $1+2+4+8=15=2^{3+1}-1$ segmenti, cioè $MSS\,(2^{n_{inf}+1}-1)$; poi $m=10$ per turno.
>>
>>$L$ è il numero di RTT per finire la trasmissione (indice dell'ultimo turno, contando da 0). File da $B=40$:
>>1. Sta tutto in slow start? $40>15$, no.
>>2. Restano $40-15=25$ segmenti, a 10 per turno: $\lceil 25/10\rceil=3$ turni.
>>3. $L=3+3=6$: al turno 6 il totale è $45\ge 40$, tempo $6\cdot RTT$.
>>
>>Con $B=10$ invece passa tutto in slow start: $L=\lceil\log_2(1+10)-1\rceil=3$.

>[!attention] AGGIUNTA — Slow start seguito da congestion avoidance
>Non presente nelle slide: ricavato da Claudia. Qui $L$ conta i turni (RTT $0,\dots,L-1$), mentre nel box sopra $L$ è l'indice dell'ultimo turno.
>
>Siano $s=ssthresh/MSS$ (potenza di 2) e $n_s=\log_2 s$ gli RTT di slow start. Si sommano i byte dei due tratti:
>- slow start (RTT $0,\dots,n_s-1$): $MSS\,(2^{n_s}-1)$, alla fine $cwnd=s$;
>- congestion avoidance: all'RTT $n_s+j$ la finestra vale $s+j$ segmenti, quindi in $J$ RTT si inviano $MSS\left[sJ+\frac{J(J-1)}{2}\right]$ byte.
>
>In $L\ge n_s$ RTT, con $J=L-n_s$ e $cwnd$ ancora sotto $RW$:
>$$
>B(L)=MSS\left[(2^{n_s}-1)+s\,J+\frac{J(J-1)}{2}\right]
>$$
>Per $L=n_s+1$ si ottiene $MSS\,(2^{n_s+1}-1)$, come nel solo slow start. La crescita lineare si ferma quando $s+J=m$: da lì si inviano $m\cdot MSS$ byte per RTT. Per un file di $B$ byte, detto $R=B/MSS-(2^{n_s}-1)$ i segmenti rimasti dopo lo slow start, il numero di RTT di congestion avoidance è il minimo intero $J$ con $sJ+\frac{J(J-1)}{2}\ge R$:
>$$
>J=\left\lceil\frac{-(2s-1)+\sqrt{(2s-1)^2+8R}}{2}\right\rceil,\qquad L=n_s+J
>$$
>Dopo una perdita il calcolo si ripete tratto per tratto con le nuove condizioni iniziali (timeout: $cwnd=1$ e nuovo slow start fino a $ssthresh=cwnd/2$; 3 ACK duplicati: si riparte da $cwnd=ssthresh$ in congestion avoidance).

>[!question] Domanda d'orale
>Date alcune caratteristiche della rete, in quanto tempo viene trasferito un file di una certa dimensione $B$?
>1. Di quanti segmenti ho bisogno? $N=\lceil B/MSS\rceil$.
>1. Ogni singolo segmento impiega il tempo di trasmissione più quello di propagazione, $T+\tau$ ([[#Ritardi|ritardi]]).
>1. La legge con cui si mandano i segmenti dipende dalla fase in cui si lavora (slow start o regime).
>
>Se nella rete non ci sono perdite, ragionando in termini di RTT si riesce a rispondere con le formule di $L$ viste sopra.

#### Congestion Avoidance
Regola l'ampiezza della finestra in caso di congestione **durante** la connessione. È innescata da un timeout (ritrasmissione) e controlla il flusso della sorgente per permettere alla congestione di esaurirsi ed evitare di sovraccaricare la rete. Usare lo slow start in caso di congestione sarebbe troppo aggressivo, perché la crescita della finestra è esponenziale. Allo scadere di un timeout:
- si dimezza la finestra: $cwnd=cwnd/2$;
- a ogni ACK cwnd cresce **linearmente**: $cwnd = cwnd + 1/cwnd$ (ogni ACK aggiunge 1: +1 MSS per RTT);
- si invia $\min(RW,\ cwnd)$.

Nella congestion avoidance si è registrata una perdita e si è **cauti**: a ogni ACK ricevuto $cwnd \mathrel{+}= 1/cwnd$, invece di aumentare di 1 per ogni ACK come nello slow start. Su un'intera finestra (cwnd ACK) la crescita è quindi di 1 segmento per RTT, e la pendenza della curva dipende dal valore della congestion window nel momento in cui si registra la perdita.

![[Protocolli-TCP-ca-lineare-lavagna.svg|center]]

![[Protocolli-TCP-timeout-ca-lavagna.svg|center]]

Usata da sola, questa procedura limiterebbe molto la connessione se l'evento di perdita è isolato. Per preservare il rapporto $W/RD$ ([[#Throughput|throughput]]) si combinano le fasi di slow start e congestion avoidance, usando una soglia, la **slow start threshold** (*ssthresh*), che serve a cambiare dinamicamente il comportamento del protocollo: si applica lo slow start fino alla soglia, poi la congestion avoidance, che fa crescere la finestra con legge lineare dalla soglia fino alla receiver window.

>[!important] Slow Start $+$ Congestion Avoidance (allo scadere di un timeout)
>1. Si fissa una soglia per il passaggio da slow start a congestion avoidance pari alla metà della congestion window corrente: $ssthresh=cwnd/2$ (in effetti $ssthresh=\min(cwnd/2,\ RW)$).
>1. Si pone $cwnd=1$ e si esegue lo slow start finché $cwnd<ssthresh$: cwnd cresce di 1 per ogni ACK ricevuto (**apertura esponenziale**).
>1. Quando $cwnd\ge ssthresh$ parte la congestion avoidance: cwnd cresce di 1 per ogni round trip delay, cioè $cwnd \mathrel{+}= 1/cwnd$ per ACK (**apertura lineare**).
>
>La soglia nasce con la prima perdita di un segmento: da lì si procede in congestion avoidance fino al regime. Se non ci fosse nessuna perdita basterebbero lo slow start e poi il regime.

![[Protocolli-TCP-ssthresh-lavagna.svg|center]]

![[Protocolli-TCP-15.svg|center|585]]
La figura mostra cwnd nel tempo: all'inizio cresce in modo esponenziale (slow start) fino al timeout; allora la soglia diventa metà del valore raggiunto, cwnd riparte da 1 e cresce di nuovo in modo esponenziale fino alla soglia, poi solo linearmente (congestion avoidance).

>[!check] Congestion Avoidance: esempio
>Si parte come nell'esempio di slow start (MSS $=100$ byte, cwnd da 1 a 8). Il sender invia i segmenti da SN $=701$ a SN $=1501$ e, a ogni ACK (AN $=801$, $901$, …, $1501$), cwnd cresce fino a 16. L'ACK con AN $=1601$ però **non arriva**: scatta il timeout.
>
>Dopo il timeout $ssthresh=16/2=8$: il TCP usa lo slow start fino a raggiungere la soglia (cwnd $=8$), poi cwnd cresce linearmente con l'RTT (9, 10, …). Servono **11 RTT** per tornare alla dimensione di cwnd che con il solo slow start si raggiunge in 4 RTT: la crescita è molto più prudente.

#### Fast Retransmit
Migliora le prestazioni quando si perde un **singolo segmento**: velocizza la ritrasmissione del segmento perso ed evita di ritrasmettere i segmenti successivi già ricevuti con successo. Si basa su queste assunzioni (Jacobson, 1990):
- il ricevitore che riceve un segmento fuori sequenza emette subito un ACK per l'ultimo segmento ricevuto in ordine, e continua a ripeterlo per ogni segmento successivo finché non riceve quello mancante;
- il TCP ricevente genera quindi un ACK cumulativo per tutti i segmenti ricevuti in ordine nel frattempo.

Un **ACK duplicato** può voler dire che il segmento successivo a quello riscontrato è stato ritardato e arriverà fuori sequenza, oppure che si è perso. Per distinguere i due casi Jacobson suggerì che **tre ACK duplicati** per lo stesso segmento sono sintomo di perdita del segmento successivo: in questo caso conviene ritrasmetterlo senza aspettare il timeout. La ritrasmissione parte non appena si ricevono quattro ACK (uno normale e 3 duplicati) del segmento precedente, anche se il timeout non è scaduto.

Il ricevitore non applica la logica [[#Go back N|Go-Back-N]]: i segmenti fuori sequenza non vengono scartati ma conservati (fino a un certo limite) per poi riempire i buchi, e per ciascuno si riscontra esplicitamente l'ultimo segmento arrivato in ordine. Un ACK duplicato da solo non dice che la rete sia congestionata: il segmento mancante potrebbe essere solo in ritardo mentre arrivano gli altri.

>[!check] ACK duplicati
>L'ultimo segmento arrivato in ordine è il 20. Il 21 e il 22 non arrivano; arriva il 23 e il ricevitore risponde con ACK 21, arriva il 24 e risponde di nuovo con ACK 21. Con i duplicati che si accumulano si suppone che il 21 sia andato perso.

Il timeout è sovradimensionato ([[#Dimensionamento dell'RTO|dimensionamento dell'RTO]]) e si è visto che gli ACK duplicati arrivano prima che il timer scada: il fast retransmit ne approfitta, e la ritrasmissione precede la scadenza del timeout.

#### Fast Recovery
Quando il TCP usa il fast retransmit assume che il segmento sia perso anche se il timeout non è scaduto, quindi deve combattere la congestione con un meccanismo simile a slow start e congestion avoidance. L'arrivo di ACK multipli però assicura che i segmenti vengono ricevuti abbastanza regolarmente, e la procedura normale sarebbe troppo conservativa. La tecnica di Fast Recovery (Jacobson), associata al fast retransmit, **evita la fase iniziale di slow start**: si ritrasmette il segmento perso, si dimezza cwnd e si procede aumentandola linearmente a ogni ACK.

La combinazione di fast retransmit e fast recovery rende il protocollo più veloce: il ricevitore genera un ACK duplicato per ogni segmento fuori sequenza, quindi gli ACK continuano ad arrivare con regolarità, e ripartire con slow start e congestion avoidance farebbe crescere la finestra troppo lentamente. I tre ACK duplicati dicono che i segmenti successivi sono arrivati: non c'è una vera congestione, quindi la finestra continua a crescere anche dopo la perdita, partendo da un livello intermedio (poco più della metà).
1. Ricevuti tre ACK duplicati si pone $ssthresh=cwnd/2$ e si ritrasmette il segmento perso.
1. Per tener conto dei segmenti già ricevuti (nella cache del ricevitore, con numeri di sequenza successivi a quello ritrasmesso) si pone $cwnd=ssthresh+3$.
1. Per ogni ulteriore ACK duplicato dello stesso segmento cwnd cresce di 1 e, se possibile, si trasmette un segmento (si tiene conto degli altri ACK duplicati in viaggio).
1. Quando arriva un ACK nuovo (riscontro cumulativo del segmento perso e di altri) si pone $cwnd=ssthresh$ e si entra in congestion avoidance. Dato che il segmento ritrasmesso ha riempito il buco, la finestra scorre in un colpo solo di molte posizioni.

>[!attention] AGGIUNTA — Tahoe e Reno
>Nel calcolo della soglia si usa $ssthresh=\max(cwnd/2,\ 2\,MSS)$. La differenza con **Tahoe** è nella reazione alla perdita: Tahoe, dopo qualsiasi perdita, riporta $cwnd=1$ e riparte con lo slow start; Reno evita questo calo brusco quando la perdita è rilevata dai tre ACK duplicati (fast recovery). Se invece scatta il **timeout**, anche Reno si comporta come Tahoe: $cwnd=1$ e slow start.

>[!question] Fast Recovery: andamento più pulito
>Stessa perdita (3 ACK duplicati al 9° RTT, con $cwnd=32$): Tahoe riparte da 1 e rifà lo slow start fino a $ssthresh=16$; Reno riparte da 16 direttamente in congestion avoidance, senza il crollo della finestra.
>![[Protocolli-TCP-tahoe-reno.svg|center]]
>Per inviare lo stesso file (256 MSS) Tahoe impiega 16 RTT, Reno 13 RTT.

Comportamento con la perdita di un segmento o di tutti (dall'esercitazione E09):

| | **Perdita di un segmento (3 ACK duplicati)** | **Perdita di tutti i segmenti (timeout)** |
| --- | --- | --- |
| **Berkeley** | non distingue: aspetta la scadenza dell'RTO ($=2\,SRTT$), poi $ssthresh=cwnd/2$, $cwnd=1$, SS e poi CA | come per un segmento |
| **Tahoe** | fast retransmit: ritrasmette solo il segmento perso, senza aspettare l'RTO; poi $ssthresh=cwnd/2$, $cwnd=1$, SS e poi CA | aspetta la scadenza dell'RTO, poi $cwnd=1$, SS e poi CA |
| **Reno** | fast retransmit + fast recovery: ritrasmette il segmento perso e riparte da $cwnd=ssthresh=cwnd/2$ direttamente in CA | come Tahoe: aspetta l'RTO ($\simeq 2$ RTT), poi $cwnd=1$, SS e poi CA |

# Livello applicazione (livello 7)
Equivalente TCP/IP: [[Modello TCP IP#Livello applicazione (livello 4)|livello applicazione]]
Teoria del livello: [[Modello ISO OSI#Livello applicazione (livello 7)]]

## TELNET
(antenato di ssh)
>[!protocollo] TELNET
>Permette di usare le funzioni di un calcolatore remoto come se il proprio terminale fosse uno dei terminali locali di quel sistema (**remote login**).

- L'host di destinazione deve avere la componente **server** di TELNET; la componente **client** è un protocollo di **emulazione di terminale** di tipo testuale.
- Si possono aprire sessioni interattive su host ovunque nella inter-rete, purché si disponga di un'autorizzazione (account $+$ password).
- Il procedimento può essere **iterativo**: ci si collega a un host remoto e da lì a un altro, e così via.

Usa TCP, porta 23.

## SMTP e posta elettronica
>[!protocollo] SMTP
>La posta elettronica (*e-mail*) è uno dei servizi più usati in Internet. **SMTP** (*Simple Mail Transfer Protocol*, RFC 821) offre i meccanismi per trasferire i messaggi in modo **affidabile ed efficiente**: usa **TCP**, con una connessione verso la **porta 25** del destinatario, dove è in ascolto un **mail server**. Il server accetta le connessioni e copia i messaggi ricevuti nelle **caselle postali** (*mailbox*); l'utente legge la posta collegandosi alla propria casella. Il servizio è **confermato**: il destinatario invia riscontri per confermare la corretta ricezione (il formato dei messaggi è nell'RFC 822).

**Scambio SMTP.** SMTP è un semplice protocollo **ASCII**:
1. il client (*sender-SMTP*) apre la connessione TCP sulla porta 25 e aspetta che il server (*receiver-SMTP*) parli per primo;
2. il server invia una riga di testo con la propria identità e la disponibilità a ricevere posta;
3. il client annuncia mittente e destinatario; se la mailbox esiste, il server dà il permesso di inviare il messaggio;
4. trasferito il messaggio, la connessione viene rilasciata.

![[Protocolli-SMTP-MUA-MTA.svg|center|602]]
L'utente scrive e legge la posta con il **MUA** (*Mail User Agent*); il trasferimento tra server lo fanno gli **MTA** (*Mail Transfer Agent*) con SMTP.

**Lettura della posta: POP3 e IMAP**
Un host non collegato direttamente a Internet (ad es. un PC che accede tramite un provider) usa un mail server per inviare e ricevere, e un protocollo specifico per prelevare i messaggi dalla mailbox remota:

**POP3 (*Post Office Protocol*)**
Preleva i messaggi e li memorizza sul PC locale, dove si leggono (consultazione **off-line**).

**IMAP (*Interactive Mail Access Protocol*)**
Più sofisticato: i messaggi si leggono direttamente sul server, senza scaricarli (consultazione **on-line**).

## FTP
>[!protocollo] FTP
>**FTP** (*File Transfer Protocol*) trasferisce file tra host remoti in modo efficiente e **affidabile** (usa TCP). Consente l'accesso solo a utenti autorizzati (account $+$ password) e permette di visualizzare, modificare e cancellare file e directory remoti. Offre protezione dei file trasmessi e compressione dei dati, ma **non** la conversione di formato.

**Due connessioni TCP**
FTP si distingue dagli altri applicativi perché usa due connessioni:

**Controllo**
Aperta dal client verso la **porta 21** del server, resta attiva per tutta la sessione: il client la usa per i comandi, il server per le risposte.

**Dati**
Aperta dal **server**, con **porta sorgente 20**, solo quando c'è da trasferire qualcosa. Nella modalità *stream* (la più comune) la fine del file è indicata dalla **chiusura** della connessione, quindi se ne apre una nuova per ogni file o lista di directory; la chiude chi sta trasferendo.

**Apertura della connessione dati**
È sotto il controllo del client, che invia il comando per aprirla:
- `get` *nome_file*: dal server al client;
- `put` *nome_file*: dal client al server;
- `list` *nome_directory*: lista del contenuto di una directory, dal server al client.

Il client sceglie una porta sorgente tra le porte utente e la comunica al server sulla connessione di controllo con il comando `PORT`, che ha **6 interi**: i primi 4 sono l'indirizzo IP del client, gli ultimi 2 la porta ($256\cdot a + b$). Il server apre la connessione dati verso quella porta, usando come sorgente la porta 20.

>[!check] FTP: comando PORT
>![[Protocolli-FTP-PORT.svg|center|600]]
>Il client, con controllo sulla porta 1173, sceglie la porta 1174 e la comunica come $4,150$: $256\cdot 4 + 150 = 1174$.

## WWW e HTTP
>[!protocollo] WWW
>Il **WWW** (*World Wide Web*, 1989) è un sistema informativo multimediale basato su ipertesti: l'utente acquisisce documenti remoti con la componente client, il **browser**, mentre sull'host che li contiene opera la componente server. I documenti sono:
>- **multimediali**: testo, grafica e suoni, compressi per ridurre il traffico;
>- **ipertestuali**: collegati ad altri documenti tramite *link* (parole, immagini o zone del documento).

Il browser ha anche moduli locali per convertire formati, decomprimere e presentare video e audio. Il WWW si basa su due protocolli:
- **HTML** (*Hyper Text Markup Language*): il **formato** dei documenti. Sono file di testo con sequenze speciali (*tag*) che il client interpreta per impaginare (dimensione dei caratteri, posizione del testo…); per alcuni contenuti (campo *Content-type*) usa applicazioni esterne (*viewer*); vedi [[Web#HTML|HTML]] in Sviluppo di applicazioni web;
- **HTTP** (*Hyper Text Transfer Protocol*): il **trasferimento** dei documenti; vedi [[Web#HTTP|HTTP]] in Sviluppo di applicazioni web.

**HTTP**
Il browser comunica con il server Web su una o più connessioni TCP, sulla **porta 80**. Il protocollo è semplice: il client apre la connessione, fa una richiesta e aspetta il documento; il server indica la fine del documento **chiudendo la connessione** (così in HTTP/1.0; da HTTP/1.1 le connessioni sono persistenti, vedi [[Web#Fasi di scambio client/server|versioni di HTTP]]). Due tipi di messaggio ([[Web#Una richiesta|richiesta]] e [[Web#Una risposta|risposta]]):

**Richiesta**
Il client invia `GET` seguito dall'URL richiesto e dalla versione di HTTP (es. 1.0).

**Risposta**
Il server risponde con la **status line**: versione di HTTP e un **codice** sullo stato della richiesta (accettata, oppure errore, ad es. documento inesistente; vedi gli [[Web#Status code|status code]]). Se la richiesta va a buon fine invia il documento (es. la home page in HTML), che il browser analizza per ricostruire la pagina.

>[!check] HTTP: richiesta di una pagina
>L'utente scrive l'URL `http://www.w3.org/pub/WWW/TheProject.html`, che il browser traduce in
>`GET http://www.w3.org/pub/WWW/TheProject.html HTTP/1.0`
>cioè protocollo HTTP, server `www.w3.org`, richiesta `GET /pub/WWW/TheProject.html HTTP/1.0`. Il browser:
>1. risolve il nome `www.w3.org` nell'indirizzo IP (172.16.2.3);
>2. apre una connessione TCP verso la porta 80 di quell'indirizzo;
>3. invia `GET /pub/WWW/TheProject.html HTTP/1.0`;
>4. riceve dal server il file HTML;
>5. elabora il file e visualizza la pagina.
>
>Per ogni immagine contenuta nel file il browser apre un'altra connessione TCP (con porta sorgente diversa) e ripete i passi 2–5 (in HTTP/1.0; con le [[Web#Fasi di scambio client/server|connessioni persistenti]] di HTTP/1.1 basta la stessa connessione).

## Altri applicativi
Una breve panoramica di altri servizi (molti oggi storici):

**TALK**
Dialogo in tempo reale tra due utenti: lo schermo è diviso in due, da una parte ciò che si scrive, dall'altra ciò che scrive l'utente remoto.

**X-Window**
Come TELNET, ma il terminale emulato è **grafico**; permette di accedere contemporaneamente a più applicazioni remote.

**NFS (*Network File System*)**
Usa un file system remoto come se fosse locale (è "**montato**" sul sistema locale): si vedono, copiano, modificano e cancellano file remoti in modo trasparente, a meno della velocità di accesso. A differenza di FTP, qualunque processo può usare file locali o remoti per input e output.

**Gopher**
Acquisizione distribuita di documenti, simile al WWW ma precedente e più limitato: le informazioni sono organizzate in menu annidati (directory, sottodirectory, file) e sembrano tutte nello stesso posto anche se stanno su server diversi.

**Archie**
Servizio di directory **centralizzato**: interroga una base di dati sugli host ad accesso libero e restituisce gli indirizzi dove trovare l'informazione cercata.

**WAIS (*Wide Area Information Server*)**
Ricerca nelle basi di dati distribuite in Internet (testo, ma anche suoni, immagini e filmati).

**Whois**
Directory degli utenti registrati (indirizzi e-mail e postali, numeri di telefono); la base dati principale è gestita dall'INTER-NIC (*Internet Network Information Center*).

**Listserv**
Gestione delle *mailing list*: distribuisce la posta a un gruppo di utenti con interessi comuni.

**News (*Netnews*, *Usenet*)**
Condivisione di messaggi in formato standard, organizzati per argomento nei *newsgroup*.

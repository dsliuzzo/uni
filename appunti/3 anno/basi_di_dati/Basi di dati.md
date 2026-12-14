#materia 
#basi_di_dati
# Appunti
1. [[Modello ER]]
2. [[Modello relazionale]]
3. [[Algebra relazionale]]
4. [[SQL]]
5. [[Organizzazione fisica]]

[[3 anno/basi_di_dati/Esercitazione/Esercitazione|Esercitazione]]
[[Esercizi Furfaro]]
# Introduzione
Una **base di dati** consiste in un sistema orientato alla gestione di dati, le cui proprietà sono:
- [[4. Gestione della memoria secondaria|durabilità]]
- [[6. Sistema di protezione e sicurezza|sicurezza]]
- [[1.5 Programmazione concorrente|accesso concorrenziale]], il cui uso rilegato a semafori e monitor o metodi synchronized risulta troppo lento e la loro implementazione richiede troppo lavoro superfluo.
Di conseguenza rappresentiamo tutto come righe di tabelle, che vengono modificate tramite **primitive di modifica**.Relational data base management system
# R-DBMS
*Relational data base management system*

Creare un database da 0 ha un costo enorme, mentre le esigenze sono sempre le stesse, per questo motivo vengono utilizzati i DBMS, che vengono specializzati per ogni singolo caso d'uso.

>[!important] Relazionale
>Significato matematico di **relazionale**: sottoinsieme del prodotto cartesiano degli insiemi (insieme di elementi provenienti da insiemi diversi).
>$$R_{AB} \subseteq A \times B$$
>La tabella dei database è quindi una **relazione**.

>[!important] Data base management system
>Pacchetti software che permettono di definire tabelle.

## Modello a cascata
Per la progettazione di un data base vengono spesso seguiti dei passi fondamentali
>[!blank|float-left]
>```mermaid
>flowchart TB
>    id1(Studio di fattibilità) --> id2(Analisi dei requisiti)
>    id2 --> id3(Progettazione concettuale)
>    id3 --> id4(Progettazione logica/fisica)
>    id4 --> id5(Implementazione)
>    id5 --> id6(Testing)
>    id6 --> id7(Messa in opera)
>```

**1) Studio di fattibilità**
- Richieste / aspettative del cliente
- Tempistiche
- Compenso

**2) Analisi dei requisiti**
- Conoscere l'utilizzo che ne farà il committente e caratteristiche che il committente richiede punto per punto, utente per utente
- Trasformare processi aziendali in procedure per la manipolazione dei dati del DB
- → Lista di requisiti
    - **Funzionali**, funzioni che il sistema deve supportare (*es. inserimento cliente, ricerca prodotto...*)
    - **Non funzionali**, caratteristiche che il sistema dovrebbe avere ma non sono specifiche (*es. interfaccia web, piattaforma di pagamento...*)

**3) Progettazione concettuale**
- Quali **informazioni** (concetti) devono essere presenti per rispettare le richieste del committente
- Quali sono le **correlazioni** tra le informazioni
- Quali sono le caratteristiche dei concetti

**4.1) Progettazione logica**
- Le informazioni diventano righe di tabelle
- Capire quale forma dovrà avere la tabella (in questa fase non verrà riempita)
- Informazioni → **dati**
- Vengono scelte le strutture dati necessarie a memorizzare i dati in modo corretto e funzionale. Nel nostro caso siamo vincolati, dal DBMS, nell'utilizzo delle tabelle. Uno stesso dato deve poter rispondere a più usi che ne farà l'utente.

**4.2) Progettazione fisica**
- Tuning delle impostazioni delle tabelle (*es. come devono essere ottimizzate le tabelle*)
- **Direttive**

**5) Implementazione**
**6) Testing**
**7) Messa in opera**


## Informazioni / dati
La differenza tra informazioni e dati diventa fondamentale per la comprensione di un database.

>[!multi-column]
>
>>[!important] Informazioni (semantica)
>>Il significato, l'interpretazione o l'incremento di conoscenza che viene estratto da un _dato_ decodificandolo attraverso un contesto noto.
>>
>>Concetto astratto e cognitivo, totalmente svincolato dal supporto o dal formato che lo trasporta.
>
>>[!important] Dati (sintassi)
>>Fatti grezzi, simboli o valori oggettivi (numeri, caratteri, bit) registrati senza alcun contesto.
>>
>>Rappresentazione logica/fisica vincolata dalle regole di codifica di un linguaggio, di un formato o di un supporto.

Definire l'uno richiede implicitamente definire prima l'altro: il dato è il significante (il veicolo), l'informazione è il significato (il carico).

# Esame
Scritto e orale di pari importanza
## Scritto
18 per accedere all'orale

query
1. join innestata
2. condizione negata
3. doppia negazione innestata
4. [...]
## Orale
La prima domanda fa da cut off ed è una di 3 opzioni che dice a lezione

1. Definizione formale del vincolo di chiave primaria e esterna nel modello relazionale
2. Definizione di schedule [[Organizzazione fisica#Serializzabilità|serializzabile]]
	- attenzione a non dare la definizione di schedule conflict serializable: se chiede *serializzabile* si dà quella di serializzabile, se chiede *conflict serializable* quella di conflict serializable

All'orale è rarissimo che chieda qualcosa dello scritto (niente query). Le altre domande sono tutte sulla [[Organizzazione fisica#Transazioni e controllo della concorrenza|gestione delle transazioni]]: non è una parte da saltare, e due o tre domande tra queste capitano di sicuro.
- definizioni di schedule serializzabile, [[Organizzazione fisica#Serializzabilità per conflitti|conflict serializable]] e [[Organizzazione fisica#Serializzabilità per vista|view serializable]], senza confonderle
	- non dire che uno schedule "è conflict equivalent" da solo: l'equivalenza va data rispetto a un altro schedule
- esempi di schedule che stanno in una classe e non in un'altra:
	- view serializable ma non conflict serializable, e dimostrare che è view serializable (trovare lo schedule seriale view equivalent)
	- serializzabile ma non view serializable
- cosa vuol dire [[Organizzazione fisica#Commit e recuperabilità|recuperabilità]]: dare la definizione (si può sempre recuperare uno stato consistente), **non** la condizione sufficiente ($T_i$ legge da $T_j$ $\implies$ $T_j$ fa commit prima di $T_i$)
- quando una transazione segue il [[Organizzazione fisica#2-Phase Locking|2PL]]
- dimostrare che 2PL $\implies$ conflict serializable
- il 2PL garantisce la recuperabilità? Se no, come si fa? ([[Organizzazione fisica#Strict 2PL|strict 2PL]] e [[Organizzazione fisica#Strong strict 2PL|strong strict 2PL]])
- [[Organizzazione fisica#Livelli di isolamento|livelli di isolamento]] (da approfondire da soli): caratteristiche e anomalie di ciascun livello

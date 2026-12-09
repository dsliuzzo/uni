#basi_di_dati 
#appunti 

giuseppe.nardiello@dimes.unical.it

# Prova esame 29 giugno 2018
## Esercizio 1
### A
![[prova esame 29.06.2018 es 1]]
### B
$$
\begin{array}{l}
\text{Convenzione}(\underline{\text{cod}}, \text{percentuale, nome, descrizione}) \\
\text{Pagamento}(\underline{\text{dataInizio, nomeA, nascitaA, anno}}, \text{importo, data, numeroMesi}, \overset{\text{NULL}}{\text{convenzione}}) \\
\text{Iscrizione}(\underline{\text{nomeA, nascitaA, anno}}\text{, nomeMedico, dataRilascio, maestroNome, maestroNascita}) \\
\text{Allievo}(\underline{\text{nome, nascita}}) \\
\text{Maestro}(\underline{\text{nome, nascita}}\text{, dan, dataDan, nominaNome, nominaNascita}) \\
\text{Persona}(\underline{\text{nome, nascita}}, \text{residenza}) \\
\text{Interno}(\underline{\text{nome, nascita}}) \\
\text{Esterno}(\underline{\text{nome, nascita}}) \\
\text{Promozione}(\underline{\text{allievoNome, allievoNascita, colore}}\text{, giornoE, nomeMaestro, nascitaMaestro}) \\
\\
\text{Pagamento}[\text{convenzione}] \sqsubseteq_{FK} \text{Convenzione}[\text{cod}] \\
\text{Pagamento}[\text{nomeA, nascitaA, anno}] \sqsubseteq_{FK} \text{Iscrizione}[\text{nomeA, nascitaA, anno}] \\
\text{Allievo}[\text{nome, nascita}] \sqsubseteq_{FK} \text{Persona}[\text{nome, nascita}] \\
\text{Maestro}[\text{nome, nascita}] \sqsubseteq_{FK} \text{Persona}(\text{nome, nascita}) \\
\text{Maestro}[\text{nominaNome, nominaNascita}] \sqsubseteq_{FK} \text{Maestro}[\text{nome, nascita}] \\
\text{Interno}(\text{nome, nascita}) \sqsubseteq_{FK} \text{Maestro}(\text{nome, nascita}) \\
\text{Iscrizione}(\text{maestroNome, maestroNascita}) \sqsubseteq_{FK} \text{Interno}(\text{nome, nascita}) \\
\text{Esterno}(\text{nome, nascita}) \sqsubseteq_{FK} \text{Maestro}(\text{nome, nascita}) \\
\text{Promozione}(\text{nomeMaestro, nascitaMaestro}) \sqsubseteq_{FK} \text{Esterno}(\text{nome, nascita}) \\
\text{Promozione}(\text{allievoNome, allievoNascita}) \sqsubseteq_{FK} \text{Allievo}(\text{nome, nascita}) \\
\text{Allievo}(\text{nomeA, nascitaA}) \sqsubseteq_{FK} \text{Allievo}(\text{nome, nascita})
\end{array}
$$

# Prova esame 17 giugno 2019
## Esercizio 1
### A
![[prova esame 17.06.2019 es 1]]
### B
$$
\begin{array}{l}
\text{Tipologia}(\underline{\text{cod}}\text{, denominazione, descrizione}) \\
\text{Intervista}(\underline{\text{tipologiaCod, indagineNum, indaginePiva}}\text{, nPersone}) \\
\text{Indagine}(\underline{\text{num, piva}}\text{, dataI, dataF}\overset{\text{NULL}}{\text{, documentoTitolo}}\text{, documentoData}) \\
\text{Cliente}(\underline{\text{piva}}\text{, sede, denominazione}) \\
\text{Domanda}(\underline{\text{num, indagineNum, indaginePiva}}\text{, testo, r1, nR1, r2, nR2, r3, nR3}) \\
\text{Dipendente}(\underline{\text{matricola}}\text{, nome, genere, dataN}) \\
\text{Intervistatore}(\underline{\text{matricola}}) \\
\text{Analizzatore}(\underline{\text{matricola}}) \\
\text{Documento}(\underline{\text{titolo, data}}\text{, matricola}) \\
\text{Coinvolgimento}(\underline{\text{matricola, indagineNum, indaginePiva}}) \\
 \\
\text{Intervista}(\text{tipologiaCod}) \sqsubseteq_{FK} \text{Tipologia}(\text{cod}) \\
\text{Intervista}(\text{indagineNum, indaginePiva}) \sqsubseteq_{FK} \text{Indagine}(\text{num, piva}) \\
\text{Indagine}(\text{piva}) \sqsubseteq_{FK} \text{Cliente}(\text{piva}) \\
\text{Indagine}(\text{documentoTitolo, documentoData}) \sqsubseteq_{FK} \text{Documento}(\text{titolo, data}) \\
\text{Domanda}(\text{indagineNum, indaginePiva}) \sqsubseteq_{FK} \text{Indagine}(\text{num, piva}) \\
\text{Intervistatore}(\text{matricola}) \sqsubseteq_{FK} \text{Dipendente}(\text{matricola}) \\
\text{Analizzatore}(\text{matricola}) \sqsubseteq_{FK} \text{Dipendente}(\text{matricola}) \\
\text{Documento}(\text{matricola}) \sqsubseteq_{FK} \text{Analizzatore}(\text{matricola}) \\
\text{Coinvolgimento}(\text{matricola}) \sqsubseteq_{FK} \text{Intervistatore}(\text{matricola}) \\
\text{Coinvolgimento}(\text{indagineNum, indaginePiva}) \sqsubseteq_{FK} \text{Indagine}(\text{num, piva})
\end{array}
$$

# Prova esame 4 febbraio 2020
## Esercizio 1
### A
![[prova esame 04.02.2020 es 1]]

### B
$$
\begin{array}{l}
\text{Annuncio}(\underline{\text{dataC, utente}}) \\
\text{Utente}(\underline{\text{username}}, \text{nome, dataN, recapito}) \\
\text{Oggetto} (\underline{\text{nome, marca}}, \text{descrizione}, \text{tipologia}) \\
\text{Tipologia}(\underline{\text{nome}}, \text{descrizione, } \overset{\text{NULL}}{\text{sottotipo}}) \\
\text{Proposta}(\underline{\text{id}}, \text{data\_ora, Adata1, Autente1, Adata2, Autente2}) \\
\text{PropostaA}(\underline{\text{id}}, \text{matching}) \\
\text{PropostaO}(\underline{\text{id}}, \text{operatore}) \\
\text{PropostaF}(\underline{\text{id}}, \text{dataF, } \overset{\text{NULL}}{\text{senior}}) \\
\text{Operatore}(\underline{\text{id}}, \text{nome, dataA}) \\
\text{Senior}(\underline{\text{id}}, \text{dataT}) \\

\\
\text{Offerta}(\underline{\text{data, utente, nome, marca}}, \text{quantità})\\
\text{Richiesta}(\underline{\text{data, utente, nomeT}}) \\

\\
\text{Annuncio}[\text{utente}] \sqsubseteq_{FK} \text{Utente}[\text{username}] \\
\text{Oggetto}[\text{tipologia}] \sqsubseteq_{FK} \text{Tipologia}[\text{nome}] \\
\text{Offerta}[\text{data, utente}] \sqsubseteq_{FK} \text{Utente}[\text{dataC, utente}] \\
\text{Offerta}[\text{nome, marca}] \sqsubseteq_{FK} \text{Oggetto}[\text{nome, marca}] \\
\text{Richiesta}[\text{data, utente}] \sqsubseteq_{FK} \text{Annuncio}[\text{dataC, utente}] \\
\text{Richiesta}[\text{nomeT}] \sqsubseteq_{FK} \text{Tipologia}[\text{nome}] \\
\text{Tipologia}[\text{sottotipo}] \sqsubseteq_{FK} \text{Tipologia}[nome]  \\
\text{PropostaA}[\text{id}] \sqsubseteq_{FK} \text{Proposta}[\text{id}] \\
\text{PropostaO}[\text{id}] \sqsubseteq_{FK} \text{Proposta}[\text{id}] \\
\text{PropostaF}[\text{id}] \sqsubseteq_{FK} \text{Proposta}[\text{id}] \\
\text{PropostaO}[\text{operatore}] \sqsubseteq_{FK} \text{Operatore}[\text{id}] \\
\text{Senior}[\text{id}] \sqsubseteq_{FK} \text{Operatore}[\text{id}] \\
\text{PropostaF}[\text{senior}] \sqsubseteq_{FK} \text{Senior}[\text{id}] \\
\text{Proposta}[\text{Adata1, Autente1}] \sqsubseteq_{FK} \text{Annuncio}[\text{dataC, utente}] \\
\text{Proposta}[\text{Adata2, Autente2}] \sqsubseteq_{FK} \text{Annuncio}[dataC, utente]
\end{array}
$$


# Prova esame 6 settembre 2016
## Esercizio 1
### A
![[prova esame 06.09.2016 es 1]]
### B
$$
\begin{array}{l}
\text{Personale}(\underline{\text{CF}}\text{, nome, nascita}) \\
\text{Autista}(\underline{\text{CF}}\text{, patente}) \\
\text{Infermiere}(\underline{\text{CF}}) \\
\text{Medico}(\underline{\text{CF}}\text{, specializzazione}) \\
\text{Postazione}(\underline{\text{città, indirizzo}}\text{, nome}) \\
\text{PostazioneM}(\underline{\text{città, indirizzo}}\text{, targa}) \\
\text{PostazioneF}(\underline{\text{città, indirizzo}}) \\
\text{Donazione}(\underline{\text{dataOra, postazioneCittà, postazioneIndirizzo}}\text{, nTessera, medicoCF}) \\
\text{Donatore}(\underline{\text{nTessera}}\text{, nome, gruppoS}) \\
\text{Abilitazione}(\underline{\text{autistaCF, postazioneCittà, postazioneIndirizzo}}) \\
\text{Assistenza}(\underline{\text{donazioneDataOra, donazioneCittà, donazioneIndirizzo, infermiereCF}}) \\
\text{Analisi}(\underline{\text{nome}}\text{, descrizione}) \\
\text{Laboratorio}(\underline{\text{analisiNome, donazioneDataOra, donazioneCittà, donazioneIndirizzo}}\text{, nomeLab, risultato}) \\
\text{Incarico}(\underline{\text{data, postazioneCittà, postazioneIndirizzo}}\text{, medicoCF}) \\

 \\
\text{Autista}[\text{CF}] \sqsubseteq_{FK} \text{Personale}[\text{CF}] \\
\text{Infermiere}[\text{CF}] \sqsubseteq_{FK} \text{Personale}[\text{CF}] \\
\text{Medico}[\text{CF}] \sqsubseteq_{FK} \text{Personale}[\text{CF}] \\
\text{PostazioneM}[\text{città, indirizzo}] \sqsubseteq_{FK} \text{Postazione}[\text{città, indirizzo}] \\
\text{PostazioneF}[\text{città, indirizzo}] \sqsubseteq_{FK} \text{Postazione}[\text{cittò, indirizzo}] \\
\text{Donazione}[\text{postazioneCittà, postazioneIndirizzo}] \sqsubseteq_{FK} \text{Postazione}[\text{città, indirizzo}] \\
\text{Donazione}[\text{nTessera}]\sqsubseteq_{FK} \text{Donatore}[\text{nTessera}] \\
\text{Donazione}[\text{medicoCF}] \sqsubseteq_{FK} \text{Medico}[\text{CF}] \\
\text{Abilitazione}[\text{autistaCF}] \sqsubseteq_{FK} \text{Autista}[\text{CF}] \\
\text{Abilitazione}[\text{postazioneCittà, postazioneIndirizzo}] \sqsubseteq_{FK} \text{PostazioneM}[\text{città, indirizzo}] \\
\text{Assistenza}[\text{donazioneDataOra, donazioneCittà, donazioneIndirizzo}] \sqsubseteq_{FK} \text{Donazione}[\text{dataOra, postazioneCittà, postazioneIndirizzo}] \\
\text{Assistenza}[\text{infermiereCF}] \sqsubseteq_{FK} \text{Infermiere}[\text{CF}] \\
\text{Laboratorio}[\text{analisiNome}] \sqsubseteq_{FK} \text{Analisi}[\text{nome}] \\
\text{Laboratorio}[\text{donazioneDataOra, donazioneCittà, donazioneIndirizzo}] \sqsubseteq_{FK} \text{Donazione}[\text{dataOra, postazioneCittà, postazioneIndirizzo}] \\
\text{Incarico}[\text{postazioneCittà, postazioneIndirizzo}] \sqsubseteq_{FK} \text{PostazioneF}[\text{città, indirizzo}] \\
\text{Incarico}[\text{medico}] \sqsubseteq_{FK} \text{Medico}[\text{CF}]
\end{array}
$$

# Prova esame 8 luglio 2019
## Esercizio 1
### A
![[prova esame 08.07.2019 es 1]]
### B
$$
\begin{array}{l}
\text{Organizzatore}(\underline{\text{CF}}\text{, nome, dataN, disponibilità}) \\
\text{Giocatore}(\underline{\text{CF}}\text{, nome, dataN, dataS, abbonamento}) \\
\text{Giocatore}[\text{abbonamento}] \sqsubseteq_{FK} \text{Abbonamento}[\text{cod}] \\
\text{Abbonamento} (\underline{\text{cod}}\text{, nome, descrizione}) \\
\text{Squadra} (\underline{\text{nome, dataF}}\text{,}\overset{\text{NULL}}{\text{capitano}}) \\
\text{Squadra}[\text{capitano}] \sqsubseteq_{FK} \text{Giocatore}[\text{CF}] \\
\text{Componente}(\underline{\text{giocatore, squadraN, squadraD}}\text{, nickname}) \\
\text{Componente}[\text{giocatore}] \sqsubseteq_{FK} \text{Giocatore}[\text{CF}] \\
\text{Componente}[\text{squadraN, squadraD}] \sqsubseteq_{FK} \text{Squadra}[\text{nome, dataF}] \\
\text{Incontro}(\underline{\text{data, fascia, salaP, salaN}}\text{, rossaN, rossaD, giallaN, giallaD, organizzatore}) \\
\text{Incontro}[\text{salaP, salaN}] \sqsubseteq_{FK} \text{Sala}[\text{piano, numero}] \\
\text{Incontro}[\text{rossaN, rossaD}] \sqsubseteq_{FK} \text{Squadra}[\text{nome, dataF}] \\
\text{Incontro}[\text{giallaN, giallaD}] \sqsubseteq_{FK} \text{Squadra}[\text{nome, dataF}] \\
\text{Incontro}[\text{organizzatore}] \sqsubseteq_{FK} \text{Organizzatore}[\text{CF}] \\
\text{Sala}(\underline{\text{piano, numero}}\text{, capienza}) \\
\text{Colpo}(\underline{\text{data/ora, incD, incF, incP, incN, colpisce}}\text{, zona, colpito}) \\
\text{Colpo}[\text{incD, incF, incP, incN}] \sqsubseteq_{FK} \text{Incontro}[\text{data, fascia, salaP, salaN}] \\
\text{Colpo}[\text{colpisce}] \sqsubseteq_{FK} \text{Giocatore}[\text{CF}] \\
\text{Colpo}[\text{colpito}] \sqsubseteq_{FK} \text{Giocatore}[\text{CF}]
\end{array}
$$
# Prova esame 4 settembre 2018
## Esercizio 1
### A
![[prova esame 04.09.2018 es 1]]
### B
$$
\begin{array}{l}
\text{Cliente}(\underline{\text{piva}}\text{, nome, residenza}) \\
\text{Contratto}(\underline{\text{numero, data}}\text{, cliente}) \\
\text{Contratto}[\text{cliente}] \sqsubseteq_{FK} \text{Cliente}[\text{piva}] \\
\text{Singolo}(\underline{\text{numero, data}}\text{, localeC, localeI}) \\
\text{Singolo}[\text{numero, data}] \sqsubseteq_{FK} \text{Contratto}[\text{numero, data}] \\
\text{Singolo}[\text{localeC, localeI}] \sqsubseteq_{FK} \text{Locale}[\text{comune, indirizzo}] \\
\text{Periodico}(\underline{\text{numero, data}}\text{, periodicità}) \\
\text{Periodico}[\text{numero, data}] \sqsubseteq_{FK} \text{Contratto}[\text{numero, data}] \\
\text{ListaL}(\underline{\text{periodicoN, periodicoD, localeC, localeI}}) \\
\text{ListaL}[\text{periodicoN, periodicoD}] \sqsubseteq_{FK} \text{Periodico}[\text{numero, data}] \\
\text{ListaL}[\text{localeC, localeI}] \sqsubseteq_{FK} \text{Locale}[\text{comune, indirizzo}] \\
\text{Locale}(\underline{\text{comune, indirizzo}}\text{, descrizione}) \\
\text{Intervento}(\underline{\text{localeC, localeI, data}}\text{, oraI/oraF, }\overset{\text{NULL}}{\text{caposquadraN,}}\overset{\text{NULL}}{\text{caposquadraD}}) \\
\text{Intervento}[\text{localeC, localeI}] \sqsubseteq_{FK} \text{Locale}[\text{comune, indirizzo}] \\
\text{Intervento}[\text{caposquadraN, caposquadraD}] \sqsubseteq_{FK} \text{Caposquadra}[\text{nome, dataN}] \\
\text{Caposquadra}(\underline{\text{nome, dataN}}\text{, dataI}) \\
\text{Caposquadra}[\text{nome, dataN}] \sqsubseteq_{FK} \text{Operaio}[\text{nome, dataN}] \\
\text{Semplice}(\underline{\text{nome, dataN}}) \\
\text{Semplice}[\text{nome, dataN}] \sqsubseteq_{FK} \text{Operaio}[\text{nome, dataN}] \\
\text{ListaO}(\underline{\text{sempliceN, sempliceD, interventoC, interventoI, interventoD}}) \\
\text{ListaO}[\text{sempliceN, sempliceD}] \sqsubseteq_{FK} \text{Semplice}[\text{nome, dataN}] \\
\text{ListaO}[\text{interventoC, interventoI, interventoD}] \sqsubseteq_{FK} \text{Intervento}[\text{localeC, localeI, data}] \\
\text{Operaio}(\underline{\text{nome, dataN}}) \\
\text{Variazione}(\underline{\text{operaioN, operaioD, giorno, dataD}}\text{, nuoveO}) \\
\text{Variazione}[\text{operaioN, operaioD}] \sqsubseteq_{FK} \text{Operaio}[\text{nome, dataN}]
\end{array}
$$
# Prova esame 6 marzo 2018
## Esercizio 1
### A
![[prova esame 06.03.2018 es 1 1]]
### B
$$
\begin{array}{l}
\text{Rilevazione}(\underline{\text{dataOra, serraId, serraCom, serraCoo}}\text{, valore}) \\
\text{Rilevazione}[\text{serraId, serraCom, serraCoo}] \sqsubseteq_{FK} \text{Serra}[\text{id, terrenoCom, terrenoCoo}] \\
\text{Serra}(\underline{\text{id, terrenoCom, terrenoCoo}}\text{, dimensione}) \\
\text{Serra}[\text{terrenoCom, terrenoCoo}] \sqsubseteq_{FK} \text{Terreno}[\text{comune, coordinate}] \\
\text{Terreno}(\underline{\text{comune, coordinate}}\text{, estensione}) \\
\text{Intervento}(\underline{\text{cod}}\text{, data, motivo}) \\
\text{Installazione}(\underline{\text{intervento}}\text{, materiale, }\overbrace{\text{serraId, serraCom, serraCoo}}^{\text{UNIQUE}}) \\
\text{Installazione}[\text{intervento}] \sqsubseteq_{FK} \text{Intervento}[\text{cod}] \\
\text{Installazione}[\text{serraId, serraCom, serraCoo}] \sqsubseteq_{FK} \text{Serra}[\text{id, terrenoCom, terrenoCoo}] \\
\text{Manutenzione}(\underline{\text{intervento}}\text{, serraId, serraCom, serraCoo}) \\
\text{Manutenzione}[\text{intervento}] \sqsubseteq_{FK} \text{Intervento}[\text{cod}] \\
\text{Manutenzione}[\text{serraId, serraCom, serraCoo}] \sqsubseteq_{FK} \text{Serra}[\text{id, terrenoCom, terrenoCoo}] \\
\text{Outsourcing}(\underline{\text{intervento}}\text{, }\overset{\text{NULL}}{\text{dittaN, }}\overset{\text{NULL}}{\text{dittaI}}) \\
\text{Outsourcing}[\text{intervento}] \sqsubseteq_{FK} \text{Intervento}[\text{cod}] \\
\text{Outsourcing}[\text{dittaN, dittaI}] \sqsubseteq_{FK} \text{Ditta}[\text{nome, indirizzo}] \\
\text{Ditta}(\underline{\text{nome, indirizzo}}) \\
\text{Interno}(\underline{\text{intervento}}) \\
\text{Interno}[\text{intervento}] \sqsubseteq_{FK} \text{Intervento}[\text{cod}] \\
\text{Operaio}(\underline{\text{matr}}\text{, nome}) \\
\text{Partecipazione}(\underline{\text{operaioM, internoC}}\text{, ruolo}) \\
\text{Partecipazione}[\text{operaioM}] \sqsubseteq_{FK} \text{Operaio}[\text{matr}] \\
\text{Partecipazione}[\text{internoC}] \sqsubseteq_{FK} \text{Interno}[\text{intervento}]
\end{array}
$$

# Prova esame 4 settembre 2020
## Esercizio 3
Sia dato il seguente schema di database:
- $\text{SOTTOSCRIZIONE}(\underline{\text{Cliente}}, \underline{\text{Investimento}}, \text{NumeroQuote})$
- $\text{INVESTIMENTO}(\underline{\text{Nome}}, \text{SocietàFinanziaria}, \text{TipoInvestimento}, \text{ValoreSingolaQuota})$
- $\text{SOCIETA}(\underline{\text{Nome}}, \text{Citta}, \text{AnnoFondazione})$
- $\text{CLIENTE}(\underline{\text{CodiceFiscale}}, \text{Nome}, \text{Citta})$

Ed i seguenti vincoli di chiave esterna:
- $\text{SOTTOSCRIZIONE}[\text{Cliente}] \subseteq_{FK} \text{CLIENTE}[\text{CodiceFiscale}]$
- $\text{SOTTOSCRIZIONE}[\text{Investimento}] \subseteq_{FK} \text{INVESTIMENTO}[\text{Nome}]$
- $\text{INVESTIMENTO}[\text{SocietàFinanziaria}] \subseteq_{FK} \text{SOCIETA}[\text{Nome}]$

1) I clienti della città di Cosenza che hanno sottoscritto un investimento con una società finanziaria fondata nel 1990
$$
\begin{array}{l}
\text{clientiCS} = \sigma_{\$3 = \text{'CS'}} (\text{cliente}) \\[2ex]
\text{fondate1990} = \sigma_{\$3 = 1990}(\text{societa}) \\[2ex]
\text{Q1} = \Pi_{\$4, \$5, \$6}\left\{\left[ \left(\text{sottoscrizione} \underset{\$1 = \$1}{\bowtie} \text{clientiCS}\right) \underset{\$2 = \$1}{\bowtie} \text{investimento}\right] \underset{\$8 = \$1}{\bowtie} \text{fondate1990}\right\}
\end{array}
$$
``` sql
SELECT 
FROM Sottoscrizione AS Sott, Clienti AS C, Investimento AS I, Societa AS Soc
WHERE   Sott.Cliente = C.CodiceFiscale
	AND Sott.Investimento = I.Nome
	AND I.SocietaFinanziaria = Soc.Nome
	AND C.citta = 'Cosenza'
	AND Soc.AnnoFondazione = 1990;
```

2) I clienti della città di Cosenza che hanno sottoscritto almeno due investimenti
$$
\begin{array}{l}
\text{almeno2inv} = \Pi_{\$1}\left(\text{sottoscrizione} \underset{\$1 = \$1 \wedge \$2 \neq \$2}{\bowtie} \text{sottoscrizione}\right) \\[2ex]
\text{Q2} = \Pi_{\$1, \$2, \$3} \left( \text{clientiCS} \underset{\$1 = \$1}{\bowtie} \text{almeno2inv} \right)
\end{array}
$$
``` sql
SELECT C.*
FROM Cliente AS C, Sottoscrizione AS Sott1, Sottoscrizione AS Sott2
WHERE   C.citta = 'Cosenza'
	AND Sott1.cliente = Sott2.cliente
	AND C.CodiceFiscale = Sott1.cliente
	AND Sott1.Investimento != Sott2.investimento
```

3) I clienti della città di Cosenza che hanno sottoscritto investimenti di almeno due società finanziarie
$$
\begin{array}{l}
\text{sottSoc} = \text{sottoscrizione} \underset{\$2 = \$1}{\bowtie} \text{investimento} \\[2ex]
\text{almeno2soc} = \Pi_{\$1}\left( \text{sottSoc} \underset{\$1 = \$1 \wedge \$5 \neq \$ 5}{\bowtie} \text{sottSoc} \right) \\[2ex]
\text{Q3} = \Pi_{\$1, \$2, \$3} \left( \text{clientiCS} \underset{\$1 = \$1}{\bowtie} \text{almeno2soc} \right)
\end{array}
$$
``` sql
SELECT C.*
FROM Cliente AS C, Sottoscrizione AS Sott1, Investimento AS I1, Sottoscrizione AS Sott2, Investimento AS I2
WHERE   Sott1.Investimento = I1.Nome
	AND Sott2.Investimento = I2.Nome
	AND Sott1.Investimento = Sott2.Investimento
	AND I1.SocietaFinanziaria != I2.SocietaFinanziaria
	AND C.Citta = 'Cosenza'
	AND C.CodiceFiscale = Sott1.Cliente
```

4) Il nome dei clienti della città di Cosenza che hanno sottoscritto investimenti di almeno due società finanziarie, ciascuna delle quali è curatrice di almeno due investimenti;
$$
\begin{array}{l}
\text{curatrici2} = \Pi_{\$2}\left( \text{investimento} \underset{\$1 \neq \$1 \wedge \$2 = \$2}{\bowtie} \text{investimento} \right) \\[2ex]
\text{sottCur} = \text{sottSoc} \underset{\$5 = \$1}{\bowtie} \text{curatrici2} \\[2ex]
\text{pippo} = \Pi_{\$1} \left( \text{sottCur} \underset{\$1 = \$1 \wedge \$5 \neq \$5}{\bowtie} \text{sottCur} \right) \\[2ex]
\text{Q4} = \Pi_{\$2} \left( \text{clientiCS} \underset{\$1 = \$1}{\bowtie} \text{pippo} \right)
\end{array}
$$
``` sql
CREATE VIEW sottCur (cliente, investimento, societa) AS (
	SELECT Sott.Cliente AS cliente, Sott.Investimento AS investimento, I.SocietaFinanziaria AS societa
	FROM Sottoscrizione AS Sott, Investimento AS I, Investimento AS I1, Investimento AS I2
	WHERE   Sott.Investimento = I.Nome
		AND I.SocietaFinanziaria = I1.SocietaFinanziaria
		AND I1.Nome != I2.Nome
		AND I1.SocietaFinanziaria = I2.SocietaFinanziaria
);

SELECT C.Nome
FROM Cliente AS C, SottCurr AS S1, SottCurr AS S2
WHERE   C.Citta = 'Cosenza'
	AND C.CodiceFiscale = S1.cliente
	AND S1.cliente = S2.cliente
	AND S1.investimento = S2.investimento
	AND S1.societa != S2.societa
```


5) I clienti che hanno sottoscritto almeno un investimento di tipo “obbligazione” curati da società finanziarie di Cosenza
$$
\begin{array}{l}
\text{societaCS} = \sigma_{\$2 = \text{'CS'}}(\text{societa}) \\[2ex]
\text{invObbCS} = \Pi_{\$1}\left[ \sigma_{\$3 = \text{'obbligazione'}}(\text{investimento}) \underset{\$2 = \$1}{\bowtie} \text{societaCS}\right] \\[2ex]
\text{Q5} = \Pi_{\$1}\left( \text{sottoscrizione} \underset{\$2 = \$1}{\bowtie} \text{invObbCS} \right)
\end{array}
$$
``` sql
SELECT Sott.Cliente
FROM Sottoscrizione AS Sott, Investimento AS I, Societa AS Soc
WHERE   Soc.Citta = 'Cosenza'
	AND I.TipoInvestimento = 'Obbligazione'
	AND I.SocietaFinanziaria = Soc.Nome
	AND Sott.Investimento = I.Nome
```


6) I clienti che non hanno sottoscritto alcun investimento di tipo “obbligazione”
$$
\begin{array}{l}
\text{Q6} = \Pi_{\$1}(\text{cliente}) - \Pi_{\$1}\left[ \sigma_{\$6 = \text{'obbligazione'}}\left( \text{sottoscrizione} \underset{\$2 = \$1}{\bowtie} \text{investimento}\right) \right]
\end{array}
$$
``` sql
SELECT C.CodiceFiscale AS cliente
FROM Cliente AS C

EXCEPT

SELECT Sott.Cliente AS cliente
FROM Sottoscrizione AS Sott, Investimento AS I
WHERE   I.TipoInvestimento = 'Obbligazione'
	AND Sott.Investimento = I.Nome
```

7) Le città dei clienti che non hanno sottoscritto alcun investimento di tipo “obbligazione”
$$
\text{Q7} = \Pi_{\$3} \left( \text{cliente} \underset{\$1 = \$1}{\bowtie} \text{Q6} \right)
$$
``` sql
CREATE VIEW ClienteObb (cliente) AS (
	SELECT C.CodiceFiscale AS cliente
	FROM Cliente AS C
	
	EXCEPT
	
	SELECT Sott.Cliente AS cliente
	FROM Sottoscrizione AS Sott, Investimento AS I
	WHERE   I.TipoInvestimento = 'Obbligazione'
		AND Sott.Investimento = I.Nome
);

SELECT C.Citta
FROM Cliente AS C, ClienteObb
WHERE C.CodiceFiscale = ClienteObb.cliente
```


8) Le città che non hanno nessun cliente che ha sottoscritto almeno un investimenti di tipo “obbligazione”
$$
\begin{array}{l}
\text{clienteObb} = \Pi_{\$1}\left[ \sigma_{\$6 = \text{'obbligazione'}}\left( \text{sottoscrizione} \underset{\$2 = \$1}{\bowtie} \text{investimento}\right) \right] \\[2ex]
\text{Q8} = \Pi_{\$3}(\text{cliente}) - \Pi_{\$3}\left( \text{cliente} \underset{\$1 = \$1}{\bowtie} \text{clienteObb} \right)
\end{array}
$$
``` sql
SELECT C.Citta AS citta
FROM Cliente AS C

EXCEPT

SELECT C.Citta AS citta
FROM Cliente AS C, Sottoscrizione AS S, Investimento AS I
WHERE   S.Investimento = I.Nome
	AND I.TipoInvestimento = 'Obbligazione'
	AND S.Cliente = C.CodiceFiscale
```

9) Le città dei clienti che hanno sottoscritto investimenti, ma non di tipo “obbligazione”
$$
\begin{array}{l}
\text{clientiNoObb} = \Pi_{\$1}(\text{sottoscrizione}) - \text{clienteObb} \\[2ex]
\text{Q9} = \Pi_{\$3}\left( \text{cliente} \underset{\$1 = \$1}{\bowtie} \text{clientiNoObb} \right)
\end{array}
$$
``` sql
CREATE VIEW clientiNoObb (cliente) AS (
	SELECT S.Cliente
	FROM Sottoscrizione AS S
	
	EXCEPT
	
	SELECT S.Cliente AS cliente
	FROM Sottoscrizione AS S, Investimento AS I
	WHERE   S.Investimento = I.Nome
		AND I.TipoInvestimento = 'Obbligazione'
);

SELECT C.citta
FROM clientiNoObb, Cliente
WHERE Cliente.CodiceFiscale = clientiNoObb.cliente
```


10) I clienti che hanno sottoscritto tutti gli investimenti di tipo “obbligazione” curati da società finanziarie di Cosenza.
tutti i clienti - clienti(tutte le possibili coppie (cliente|investimento) - quelle reali)
$$
\begin{array}{l}
\text{clientiNo} = \Pi_{\$1}\left\{[\Pi_{\$1}(\text{cliente}) \times \text{invObbCS}] - \Pi_{\$1, \$2}(\text{sottoscrizione})\right\} \\[2ex]
\text{Q10} = \Pi_{\$1}(\text{cliente}) - \text{clientiNo}
\end{array}
$$
``` sql
CREATE VIEW clientiNo (cliente, investimento) AS (
	SELECT C.CodiceFiscale AS cliente, I.Nome AS investimento
	FROM Cliente AS C, Investimento AS I, Societa AS S
	WHERE   I.TipoInvestimento = 'Obbligazione'
		AND S.Citta = 'Cosenza'
		AND I.SocietaFinanziaria = I.Nome
	
	EXCEPT
	
	SELECT S.Cliente AS cliente, S.Investimento AS investimento
	FROM Sottoscrizione AS S
);

SELECT C.CodiceFiscale AS cliente
FROM Cliente AS C

EXCEPT

SELECT clientiNo.cliente
FROM clientiNo
```


11) Coppie di clienti `<C1,C2>` che hanno sottoscritto investimenti curati dallo stesso insieme di società finanziarie
trovo tutte le coppie $(c|s)$ tali che il cliente $c$ non ha sottoscritto investimenti curati dalla società $s$
$$ \text{csNo} = [\Pi_{\$ 1}(\text{Cliente}) \times \Pi_{\$ 1} (\text{Societa})] - \Pi_{\$ 1, \$ 5} \left( \text{Sottoscrizione} \underset{\$ 2 = \$ 1}{\bowtie} \text{Investimento}\right) $$
trovo le coppie di clienti $(c_{1}|c_{2})$ tali che $c_{1}$ ha sottoscritto qualche investimento curato da una società che non cura alcun investimento di $c_{2}$
$$
\text{coppieNo} = \Pi_{\$ 1, \$ 8}\left[\left( \text{Sottoscrizione} \underset{\$ 2 = \$ 1}{\bowtie} \text{Investimento} \right) \underset{\$ 5 = \$ 2}{\bowtie} \text{csNo}\right]
$$
tutte le possibili coppie di clienti (meno quelle con cliente uguale o coppia già presente con posizione invertita) a cui sottraggo `coppieNo` (due volte per il viceversa)
$$
\text{Q11} = \left[ \Pi_{\$ 1, \$ 4}\left( \text{Cliente} \underset{\$ 1 < \$ 1}{\bowtie} \text{Cliente}\right) - \text{coppieNo} \right] - \Pi_{\$ 2, \$ 1}(\text{CoppieNo})
$$
``` sql
CREATE VIEW csNo (cliente, societa) AS (
	SELECT C.CodiceFiscale AS cliente, S.nome AS societa
	FROM Cliente AS C, Societa AS S
	
	EXCEPT
	
	SELECT S.cliente AS cliente, I.societaFinanziaria AS societa
	FROM Sottoscrizione AS S, Investimento AS I
	WHERE S.investimento = I.nome
);

CREATE VIEW coppieNo (c1, c2) AS (
	SELECT S.cliente AS c1, csNo.cliente AS c2
	FROM Sottoscrizione AS S, Investimento AS I, csNo
	WHERE   S.investimento = I.nome
		AND I.societaFinanziaria = csNo.societa
);

SELECT C1.codiceFiscale AS c1, C2.codiceFiscale AS c2
FROM Cliente AS C1, Cliente AS C2
WHERE C1.codiceFiscale < C2.codiceFiscale

EXCEPT

SELECT *
FROM coppieNo

EXCEPT

SELECT coppieNo.c2, coppieNo.c1
FROM coppieNo
```

12) Per ogni società finanziaria che gestisca almeno 50 investimenti, restituire il clienti che abbia sottoscritto il maggior numero di investimenti di quella società finanziaria, considerando solo gli investimenti di importo superiore a 5000 euro. L’importo corrisposto per una singola sottoscrizione di investimento è pari al numero di quote sottoscritte moltiplicato per il valore di una singola quota.
``` sql
CREATE VIEW societaOk(societa) AS (
	SELECT I.SocietaFinanziaria AS societa
	FROM Investimento I, Sottoscrizione S
	WHERE   S.Investimento = I.nome
		AND (I.ValoreSingolaQuota * S.NumeroQuote) > 5000
	GROUP BY I.SocietaFinanziaria
	HAVING COUNT(*) >= 50
);

-- mi serve una view societa-cliente-count
 CREATE VIEW SocCliCount(societa, cliente, tot) AS (
	 SELECT I.SocietaFinanziaria, S.Cliente, COUNT(*)
	 FROM Investimento I, Sottoscrizione S
	 WHERE   I.Nome = S.Investimento
		 AND I.SocietaFinanziaria IN (SELECT * FROM societaOK)
	 GROUP BY I.SocietaFinanziaria, S.Cliente
 );

SELECT X.societa, X.societa
FROM SocCliCount X
WHERE X.tot IN (SELECT MAX(tot)
				FROM SocCliCount X2
				WHERE X.societa = X2.societa);
```

13) Per ogni città i cui clienti hanno sottoscritto almeno 100 investimenti di tipo “fondo azionario”, restituire il cliente che ha investito complessivamente di più considerando tutte le sue sottoscrizioni di investimenti. L’importo corrisposto per una singola sottoscrizione di investimento è pari al numero di quote sottoscritte moltiplicato per il valore di una singola quota.
``` sql
CREATE VIEW cittaOk(citta) AS (
	SELECT C.citta
	FROM Investimento I, Sottoscrizione S, Cliente C
	WHERE   I.TipoInvestimento = "fondo azionario"
		AND S.Investimento = I.Nome
		AND S.Cliente = C.CodiceFiscale
	GROUP BY C.Citta
	HAVING COUNT(*) >= 100
);

-- cliente|citta|quanto ha investito
CREATE VIEW CliInv (cliente, citta, investito) AS (
	SELECT S.Cliente, C.citta, SUM(S.NumeroQuote * I.ValoreSingolaQuota)
	FROM Sottoscrizione S, Investimento I, Cliente C, cittaOk
	WHERE   I.Nome = S.Investimento
		AND S.Cliente = C.CodiceFiscale
		AND C.citta = cittaOk.citta
	GROUP BY S.Cliente, S.citta
);

SELECT CI1.citta AS citta, AS cliente
FROM CliInv AS CI1
WHERE CI1.investito IN (SELECT MAX(CI2.investito)
						FROM CliInv AS CI2
						WHERE CI1.citta = CI2.citta);
```
# Prova esame 8 luglio 2019
## Esercizio 4
Sia dato il seguente schema di database:
- $\text{Tratta}(\underline{\text{codice}}, \text{stazionePartenza}, \text{stazioneDestinazione}, \text{distanza})$
- $\text{Autobus}(\underline{\text{codice}}, \text{trattaCoperta}, \text{tipologiaAutobus}, \text{data}, \text{durata})$
- $\text{Stazione}(\underline{\text{codice}}, \text{nome}, \text{città}, \text{nazione})$

con i seguenti vincoli di chiave esterna:
- $\text{Tratta}[\text{stazionePartenza}] \sqsubseteq_{FK} \text{Stazione}[\text{codice}]$
- $\text{Tratta}[\text{stazioneDestinazione}] \sqsubseteq_{FK} \text{Stazione}[\text{codice}]$
- $\text{Autobus}[\text{trattaCoperta}] \sqsubseteq_{FK} \text{Tratta}[\text{codice}]$

1) I nomi delle stazioni della città di Torino
$$
\text{Q1} = \Pi_{\$ 2}[\sigma_{\$ 3 = \text{'Torino'}}(\text{Stazione})]
$$
``` sql
SELECT nome
FROM Stazione
WHERE citta = 'Torino';
```
2) I nomi delle stazioni che sono il punto di partenza di almeno due tratte
$$
\text{Q2} = \Pi_{\$ 2}\left[ \text{Stazione} \underset{\$ 1 = \$ 2}{\bowtie} \left( \text{Tratta} \underset{\$ 2 = \$ 2 \wedge \$ 1 \neq \$ 1}{\bowtie}\text{Tratta} \right) \right]
$$
``` sql
SELECT S.nome
FROM Stazione S, Tratta T1, Tratta T2
WHERE   T1.stazionePartenza = T2.stazionePartenza
	AND T1.codice != T2.codice
	AND S.codice = T1.stazionePartenza;
```

3) Le tratte coperte da almeno due autobus di uguale tipologia (NB: una stazione è coperta da una tratta se ne è stazione di partenza o di destinazione).
$$
\text{Q3} = \Pi_{\$ 1}\left[ \text{Tratta} \underset{\$ 1 = \$ 2 \wedge \$ 1 = \$ 7}{\bowtie} \left( \text{Autobus} \underset{\$ 1 \neq \$ 1 \wedge \$ 3 = \$ 3}{\bowtie} \text{Autobus}\right) \right]
$$
``` sql
SELECT T.codice
FROM Tratta T, Autobus A1, Autobus A2
WHERE   A1.codice != A2.codice
	AND A1.tipologiaAutobus = A2.tipologiaAutobus
	AND T.codice = A1.trattaCoperta
	AND T.codice = A2.trattaCoperta;
```

4) I nomi delle stazioni che sono il punto di partenza di almeno due tratte, ciascuna delle quali è coperta da almeno due autobus di uguale tipologia (NB: una stazione è coperta da una tratta se ne è stazione di partenza o di destinazione).
$$
\begin{array}{l}
\text{TrattaOk} = \Pi_{\$ 1, \$ 2}\left[ \text{Tratta} \underset{\$ 1 = \$ 2 \wedge \$ 1 = \$ 7}{\bowtie} \left( \text{Autobus} \underset{\$ 1 \neq \$ 1 \wedge \$ 3 = \$ 3}{\bowtie} \text{Autobus}\right) \right] \\[2ex]
\text{Q4} = \Pi_{\$ 2}\left[ \text{Stazione} \underset{\$ 1 = \$ 2}{\bowtie} \left( \text{TrattaOk} \underset{\$ 2 = \$ 2 \wedge \$ 1 \neq \$ 1}{\bowtie}\text{TrattaOk} \right) \right]
\end{array}
$$
``` sql
CREATE VIEW TrattaOk (codice, stazionePartenza) AS (
	SELECT T.codice, T.stazionePartenza
	FROM Tratta T, Autobus A1, Autobus A2
	WHERE   A1.codice != A2.codice
		AND A1.tipologiaAutobus = A2.tipologiaAutobus
		AND T.codice = A1.trattaCoperta
		AND T.codice = A2.trattaCoperta
);

SELECT S.nome
FROM Stazione S, TrattaOk T1, TrattaOk T2
WHERE   T1.stazionePartenza = T2.stazionePartenza
	AND T1.codice != T2.codice
	AND S.codice = T1.stazionePartenza;
```


5) Le tipologie di autobus per le quali almeno un autobus copre una tratta di distanza superiore a 500 km
$$
\text{Q5} = \Pi_{\$ 3}\left\{\text{Autobus} \underset{\$ 2 = \$ 1}{\bowtie} [\sigma_{\$ 4 > 500}(\text{Tratta})]\right\}
$$
``` sql
SELECT A.tipologia
FROM Autobus AS A, Tratta AS T
WHERE   A.trattaCoperta = T.codice
	AND T.distanza > 500;
```


6) Le tipologie di autobus delle quali non esiste alcun autobus che copra una tratta che parte dalla città di Roma e che copre una distanza inferiore a 200 km.
$$
\begin{array}{l}
\text{autobusNo} = \Pi_{\$ 1, \$ 3}\left\{\text{Autobus} \underset{\$ 2 = \$ 1}{\bowtie} [\sigma_{\$ 4 < 200 \wedge \$ 2 = \text{'Roma'}}(\text{Tratta})]\right\} \\[2ex]
\text{Q6} = \Pi_{\$ 2} [\Pi_{\$ 1, \$ 3}(\text{Autobus}) - \text{AutobusNo}]
\end{array}
$$
``` sql
CREATE VIEW autobusSi (codice, tipologiaAutobus) AS (
	SELECT codice, tipologiaAutobus
	FROM Autobus
	
	EXCEPT
	
	SELECT A.codice, A.tipologiaAutobus
	FROM Autobus AS A, Tratta AS T
	WHERE   A.trattaCoperta = T.codice
		AND T.distanza < 200
		AND T.stazionePartenza = 'Roma'
);

SELECT tipologiaAutobus
FROM autobusSi
```


7) Le coppie di stazioni tali che gli insiemi di tipologie di autobus che partono da ciascuna di esse sono uguali.
tutte le coppie $(s|t)$ tali che dalla stazione $s$ non partono autobus di tipologia $t$
$$
\text{stNo} = \Pi_{\$ 1, \$ 7}(\text{Stazione} \times \text{Autobus}) - \Pi_{\$ 2, \$ 7} \left( \text{Tratta} \underset{\$ 1 = \$ 2}{\bowtie} \text{Autobus} \right)
$$
trovo le coppie di stazioni $(s_{1}|s_{2})$ tali che da $s_{1}$ parte una tipologia di autobus che non parte da $s_{2}$
$$
\text{coppieNo} = \Pi_{\$ 7, \$ 10}\left[ \left( \text{Autobus} \underset{\$ 2 = \$ 1}{\bowtie} \text{Tratta} \right) \underset{\$ 3 = \$ 2}{\bowtie} \text{stNo}\right]
$$
tutte le possibili coppie di stazioni - quelle presenti in `coppieNo` due volte
$$
\text{Q7} = \left[ \Pi_{\$ 1, \$ 5}\left( \text{Stazione} \underset{\$ 1 < \$ 1}{\bowtie} \text{Stazione} \right)- \text{coppieNo} \right] - \Pi_{\$ 2, \$ 1} (\text{coppieNo})
$$
``` sql
CREATE VIEW stNo (stazione, tipo) AS (
	SELECT S.codice AS stazione, A.tipologiaAutobus AS tipo
	FROM Stazione AS S, Autobus AS A
	
	EXCEPT
	
	SELECT T.stazionePartenza AS stazione, A.tipologiaAutobus AS tipo
	FROM Tratta AS T, Autobus AS A
	WHERE T.codice = A.trattaCoperta
);

CREATE VIEW coppieNo (s1, s2) AS (
	SELECT T.stazionePartenza AS s1, stNo.stazione AS s2
	FROM Autobus AS A, Tratta AS T, stNo
	WHERE   A.trattaCoperta = T.codice
		AND A.tipologiaAutobus = stNo.tipologia
):

SELECT St1.codice AS s1, St2.codice AS s2
FROM Stazione AS St1, Stazione AS St2
WHERE St1.codice < St2.codice

EXCEPT

SELECT *
FROM coppieNo

EXCEPT

SELECT s2, s1
FROM coppieNo
```

8) Per ogni stazione S, fra le tratte che hanno S come `stazioneDestinazione`, trova quella coperta dal maggior numero di autobus.
``` sql
CREATE VIEW trattaNum (tratta, destinazione, n) AS (
	SELECT A.trattaCoperta, T.stazioneDestinazione, COUNT(*) AS n
	FROM Autobus A, Tratta T
	WHERE A.trattaCoperta = T.codice
	GROUP BY A.trattaCoperta, T.stazioneDestinazione
);

SELECT TN1.destinazione, TN1.tratta
FROM trattaNum TN1
WHERE TN1.n IN(SELECT MAX(TN2.n)
			FROM trattaNum TN2
			WHERE TN1.destinazione = TN2.destinazione);
```

9) Per ogni stazione S che è partenza di almeno 200 tratte, indicare la tratta T dalla quale partono il maggior numero di autobus e la cui stazione di destinazione è S, considerando solo le tratte T la cui stazione di partenza S è una stazione da cui partono almeno 20 tratte.
``` sql
CREATE VIEW tratteNum (tratta, destinazione, n) AS (
	SELECT A.trattaCoperta, T.stazioneDestinazione, COUNT(*)
	FROM Tratta T, Autobus A
	WHERE A.trattaCoperta = T.codice
	AND T.stazionePartenza IN ( SELECT T2.stazionePartenza
								FROM Tratta T2
								GROUP BY T2.stazionePartenza
								HAVING COUNT(*) >= 20)
	GROUP BY A.trattaCoperta, T.stazioneDestinazione
);

CREATE VIEW almeno200 (stazione) AS (
	SELECT T.stazionePartenza
	FROM Tratta T
	GROUP BY T.stazionePartenza
	HAVING COUNT(*) >= 200
);

SELECT T.stazioneDestinazione, T.codice
FROM tratteNum TN1, Tratta T
WHERE T.codice = TN1.tratta
AND T.stazioneDestinazione IN (SELECT * FROM almeno200)
AND TN1.n IN (  SELECT MAX(TN2.n)
				FROM tratteNum TN2
				WHERE TN2.destinazione = T.stazioneDestinazione);
```

10) Per ogni città C in cui esiste un numero di stazioni superiore alle stazioni della città di Roma, restituire ogni tipologia di autobus che, sommando le tratte percorse dagli autobus di tale tipologia che partono da una stazione di C, ricopre la minima distanza cumulativa.
``` sql
CREATE VIEW cittaC (citta) AS (
	SELECT DISTINCT S.citta
	FROM Stazione S
	WHERE S.citta IN ( SELECT S1.citta
						FROM Stazione S1
						GROUP BY S1.citta
						HAVING COUNT(*) > ( SELECT COUNT(*)
											FROM Stazione S2
											WHERE S2.citta = "Roma"))
);

CREATE VIEW CTD(citta, tipologia, distanza) AS (
	SELECT S.citta, A.tipologiaAutobus, SUM(T.distanza)
	FROM Stazione S, Autobus A, Tratta T
	WHERE A.trattaCoperta = T.codice
	AND T.stazionePartenza = S.codice
	AND S.citta IN (SELECT * FROM cittaC)
	GROUP BY S.citta, A.tipologiaAutobus
);

SELECT CTD1.citta, CTD1.tipologia 
FROM CTD AS CTD1
WHERE CTD1.distanza IN (SELECT MIN(CTD2.distanza)
						FROM CTD AS CTD2
						WHERE CTD2.citta = CTD1.citta)
```
# Prova esame 24 marzo 2022
## Esercizio 4
Sia dato il seguente schema di database:
- $\text{APPARTAMENTO}(\underline{\text{condominio}}, \underline{\text{interno}}, \text{superficie})$
- $\text{CONDOMINIO}(\underline{\text{nome}}, \text{indirizzo}, \text{citta})$
- $\text{INQUILINO}(\underline{\text{codicefiscale}}, \text{nome}, \text{cognome}, \text{città}, \text{età})$
- $\text{AFFITTO}(\text{inquilino}, \text{appCondominio}, \text{appInterno}, \text{dataInizio}, \text{durataMesi}, \text{importoMensile})$

con i seguenti vincoli di chiave esterna:
- $\text{APPARTAMENTO}[\text{condominio}] \sqsubseteq_{FK} \text{CONDOMINIO}[\text{nome}]$
- $\text{AFFITTO}[\text{inquilino}] \sqsubseteq_{FK} \text{INQUILINO}[\text{codicefiscale}]$
- $\text{AFFITTO}[\text{appCondominio}, \text{appInterno}] \sqsubseteq_{FK} \text{APPARTAMENTO}[\text{condominio}, \text{interno}]$

1) I condomini di Rende che hanno almeno due appartamenti, ciascuno dei quali è stato fittato ad almeno due inquilini diversi nell'anno 2021
$$
\begin{array}{l}
\text{AFFITTO2021} = \sigma_{\$4 = 2021}(\text{AFFITTO}) \\[2ex]
\text{INQUILINIDIV} = \Pi_{\$2, \$3}\left(\text{AFFITTO2021} \underset{\$2 = \$2 \wedge \$3 = \$3 \wedge \$1 \neq \$1}{\bowtie} \text{AFFITTO2021}\right) \\[2ex]
\text{COND} = \Pi_{\$1}\left(\text{INQUILINIDIV} \underset{\$1 = \$1 \wedge \$2 \neq \$2}{\bowtie} \text{INQUILINIDIV}\right) \\[2ex]
\text{Q1} = \Pi_{\$2, \$3, \$4}\left(\text{COND} \underset{\$1 = \$1}{\bowtie} \sigma_{\$3 = \text{'RENDE'}}(\text{CONDOMINIO})\right)
\end{array}
$$
``` sql
SELECT C.*
FROM Affitto A1, Affitto A2, Affitto A3, Affitto A4, Condominio C
WHERE A1.dataInizio = 2021 AND A2.dataInizio = 2021
  AND A3.dataInizio = 2021 AND A4.dataInizio = 2021
  -- appartamento 1: due inquilini diversi
  AND A1.appCondominio = A2.appCondominio AND A1.appInterno = A2.appInterno
  AND A1.inquilino != A2.inquilino
  -- appartamento 2: due inquilini diversi
  AND A3.appCondominio = A4.appCondominio AND A3.appInterno = A4.appInterno
  AND A3.inquilino != A4.inquilino
  -- i due appartamenti sono nello stesso condominio ma diversi
  AND A1.appCondominio = A3.appCondominio AND A1.appInterno != A3.appInterno
  AND C.citta = 'Rende' AND C.nome = A1.appCondominio
```

2) I condomini di Rende che non hanno affittato alcun appartamento nell'anno 2020
$$
\begin{array}{l}
\text{AFFITTO2020} = \Pi_{\$2}\left[\sigma_{\$4 = 2020}(\text{AFFITTO})\right] \\[2ex]
\text{Q2} = \Pi_{\$1}\left(\sigma_{\$3 = \text{'RENDE'}}(\text{CONDOMINIO})\right) - \text{AFFITTO2020}
\end{array}
$$
``` sql
SELECT C.nome AS cond
FROM Condominio AS C
WHERE C.citta = 'Rende'

EXCEPT

SELECT A.appCondominio AS cond
FROM Affitto
WHERE A.dataInizio = 2020
```

3) I condomini di Rende che hanno affittato appartamenti solo ad inquilini della città di Cosenza
$$
\begin{array}{l}
\text{INQNOCOS} = \text{INQUILINO} - \sigma_{\$4 = \text{'CS'}}(\text{INQUILINO}) \\[2ex]
\text{ALTRI} = \Pi_{\$12, \$13, \$14}\left[\left(\text{AFFITTO} \underset{\$1 = \$1}{\bowtie} \text{INQNOCOS}\right) \underset{\$2 = \$1}{\bowtie} \text{CONDOMINIO}\right] \\[2ex]
\text{Q3} = \sigma_{\$3 = \text{'RENDE'}}(\text{CONDOMINIO}) - \text{ALTRI}
\end{array}
$$

``` sql
CREATE VIEW inqNoCod (inquilino) AS (
	SELECT I.codiceFiscale AS inquilino
	FROM Inquilino AS I
	
	EXCEPT
	
	SELECT I.codiceFiscale AS inquilino
	FROM Inquilino AS I
	WHERE I.citta = 'Cosenza'
);

SELECT *
FROM Condominio
WHERE citta = 'Rende'

EXCEPT

SELECT C.nome nome, C.indirizzo indirizzo, C.citta citta
FROM Affitto AS A, inqNoCos AS I, Condominio AS C
WHERE   A.inquilino = I.codiceFiscale
	AND A.appCondominio = C.nome
```

4) Le coppie di nomi di inquilini che hanno affittato lo stesso insieme di appartamenti nella città di Cosenza
$$
\begin{array}{l}
\text{icNo} = \left\{ \Pi_{\$ 1}(\text{Inquilino}) \times \Pi_{\$ 1, \$ 2}\left[ \text{Appartamento} \underset{\$ 1 = \$ 1}{\bowtie}\sigma_{\$ 3 = \text{'CS'}}(\text{Condominio}) \right] \right\} - \Pi_{\$ 1, \$ 2, \$ 3}(\text{Affitto}) \\[2ex]
\text{coppieNo} = \Pi_{\$ 1, \$ 7} \left( \text{Affitto} \underset{\$ 2 = \$ 2 \wedge \$ 3 = \$ 3}{\bowtie} \text{icNo} \right) \\[2ex]
\text{coppieSi} = \left[ \Pi_{\$ 1, \$ 6} \left( \text{Inquilino} \underset{\$ 1 < \$ 1}{\bowtie} \text{Inquilino} \right) - \text{coppieNo} \right] - \Pi_{\$ 2, \$ 1}(\text{coppieNo}) \\[2ex]
\text{Q4} = \Pi_{\$ 2,\$ 9} \left[ \text{Inquilino} \underset{\$ 1 = \$ 2}{\bowtie}\left( \text{coppieSi} \underset{\$ 1 = \$ 1}{\bowtie} \text{Inquilino} \right) \right]
\end{array}
$$
``` sql
CREATE VIEW icNo (inquilino, appCondominio, appInterno) AS (
	SELECT I.codiceFiscale AS inquilino, A.condominio AS appCondominio, A.interno AS appInterno
	FROM Inquilino AS I, Appartamento AS A, Condominio AS C
	WHERE   C.citta = 'Cosenza'
		AND A.condominio = C.nome
	
	EXCEPT
	
	SELECT inquilino, appCondominio, appInterno
	FROM Affitto
);

CREATE VIEW coppieNo (i1, i2) AS (
	SELECT A.inquilino AS i1, icNo.inquilino AS i2
	FROM Affitto AS A, icNo
	WHERE A.appCondominio = icNo.appCondominio AND A.appInterno = icNo.appInterno
);

CREATE VIEW coppieSi (i1, i2) AS (
	SELECT I1.codiceFiscale AS i1, I2.codiceFiscale AS i2
	FROM Inquilino AS I1, Inquilino AS I2
	WHERE I1.codiceFiscale < I2.codiceFiscale
	
	EXCEPT
	
	SELECT *
	FROM coppieNo
	
	EXCEPT
	
	SELECT i2 AS i1, i1 AS i2
	FROM coppieNo
);

SELECT I1.nome, I2.nome
FROM Inquilino AS I1, Inquilino AS I2, coppieSi
WHERE   I1.codiceFiscale = coppieSi.i1
	AND I2.codiceFiscale = coppieSi.i2
```

5) Per ogni condominio che abbia ricavato almeno 3000€ da tutti i propri affitti iniziati nell'anno 2022, restituire l’appartamento che è stato affittato per un importo mensile massimo considerando gli affitti iniziati nel 2022 (NOTA BENE: Il ricavo di un affitto è dato da `durataMesi × importoMensile`)
``` sql
CREATE VIEW condominioOk(nome) AS (
	SELECT A.appCondominio
	FROM Affitto A
	WHERE YEAR(A.dataInizio) = 2022
	GROUP BY A.appCondominio
	HAVING SUM(A.durataMesi * A.importoMensile) >= 3000
);

SELECT Aff.appCondominio, Aff.appInterno
FROM Affitto Aff
WHERE Aff.appCondominio IN (SELECT * FROM condominioOK)
AND YEAR(Aff.dataInizio) = 2022
AND Aff.importoMensile IN ( SELECT MAX(Aff1.importoMensile)
							FROM Affitto Aff1
							WHERE YEAR(Aff1.dataInizio) = 2022
							AND Aff.appCondominio = Aff1.appCondominio)
```


# Prova esame 30 giugno 2022
## Esercizio 3
Sia dato il seguente schema di database:
- $\text{CATEGORIA}(\underline{\text{id}}, \text{nome}, \text{descrizione})$
- $\text{SCRITTORE}(\underline{\text{codicefiscale}}, \text{nome}, \text{cognome}, \text{città}, \text{età})$
- $\text{ACCREDITATO}(\underline{\text{scrittore}}, \underline{\text{categoria}})$
- $\text{ARTICOLO}(\text{scrittore}, \text{categoria}, \text{titolo}, \text{data})$

con i seguenti vincoli di chiave esterna:
- $\text{ACCREDITATO}[\text{scrittore}] \sqsubseteq_{FK} \text{SCRITTORE}[\text{codicefiscale}]$
- $\text{ACCREDITATO}[\text{categoria}] \sqsubseteq_{FK} \text{CATEGORIA}[\text{id}]$
- $\text{ARTICOLO}[\text{scrittore}] \sqsubseteq_{FK} \text{SCRITTORE}[\text{codicefiscale}]$
- $\text{ARTICOLO}[\text{categoria}] \sqsubseteq_{FK} \text{CATEGORIA}[\text{id}]$

dove la relazione ACCREDITATO riporta le coppie $S, C$ tali che lo scrittore $S$ è accreditato a scrivere articoli della categoria $C$.

1) I nomi degli scrittori che hanno redatto almeno due articolo di categoria “Cronaca”
$$
\begin{array}{l}
\text{artC} = \Pi_{\$1, \$2, \$3, \$4}\left[\sigma_{\$6 = \text{'cronaca'}}\left( \text{articolo} \underset{\$2 = \$1}{\bowtie} \text{categoria} \right)\right] \\[2ex]
Q = \Pi_{\$2}\left[\text{scrittori} \underset{\$1 = \$1}{\bowtie}\left(\text{artC} \underset{\$ 1 = \$ 1 \wedge \$2 \neq \$2}{\bowtie} \text{artC}\right)\right]
\end{array}
$$
``` sql
CREATE VIEW artC (scrittore, categoria) AS (
	SELECT A.scrittore scrittore, A.categoria categoria
	FROM Articolo A, Categoria C
	WHERE   C.nome = 'cronaca'
		AND A.categoria = C.id
);

SELECT S.nome
FROM Scrittore AS S, artC AS A1, artC AS A2
WHERE   A1.scrittore = A2.scrittore
	AND A1.categoria != A2.categoria
	AND S.codiceFiscale = A1.scrittore
```

2)  I nomi delle categorie di cui esiste una coppia di articoli redatti da scrittori diversi accreditati per tale categoria, dove ciascuno di tali scrittori ha scritto articoli di almeno due categorie differenti nell'anno 2018
$$
\begin{array}{l}
\text{catDiff2018} = \Pi_{\$1}\left\{[\sigma_{\$4 = 2018}(\text{articolo})] \underset{\$1 = \$1 \wedge \$2 \neq \$2}{\bowtie} [\sigma_{\$4 = 2018}(\text{articolo})]\right\} \\[2ex]
\text{acc2018} = \Pi_{\$1, \$2}\left( \text{accreditato} \underset{\$1 = \$1}{\bowtie} \text{catDiff2018}\right) \\[2ex]
Q = \Pi_{\$2}\left(\text{categoria} \underset{\$1 = \$2}{\bowtie}\left\{\left[\left(\text{articolo} \underset{\$1 \neq \$1 \wedge \$2 = \$2}{\bowtie} \text{articolo}\right) \underset{\$1 = \$1 \wedge \$2 = \$2}{\bowtie} \text{acc2018}\right] \underset{\$5 = \$1 \wedge \$6 = \$2}{\bowtie} \text{acc2018}\right\}\right)
\end{array}
$$
``` sql
CREATE VIEW catDiff2018 (scrittore) AS (
	SELECT A1.scrittore AS scrittore
	FROM Articolo A1, Articolo A2
	WHERE   A1.data = 2018 AND A2.data = 2018
		AND A1.scrittore = A2.scrittore
		AND A1.categoria != A2.categoria
);

CREATE VIEW acc2018 (scrittore, categoria) AS (
	SELECT A.scrittore scrittore, A.categoria categoria
	FROM Accreditato A, catDiff2018 cat
	WHERE A.scrittore = cat.scrittore
);

SELECT C.nome AS nome
FROM Categoria C, Articolo A1, Articolo A2, acc2018 acc1, acc2018 acc2
WHERE   A1.scrittore != A2.scrittore AND A1.categoria = A2.categoria
	AND A1.scrittore = acc1.scrittore AND A1.categoria = acc1.categoria
	AND A2.scrittore = acc2.scrittore AND A2.categoria = acc2.categoria
	AND C.id = A1.categoria
```

3) Gli scrittori della città di Genova che hanno scritto solo articoli di categorie per le quali non sono accreditati
scrittori della città di genova - scrittori che hanno scritto articoli di categorie per le quali sono accreditati
$$
\text{Q3} = \Pi_{\$ 1}[\sigma_{\$ 4 = \text{'Genova'}}(\text{Scrittore})] - \Pi_{\$ 1} \left( \text{Articolo} \underset{\$ 1 = \$ 1 \wedge \$ 2 = \$ 2}{\bowtie} \text{Accreditato} \right)
$$
``` sql
SELECT S.codiceFiscale AS scrittore
FROM Scrittore S
WHERE S.citta = 'Genova'

EXCEPT

SELECT Art.scrittore
FROM Articolo Art, Accreditato Acc
WHERE Art.scrittore = Acc.scrittore AND Art.categoria = Acc.categoria
```


4) Le coppie di scrittori `<S1,S2>` che hanno scritto articoli per lo stesso insieme di categorie
$$
\begin{array}{l}
\text{scNo} = \Pi_{\$ 1, \$ 7} (\text{Scrittore} \times \text{Articolo}) - \Pi_{\$ 1, \$ 2}(\text{Articolo}) \\[2ex]
\text{coppieNo} = \Pi_{\$ 1, 5}\left( \text{Articolo} \underset{\$ 2 = \$ 2}{\bowtie} \text{scNo} \right) \\[2ex]
\text{Q4} = \left[ \Pi_{\$ 1, \$ 6}\left( \text{Scrittore} \underset{\$ 1 < \$ 1}{\bowtie} \text{Scrittore} \right) - \text{coppieNo} \right] - \Pi_{\$ 2, \$ 1}(\text{coppieNo})
\end{array}
$$
``` sql
CREATE VIEW scNo (scrittore, categoria) AS (
	SELECT S.codiceFiscale scrittore, A.categoria categoria
	FROM Scrittore S, Articolo A
	
	EXCEPT
	
	SELECT scrittore, categoria
	FROM Articolo
);

CREATE VIEW coppieNo (s1, s2) AS (
	SELECT A.scrittore s1, scNo.scrittore s2
	FROM Articolo A, scNo
	WHERE A.categoria = scNo.categoria
);

SELECT S1.codiceFiscale s1, S2.codiceFiscale s2
FROM Scrittore S1, Scrittore S2
WHERE S1.codiceFiscale < S2.codiceFiscale

EXCEPT

SELECT *
FROM coppieNo

EXCEPT

SELECT s2 AS s1, s1 AS s2
FROM coppieNo
```

versione Nardiello, direttamente sql
coppie di scrittori `<s1,s2>` per cui
- non deve esistere una categoria per cui `s1` ha scritto articoli e `s2` non ha scritto articoli
- non deve esistere una categoria per cui `s2` ha scritto articoli e `s1` non ha scritto articoli
``` sql
SELECT S1.CF, S2.CF
FROM Scrittore S1, Scrittore S2
WHERE NOT EXISTS(SELECT *
				FROM Categoria C1, Articolo AS1
				WHERE C1.id = AS1.categoria
				AND AS1.scrittore = S1.CF
				AND C1.id NOT IN (  SELECT AS2.Categoria
									FROM Articolo AS2
									WHERE AS2.scrittore = S2.CF))
AND NOT EXISTS (SELECT *
				FROM Categoria C2, Articolo AS2
				WHERE C2.id = AS2.categoria
				AND AS2.scrittore = S2.CF
				AND C2.id NOT IN (  SELECT AS1.categoria
									FROM Articolo AS1
									WHERE AS1.scrittore = S1.CF));
```

5) Per ogni città, indicare lo scrittore che ha scritto più articoli della stessa categoria nell'anno 2020, considerando gli scrittori di età minore di 60 anni che sono accreditati per almeno 5 categorie differenti.

``` sql
CREATE VIEW scrittoreOk(scrittore) AS (
	SELECT S.CF AS scrittore
	FROM Scrittore S, Accreditato A
	WHERE S.eta < 60
	AND A.scrittore = S.CF
	GROUP BY S.CF
	HAVING COUNT(DISTINCT A.categoria) >= 5
);

CREATE VIEW numA (scrittore, categoria, n) AS (
	SELECT A.scrittore scrittore, A.categoria categoria, COUNT(*) AS n
	FROM Articolo A
	WHERE A.scrittore IN (SELECT * FROM scrittoreOk)
	AND YEAR(A.data) = 2020
	GROUP BY A.scrittore, A.categoria
);

SELECT S1.citta, S1.CF
FROM Scrittore S1, numA NA
WHERE S1.CF = NA.scrittore
AND NA.n IN(SELECT MAX(NA2.n)
			FROM numA NA2, Scrittore S2
			WHERE NA2.scrittore = S2.CF
			AND S2.citta = S1.citta)
```







---

definizione formale di chiave candidata (modello er - modello relazionale)

definizione formale di chiave esterna (modello er - modello relazionale)

differenza tra schema di relazione e istanza di relazione
1. insieme ordinato di attributi che caratterizzano la relazione - prodotto cartesiano del dominio degli attributi
2. la struttura della tabella - sottoinsieme dello schema - insieme di tuple che possono essere contenute all'interno di una tabella

dato uno schema di relazione...
data la chiave definita come
si definisce chiave candidata
se per ogni tupla
succede qualcosa
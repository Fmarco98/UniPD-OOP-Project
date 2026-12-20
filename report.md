<!--
Modello di relazione per il progetto di laboratorio di Programmazione ad
Oggetti. L'utilizzo del modello è obbligatorio.

I commenti come questo spiegano cosa ci si aspetta in ciascuna sezione e non
compaiono nel PDF, per cui non è necessario rimuoverli. Le parti tra
parentesi quadre vanno sostituite.

La relazione va consegnata sia in formato Markdown (questo file, con le
eventuali immagini) sia in formato PDF ottenuto da questo file, di massimo 4
pagine, in lingua italiana o inglese. Il file consegnato deve mantenere la
struttura del modello: le stesse sezioni nello stesso ordine, con gli stessi
titoli (o la loro traduzione, per una relazione in inglese). Fa eccezione
l'ultima sezione, da rimuovere se il progetto non è una riconsegna.

Per la conversione si può usare qualsiasi strumento, per esempio Pandoc
(pandoc report.md -o report.pdf) o un'estensione per Markdown del proprio
editor. Prima della consegna conviene controllare il PDF ottenuto: immagini,
tabelle e numero di pagine.

Diagrammi e schermate si inseriscono come immagini, per esempio
![Gerarchia degli stati](diagrammi/stati.png), salvando i file accanto alla
relazione.
-->

# Relazione del progetto di Programmazione ad Oggetti

**Nome:** [Nome]

**Cognome:** [Cognome]

**matricola:** [0000000]

**Titolo:** [titolo del bestiario]

## Introduzione

<!--
Una breve panoramica del bestiario realizzato, che permetta al valutatore di
capire quali nemici sono presenti e come si comportano nel gioco. Circa 200
parole, senza immagini.

Conviene descrivere ogni tipo di nemico dal punto di vista del giocatore (come
si muove, quando attacca, come reagisce), rimandando alle sezioni successive
la descrizione delle classi.
-->

[Testo]

## Gerarchie di classi e struttura delle scene

<!--
Le principali gerarchie di classi, in particolare quella degli stati, e la
struttura delle scene dei nemici.

Una buona descrizione parte da un diagramma UML delle classi e lo commenta,
spiegando le scelte di progetto. Da evitare un semplice elenco delle classi e
dei metodi: queste informazioni sono già nel diagramma, e nomi scelti bene
rendono ovvio il ruolo della maggior parte dei metodi. È invece utile
spiegare perché la gerarchia ha questa forma, per esempio perché alcuni stati
hanno una superclasse intermedia comune.

Per le scene dei nemici è utile mostrare l'albero dei nodi di almeno un
nemico, indicando quali nodi sono ereditati dalla scena base e quali sono
stati aggiunti o modificati.
-->

[Testo]

## Polimorfismo

<!--
L'utilizzo non banale del polimorfismo: quali metodi sono polimorfi, quali
classi li ridefiniscono e quale vantaggio porta questa scelta nel progetto.

Non è necessario documentare gli usi banali, come stati che differiscono solo
per il valore di un parametro o semplici getter. Un uso non banale riguarda
stati che espongono la stessa interfaccia ma si comportano in modo
profondamente diverso. Se sono stati usati design pattern, vanno indicati qui,
spiegando quale problema risolvono.

I controlli sul tipo (l'operatore is, get_class, has_method, metodi come
get_type, stringhe o enumerazioni che rappresentano il tipo di un oggetto)
non sono ammessi: un comportamento che dipende dal tipo va ottenuto con il
polimorfismo.
-->

[Testo]

## Composizione

<!--
Come i tipi di nemico sono ottenuti componendo gli stati: quali stati usa
ciascun nemico, quali stati sono condivisi da più nemici e con quali
parametri.

Va motivato quando si è scelto di riusare uno stato esistente, magari con
parametri diversi, e quando invece di crearne uno nuovo. Una tabella con i
nemici sulle righe e gli stati sulle colonne è spesso il modo più compatto
per mostrare il riuso.
-->

[Testo]

## Funzionalità aggiuntive

<!--
Le funzionalità implementate oltre a quanto richiesto dalle specifiche, per
esempio animazioni legate agli stati, effetti sonori, nemici con fasi
distinte, una seconda gerarchia polimorfica.

Vanno indicate in particolare le funzionalità che non sono evidenti giocando,
perché potrebbero passare inosservate durante la valutazione. Si possono
usare alcune schermate, evitando però un semplice elenco di immagini.
-->

[Testo]

## Rendicontazione delle ore

<!--
Le attività svolte, con le ore previste e quelle effettivamente impiegate. Non
ci sono penalità se le ore effettive differiscono da quelle previste, o se
superano di poco il monte ore indicato nelle specifiche, dato che lo studio di
un nuovo strumento richiede tempo. Se le ore effettive superano quelle
previste di più del 10%, è utile spiegarne il motivo.

La tabella seguente è solo un esempio del formato.
-->

| Attività                          | Ore previste | Ore effettive |
|-----------------------------------|-------------:|--------------:|
| Studio di Godot e dello scheletro |            3 |             4 |
| Progettazione degli stati         |            2 |             2 |
| Sviluppo degli stati              |            5 |             6 |
| Creazione delle scene dei nemici  |            2 |             2 |
| Test e debug                      |            2 |             2 |
| Stesura della relazione           |            1 |             1 |
| **Totale**                        |       **15** |        **17** |

## Differenze rispetto alla consegna precedente

<!--
Sezione obbligatoria solo per i progetti riconsegnati dopo una valutazione
insufficiente; negli altri casi va rimossa. Un progetto riconsegnato senza
questa sezione non viene valutato nuovamente e riceve la stessa valutazione
della consegna precedente.

Conviene riprendere uno per uno i punti deboli indicati nel giudizio ricevuto
e spiegare come sono stati affrontati.
-->

[Testo]

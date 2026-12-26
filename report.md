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

**Nome:** Marco **Cognome:** Casciello **Matricola:** 2186696

**Titolo:** Le creature del Labirinto

## Introduzione

<!--
Una breve panoramica del bestiario realizzato, che permetta al valutatore di
capire quali nemici sono presenti e come si comportano nel gioco. Circa 200
parole, senza immagini.

Conviene descrivere ogni tipo di nemico dal punto di vista del giocatore (come
si muove, quando attacca, come reagisce), rimandando alle sezioni successive
la descrizione delle classi.
-->

Il bestiario mantiene lo slime e introduce 3 nuovi nemici:

- **Slime**: comportamento invariato.
- **Rat**: senza target resta camuffato nella mappa (usando dei props come sprite), altrimenti lo insegue. Da camuffato ha un'area di percezione ridotta, per un "attacco a sorpresa": si rivela solo quando il target è vicino.
- **Rusher**: nemico "tank", con vita elevata e velocità ridotta. Appena acquisisce un target fa un rush, a velocità elevata, verso la posizione in cui l'ha percepito. Se la vita scende sotto il 25% passa agli "attacchi mordi e fuggi", alternando rush e fughe veloci; durante la fuga non può danneggiare il player.
- **Bomber**: nemico a distanza, danneggia il player solo indirettamente, con bombe lanciate sulla sua posizione. Un cerchio rosso mostra l'area d'impatto e, quando è completo (alpha=1.0), la bomba esplode. Dopo ogni lancio va in cooldown; se il player si avvicina troppo, fugge e poi riprende ad attaccare.

Inoltre, per rendere il gameplay più dinamico sono stati aggiunti i mob spawner e le pozioni di cura. I grafi degli stati dei nemici sono in `diagrams/grafo_degli_stati`.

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
### Gerarchia degli stati

![Gerarchia degli stati (versione estesa: `diagrams/uml/stati.png`)](diagrams/uml/stati_compatto.png){width=60% height=50%}

La sotto-gerarchia `MobSpawnerState` deriva dalla scelta di implementare i mob spawner (funzionalità aggiuntiva) con lo State Pattern. `CooldownState` deriva invece direttamente da `State`, senza classi intermedie, per due motivi che ne aumentano la riutilizzabilità:

1. non necessita di `_enemy` (introdotto da `EnemyState`): una volta attivato, il suo comportamento dipende solo da un timer;
2. è condiviso tra più entità: `Bomber` (dopo ogni bomba) e `MobSpawner` (dopo ogni orda).

`DistanceAttackState`, anziché essere una classe astratta da cui derivare i singoli attacchi a distanza (es. `BombingAttack`), è composto con un membro `DistanceAttackStrategy` che definisce come attaccare. Per l'estensione le due scelte sono equivalenti (un nuovo attacco richiede una nuova classe derivata, dallo stato o dalla strategia), ma la composizione permette, con una banale modifica al codice, di cambiare strategia dinamicamente, senza numerosi stati e una "complessa" gestione delle transizioni.

Tutte le gerarchie sono contenute in `diagrams/uml`.

### Struttura delle scene

Il `Bomber` ha l'albero più interessante (tutti gli alberi sono in `diagrams/scene_tree`).

![Albero del Bomber](diagrams/scene_tree/bomber.png){width=25% height=35%}

- **Ereditati** dalla scena `enemy`: `Sprite2D`, `CollisionShape2D`, `HealthComponent`, `Hurtbox`, `Hitbox`, `Perception`, `StateMachine`, `StateLabel` e `HealthBar` (quest'ultimo aggiunto alla scena base).
- **Aggiunti**: `Spawner` (genera le bombe); gli stati `Wander`, `Flee`, `Cooldown` e `DistanceAttack`; `BombingStrategy` (strategia usata da `DistanceAttack`).
- **Modificati**: `Sprite2D` (texture); `Hitbox` (disattivata con `active=false` e, per sicurezza, `damage=0`); `Perception` (range di 128px); `Wander`, `Flee`, `Cooldown` e `DistanceAttack` (parametri di configurazione).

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

Per favorire l'estensibilità sono stati usati diversi pattern.

### State Pattern [vincolo di progetto]

`State` definisce i metodi polimorfi `enter()`, `exit()`, `physics_update(...)` (astratto, ovvero virtuale puro), `update(...)` e `handle_input(...)`; ogni stato concreto ne ridefinisce almeno uno (`physics_update(...)` compreso).

Il pattern gestisce tramite stati il comportamento nel tempo di attori (`Enemy`, `Player`) ed elementi statici (`MobSpawner`). Nuovi nemici si possono comporre con stati esistenti o definendone di nuovi. Per esempio, in `physics_update(...)` `Camouflaged` attende il target, mentre `DistanceAttack` effettua l'attacco in base alla `DistanceAttackStrategy`.

### Template Method Pattern

Sono polimorfi `can_interact(...)` e `_on_interact(...)` di `Interactable`, `_can_consume(...)` e `_on_consume(...)` di `Consumable`, ridefiniti in `Consumable` e `HealPotion`. `interact()` è il **Template Method**.

Il pattern garantisce la corretta chiamata: l'interazione passa da `interact(...)`, che implementa la logica comune e delega alla classe derivata la parte mancante. Si evita così di ridefinire `interact(...)` e di duplicare codice (il blocco comune) in ogni derivata.

### Strategy Pattern

`perform_strategy(...)` di `DistanceAttackStrategy`, astratto e ridefinito in `BombOnPlayerAttackStrategy`, implementa lo **Strategy Pattern**: un "polimorfismo algoritmico" in cui ogni algoritmo di attacco è un override del metodo e permette un cambio "facile" della strategia in uso.

### Observer Pattern

È implementato con i segnali, per esempio `interacted` (`Interactable`), `triggered`, `mob_spawned` e `defeated` (`MobSpawner`) e `health_changed` (`HealthComponent`), e favorisce la riutilizzabilità del codice (inteso come le componenti).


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

I parametri delle transizioni non sono riportati: vedere i diagrammi in `diagrams/grafo_degli_stati`.

| Stato (parametri)                     | Slime      | Rat     | Rusher     | Bomber     |
|---------------------------------------|------------|---------|------------|------------|
| Wander (speed, radius, pause)         | 25, 40, 1  | —       | 10, 40, 1  | 20, 40, 1  |
| Chase (speed, low_health_percentage)  | 45, 0      | 45, 0   | 10, 0.25   | —          |
| Flee (speed, radius)                  | —          | —       | 90, 150    | 81, 75     |
| Rush (speed, low_health_percentage)   | —          | —       | 70, 0.25   | —          |
| Camouflaged (perception_range)        | —          | 20      | —          | —          |
| DistanceAttack (target_too_close)     | —          | —       | —          | 50         |
| Cooldown (cooldown_time)              | —          | —       | —          | 2          |

Il valore "—" indica uno stato non usato. `DistanceAttack` usa la strategia `BombOnPlayerAttackStrategy`.

Il riuso di `Wander` e `Chase` è banale e pressuppongo che non necessiti di motivazione. `Flee` è condiviso tra `Bomber` (player troppo vicino) e `Rusher` (vita sotto il 25% dopo un rush) grazie a una semplificazione: il `Bomber` fugge in una direzione casuale, non in quella migliore per allontanarsi dal player, cosa che avrebbe richiesto uno stato distinto poiché il comportamento è leggermente diverso.

`Chase` è stato esteso per gestire l'evento "vita bassa" invece di creare un nuovo tipo di inseguimento, perché è una "questione di dati". Gli altri stati sono stati creati perché hanno comportamenti differenti (es: `Camouflaged` si mimetizza, `Rush` effettua una corsa verso un punto scelto).

## Funzionalità aggiuntive

<!--
Le funzionalità implementate oltre a quanto richiesto dalle specifiche, per
esempio animazioni legate agli stati, effetti sonori, nemici con fasi
distinte, una seconda gerarchia polimorfica.

Vanno indicate in particolare le funzionalità che non sono evidenti giocando,
perché potrebbero passare inosservate durante la valutazione. Si possono
usare alcune schermate, evitando però un semplice elenco di immagini.
-->

- **UI e mappa**: aggiunta ai nemici una `HealthBar`, visibile solo dopo che hanno subito danni, e modificato l'HUD della vita del player; modificata la mappa (arena -> "il labirinto").
- **Interagibili**: introdotta l'architettura `Interactable`, con l'implementazione della `HealPotion` che ripristina tutta la vita (consumabile solo se la vita non è piena). La base è `Area2D`, per interagire con l'`Interactor` tramite collision mask; sono stati aggiunti i layer 6 ("interactables") e 7 ("interactor").

 ![Gerarchia degli interagibili](diagrams/uml/interactable.png){width=25% height=30%}

- **MobSpawner**: genera nemici quando il player lo attiva. Non può essere "ucciso", è sconfitto quando termina i nemici da generare: scelti in modo casuale fra quelli impostati (diagramma degli stati in `diagrams/grafo_degli_stati`).
- **Condizione di vittoria**: ora richiede di sconfiggere tutti i nemici e i mob spawner.

## Rendicontazione delle ore

<!--
Le attività svolte, con le ore previste e quelle effettivamente impiegate. Non
ci sono penalità se le ore effettive differiscono da quelle previste, o se
superano di poco il monte ore indicato nelle specifiche, dato che lo studio di
un nuovo strumento richiede tempo. Se le ore effettive superano quelle
previste di più del 10%, è utile spiegarne il motivo.

La tabella seguente è solo un esempio del formato.
-->

| Attività                                    | Ore previste | Ore effettive |
|---------------------------------------------|--------------|---------------|
| Studio di Godot e dello scheletro           |            3 |          2,25 |
| Progettazione degli stati                   |            2 |             2 |
| Sviluppo degli stati (e elementi necessari) |            5 |           3,5 |
| Creazione delle scene dei nemici            |            2 |           1,5 |
| Test e debug                                |            2 |           2,5 |
| Stesura della relazione                     |            1 |          1,75 |
| Mob Spawner e Interagibili                 |            ~ |          1,75 |
| UI e mappa                                  |            ~ |             1 |
| --------------------------------------------|--------------|---------------|
| **Totale**                                  |       **15** |         16,25 |

<!--
## Differenze rispetto alla consegna precedente

<!--
Sezione obbligatoria solo per i progetti riconsegnati dopo una valutazione
insufficiente; negli altri casi va rimossa. Un progetto riconsegnato senza
questa sezione non viene valutato nuovamente e riceve la stessa valutazione
della consegna precedente.

Conviene riprendere uno per uno i punti deboli indicati nel giudizio ricevuto
e spiegare come sono stati affrontati.
[Testo]
-->

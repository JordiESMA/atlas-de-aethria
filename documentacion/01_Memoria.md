# Memòria del desenvolupament amb IA

**Atlas de Aethria · Jordi (JordiESMA) · 30/11/2026**

## 1. Idea i resultat

La idea va evolucionar d’un recull de minijocs a un joc de conquesta per torns per a dues persones. L’usuari va demanar territoris que es poguessin comprar, que produïssin recursos i que permetessin entrenar tropes, amb referències a Monopoly i Catan. El prompt «depene que zona sea yo haria asi rollo catan que compras fabricas algunas haces huerto en otra entrenas tropas sabes» va portar l’agent a proposar terrenys especialitzats.

El resultat és una illa de 20 territoris en una graella de 5 × 4. Dos regnes obtenen recursos segons els daus, compren i milloren territoris, recluten tropes i ataquen els veïns. La victòria arriba en conquerir la capital rival o per puntuació després de 30 rondes. Hi ha partida local compartint ordinador i modalitat directa amb un amfitrió P2P.

La durada de 30–60 minuts era una intenció inicial. En eliminar el temporitzador, la durada real depèn dels jugadors; no s’ha mesurat amb una prova llarga d’usuaris.

![Tauler del joc](Capturas/Tablero.jpg)

## 2. Eines d’intel·ligència artificial i aportació humana

| Eina | Ús acreditat |
| --- | --- |
| OpenAI Codex | Ideació, implementació en C# i JavaScript, depuració, proves, compilació i documentació. |
| Generació d’imatges integrada en el treball amb Codex | Propostes visuals i il·lustracions de terrenys, costa i castells. La bitàcola i els missatges del redisseny descriuen aquest ús; no s’atribueix un model concret. |

Unity, Node.js, PowerShell i Git són eines de desenvolupament, no agents d’IA. No s’ha acreditat l’ús de Claude ni d’OpenCode en aquest projecte.

L’usuari va triar la direcció del joc, concretar les regles i l’estètica, comunicar errors i prioritzar correccions. Per exemple, va demanar una sola tirada, torns acabats manualment, una connexió P2P i una millora de l’obertura després de conèixer el problema de balanç. L’agent va proposar i executar els canvis tècnics. L’acceptació humana es veu en aquestes decisions i reformulacions, no en una autoria manual del codi que no consta a les evidències.

## 3. Tecnologies i què es va haver de comprovar

| Tecnologia | Per què s’utilitza | Què es va aprendre o comprovar durant el treball amb IA |
| --- | --- | --- |
| Unity 6000.6.10f1 i C# | Executable Windows, interfície i regles locals. | Compilar, executar el joc i separar el model de regles de la vista. |
| Node.js | Servei de sales executat a l’ordinador amfitrió. | Validar torns i accions al servidor; no confiar només en els botons del client. |
| HTTP i long polling | Intercanvi d’accions i actualitzacions amb UnityWebRequest. | Una sala necessita una adreça accessible; el codi de sala no resol NAT ni CGNAT. |
| Enllaços `aethria://` | Invitació amb adreça i codi. | Cal registrar el protocol a Windows i mantenir l’entrada manual com a alternativa. |
| Git i GitHub Releases | Codi, documentació i descàrrega jugable. | Diferenciar el projecte editable del paquet per jugar. |

La IA no va satisfer tots els requisits a la primera: es van revisar errors de connexió, límits de la interfície i coherència de regles. Les evidències mostren investigació i comprovacions tècniques guiades per l’agent. **No permeten afirmar que l’alumne fes una recerca externa independent sobre totes aquestes tecnologies.** Aquesta distinció respon directament a l’enunciat i evita presentar suggeriments de la IA com a coneixement personal ja consolidat.

## 4. Com van canviar les peticions el projecte

- **De compra a economia territorial:** especialitzar huorts, fàbriques, mines i casernes va donar sentit estratègic a cada zona.
- **De prototip pla a tauler llegible:** les peticions visuals van portar a diferenciar producció, nivell i tropes amb cartela, escut i fitxa.
- **De torn limitat a decisió del jugador:** es van retirar el màxim de dues accions i el temporitzador; el jugador acaba el torn manualment.
- **De proposta remota genèrica a P2P:** l’ordinador amfitrió executa el servei; el joc inclou el runtime necessari.
- **De joc funcional a joc revisat:** les simulacions van descobrir una victòria massa fàcil del primer jugador. Es va impedir encadenar atacs des de territoris acabats d’adquirir.

Els [prompts i les iteracions](02_Prompts_i_iteracions.md) relacionen aquestes decisions amb errors concrets. Els [extractes reals](03_Extractes_converses.md) permeten contrastar les formulacions originals.

## 5. Resultats i límits

Les proves del servidor repetides el 30/11/2026 passen: 100 mapes i 6.000 tirades, accions i costos, i dos clients HTTP que completen 60 torns i consulten el resultat. La simulació específica de l’atac d’obertura dona 0 victòries abans del torn rival en 5.000 intents, davant del 84,7 % documentat abans de corregir-lo. Això verifica aquesta estratègia concreta; no demostra l’equilibri global de totes les partides.

La bitàcola també recull verificacions anteriors amb Unity i dues instàncies en el mateix ordinador. La connexió entre dos ordinadors físics, la xarxa externa i la durada amb jugadors continuen pendents de prova. Els [detalls de verificació](05_Verificacio.md) separen els resultats actuals dels històrics.

## 6. Valoració del procés

El desenvolupament mostra que un resultat compilable pot conservar problemes de regles, xarxa i claredat visual. Les peticions més útils van especificar un comportament observable: tirar una vegada, entendre un nivell sense seleccionar-lo o donar al rival l’oportunitat de jugar. Les proves van transformar aquestes peticions en canvis comprovables.

El principal aprenentatge és que treballar amb un agent requereix definir què es vol, observar el resultat i reformular quan no coincideix. Les següents millores serien provar una partida real entre dos equips i mesurar durada i equilibri amb diversos jugadors.

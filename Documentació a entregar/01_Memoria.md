# Memòria del desenvolupament amb IA

**Atlas de Aethria · Jordi Estirado Martínez**  
**Procés original:** novembre de 2026 · **Documentació ampliada:** 16/12/2026

## 1. Idea, objectiu i resultat

Vaig orientar el projecte cap a un joc de conquesta per torns per a dues persones. Volia comprar territoris, obtenir recursos, entrenar tropes i conquerir. Les referències a Monopoly i Catan em servien per explicar a l'agent la compra de zones i la producció de recursos segons el tipus de territori.

El resultat és una illa de 20 territoris en una graella de 5 × 4. Hi ha horts, fàbriques, mines, casernes i dues capitals. Es guanya conquerint la capital rival o per puntuació després de 30 rondes. El projecte inclou partida local i un mode en què cada jugador utilitza el seu ordinador i un d'ells allotja la partida.

La distribució de terrenys i números varia entre mapes; les capitals mantenen posicions fixes oposades. La proposta ha evolucionat cap a l'estratègia per torns. La durada inicial desitjada de 30–60 minuts no està validada amb jugadors reals i s'allunya d'una experiència hyper-casual molt curta.

![Tauler del joc](Capturas/Tablero.jpg)

## 2. Eines d'IA utilitzades

| Eina o entorn | Ús dins del projecte | Procedència de la informació |
|---|---|---|
| ChatGPT, en format xat | Conversar sobre la idea, aclarir què volia i resoldre dubtes. | Explicació de Jordi incorporada el 16/12/2026. |
| Codex | Treballar sobre el projecte, implementar canvis, depurar, executar comprovacions, compilar i documentar. | Extractes originals seleccionats, bitàcola i projecte. |
| Sol, dins del treball amb Codex | Parlar i interactuar per concretar la proposta. | Explicació de Jordi del 16/12/2026. |
| Luna, dins del treball amb Codex | Explorar dissenys, aprofundir en les propostes i demanar revisions. | Explicació de Jordi del 16/12/2026. |
| Astra, dins del treball amb Codex | Encarregar tasques més complexes i donar impuls al desenvolupament. | Explicació de Jordi del 16/12/2026. |
| Antigravity amb Claude | Començar la base del codi. | Explicació de Jordi del 16/12/2026. |
| Antigravity amb GPT-OSS | Definir el disseny. | Explicació de Jordi del 16/12/2026; versió concreta no registrada. |
| Generació d'imatges amb IA | Explorar l'estètica i generar il·lustracions del mapa, els terrenys i els castells. | Bitàcola i extractes del redisseny; model d'imatge no especificat. |

Sol, Luna i Astra són els noms amb què he descrit els diferents usos durant el treball. La taula explica la meva manera d'utilitzar-los, sense establir una comparativa general de capacitats entre models.

Unity, C#, Node.js, HTTP, Git, GitHub i PowerShell són tecnologies i eines de desenvolupament. OpenCode apareix a l'enunciat com a exemple i no s'atribueix al projecte.

### Per què vaig combinar eines

En cada fase buscava un resultat diferent: parlar de la idea, explorar el disseny o executar canvis sobre el projecte. El criteri de tria era la tasca i el resultat que obtenia. Aquesta és una decisió pràctica del meu procés, no una prova que un model sigui sempre millor que un altre.

### Abast de les evidències

Els [extractes disponibles](03_Extractes_converses.md) són una selecció de missatges reals de Codex. Les fases amb ChatGPT i Antigravity consten per l'explicació posterior de Jordi; no s'han inventat prompts literals ni respostes originals d'aquestes sessions. Els registres previs centrats en Codex es conserven com a historial parcial del desenvolupament.

## 3. Quina ha estat la meva aportació

| La meva intervenció | Treball fet amb l'agent |
|---|---|
| Triar la conquesta per torns i concretar l'objectiu del joc. | Proposar estructures de joc i implementar les regles. |
| Demanar territoris amb funcions diferents i definir el comportament del torn. | Implementar recursos, nivells, compres i accions. |
| Orientar l'estètica i demanar revisar inici, noms, sales i mapa. | Generar propostes visuals i modificar la interfície. |
| Provar el resultat i descriure errors observables, com quedar-se connectant a una sala. | Revisar registres i codi, proposar correccions i comprovar-les. |
| Prioritzar el primer torn, l'equilibri inicial i la lectura de N3. | Aplicar l'espera per atacar, els números inicials 5/9 i el banderí daurat. |
| Demanar una entrega organitzada i una explicació del procés. | Compilar i preparar documentació i comprovacions tècniques. |

La IA ha implementat gran part del codi i ha executat les proves automàtiques registrades. La meva aportació documentada és la direcció del projecte, la concreció de necessitats, les revisions i les decisions que vaig prioritzar.

## 4. Tecnologies i investigació

| Tecnologia | Paper en el joc | Què es va haver de revisar |
|---|---|---|
| Unity i C# | Joc Windows, regles locals i interfície. | Compilació, presentació del tauler i coherència de les regles. |
| Node.js | Servei de partides executat al PC amfitrió. | Sales, torns, validació d'accions i resultat final. |
| HTTP i long polling | Comunicació asíncrona entre clients i amfitrió. | Peticions, errors de connexió, actualització de l'estat i espera de canvis. |
| Enllaços `aethria://` | Compartir la invitació amb adreça i codi de sala. | Registre del protocol a Windows i entrada manual com a alternativa. |
| Git i GitHub | Versions, projecte editable i paquet descarregable. | Separar el codi, la documentació i l'executable distribuït. |

El treball tècnic va ser guiat per l'agent. La IA va proposar solucions i va revisar aspectes com HTTP a Unity, la compilació i la connexió amb l'amfitrió. Jo vaig contrastar el comportament que veia amb el que havia demanat i vaig comunicar els problemes.

Les evidències acrediten aquest procés assistit. No hi ha un registre de fonts externes consultades personalment que permeti presentar tota la recerca tècnica com a investigació independent meva. Els punts que ara puc explicar es concreten a [arquitectura i multijugador](07_Arquitectura_i_multijugador.md): una invitació conté una adreça, un token identifica el jugador i el codi de sala no resol per si sol la connexió entre xarxes.

## 5. Què no va funcionar a la primera i cap a on va portar

| Situació | Com va evolucionar el projecte |
|---|---|
| La idea inicial era massa oberta. | Es va concretar un joc de conquesta amb compra, producció i tropes. |
| El prototip introduïa un temporitzador i dues accions màximes. | Vaig concretar una sola tirada i acabar el torn manualment. |
| Costava distingir la informació del tauler. | Es van separar producció, nivell i tropes amb cartela, escut i fitxa. |
| La connexió quedava a «Conectando a la sala». | Descriure el símptoma va portar a revisar HTTP i el tractament dels errors. |
| Alguns terrenys de nivell 1 no produïen i conquestes remotes podien quedar a N0. | Es va revisar la producció des de N1 i la coherència entre Unity i el servidor. |
| Una estratègia permetia guanyar abans que el rival jugués. | Es va impedir atacar immediatament des d'un territori nou i es va repetir aquella prova. |

Els [prompts i les iteracions](02_Prompts_i_iteracions.md) mostren les peticions i les decisions amb més detall. L'objectiu de la documentació és explicar com aquestes intervencions van canviar el joc.

## 6. Resultats i límits

L'entrega conserva registres de producció, costos, accions, partides HTTP i compilació Windows. La prova específica de l'atac inicial va passar de les 4.234 victòries d'obertura de J1 en 5.000 intents documentades a 0/5.000 amb la restricció. Aquesta comparació només avalua aquella estratègia.

La connexió entre dos equips físics, el funcionament entre xarxes diferents, l'accessibilitat i el balanç global amb jugadors encara necessiten una verificació documentada. Els [resultats de les proves](05_Verificacio.md) indiquen què s'ha comprovat i què queda pendent.

El procés m'ha ensenyat a concretar el resultat esperat, revisar la proposta rebuda i reformular les peticions quan el comportament no encaixava.

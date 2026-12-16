# Usabilitat, accessibilitat i millores futures

## 1. Estètica i lectura del tauler

Les peticions visuals van portar a revisar portada, noms, sales, mapa i resultat amb una ambientació de regnes i castells.

| Decisió | Què ajuda a entendre |
|---|---|
| Cartela clara amb el número de producció. | Quin resultat dels daus activa el territori. |
| Escut amb N1, N2 o N3. | Nivell de la casella. |
| Fitxa T amb les tropes. | Quantitat de tropes disponibles. |
| Noms, J1/J2 i colors dels regnes. | Propietari i jugador actiu. |
| Banderí daurat a N3. | Reconèixer el nivell màxim sense seleccionar cada casella. |
| Inspector amb producció i cost de millora. | Què ofereix el territori i què s'obtindria en millorar-lo. |
| Missatge sobre l'espera d'atac. | Per què una casella nova encara no pot atacar. |

**Evidències:** [tauler](Capturas/Tablero.jpg), [N2](Capturas/Nivel-2.jpg), [N3](Capturas/Nivel-3.jpg), [interfície](../Assets/Scripts/Conquest/AtlasInterface.cs) i [vista de partida](../Assets/Scripts/Conquest/AtlasMatchView.cs).

## 2. Accessibilitat: què hi ha i què falta provar

La informació combina textos, números, escuts i colors. La distinció entre jugadors i nivells també té etiquetes textuals.

Les revisions històriques inclouen captures a 1280 × 720 i 1024 × 768. No hi ha una auditoria d'accessibilitat ni proves suficients amb usuaris per acreditar totes les mides de pantalla, navegació amb teclat, mida de text ajustable o necessitats relacionades amb la percepció del color.

## 3. Millores detectades per Jordi en provar el joc

| Observació | Millora proposada |
|---|---|
| Falta un menú clar per abandonar una partida en curs. | Accés a abandonar o tornar al menú amb confirmació. |
| En online, la sortida d'un jugador hauria de resoldre el resultat del rival. | Registrar l'abandonament, mostrar derrota a qui abandona i victòria al rival. |
| Cal distingir una sortida voluntària d'un tall de connexió. | Avisar de la desconnexió i donar marge per recuperar la sessió abans de resoldre-la. |

Aquestes observacions es recullen de l'explicació de Jordi del 16/12/2026. Són treball pendent; la reorganització documental no modifica el comportament del joc.

## 4. Altres propostes per estudiar

| Part del joc | Millora concreta | Benefici |
|---|---|---|
| Menús | Ajustar volum, pantalla i mida del text. | Adaptar l'experiència a cada jugador. |
| Aprenentatge | Tutorial interactiu del primer torn i ajuda consultable durant la partida. | Entendre les regles mentre es juga. |
| Tropes | Escollir quantes tropes moure o entrenar en una operació. | Reduir pulsacions repetitives. |
| Combat | Vista prèvia i resultat més visual amb els daus i les tropes implicades. | Entendre el risc i el resultat de l'atac. |
| Economia | Conservar el resum de producció i un historial d'accions. | Consultar què ha passat després d'altres moviments. |
| Marcador | Veure els punts i els recursos propis mentre juga el rival. | Planificar i seguir la partida. |
| Accions | Ressaltar destins disponibles i explicar els recursos que falten. | Evitar intents que no es poden executar. |
| Online | Comprovar versions i afegir un estat «Preparat» abans de començar. | Reduir incompatibilitats i inicis accidentals. |
| Continuïtat | Guardar, recuperar la sessió i oferir revenja. | Continuar partides i tornar a jugar amb el mateix rival. |
| Final | Desglossar punts, mostrar la durada i conservar resultats anteriors. | Entendre com s'ha decidit el guanyador. |

## 5. Ordre de revisió

Primer, comprovar una partida real entre dos equips i el tractament de l'abandonament. Després, revisar els missatges, la facilitat d'aprenentatge i l'accessibilitat amb participants que no coneguin el joc. La durada i el balanç s'han de mesurar en diverses partides, incloent qui comença i les estratègies utilitzades.

# Enunciat i correspondència amb l'entrega

Enunciat facilitat per Jordi. La taula final indica què resol el projecte i quines comprovacions encara falten.

## Enunciat de l'activitat

Volem crear un joc molt bàsic dels de l'estil *hyper-casual games* on varis jugadors comparteixen mapa per aconseguir un objectiu. Un dels exemples que en els últims anys s'ha posat de moda és [Among Us](https://www.innersloth.com/games/among-us/).

Les regles serien les següents:

- El joc ha de permetre més d'un jugador. Això et pot portar a necessitar un *login* (o no). També hauràs de pensar una espècie de sala d'espera pels jugadors, o si hi ha algú que té el rol de *master* i inicia la partida.
- El joc ha de generar un tauler aleatori on els diferents jugadors apareixen en algun punt i han d'aconseguir un objectiu. Per exemple: en un mapa gegant en 2D els jugadors han d'aparèixer en diferents punts i guanya el primer que reculli 15 moneder d'or de les 50 que hi ha repartides per tot el mapa.

Aquest és un joc per més d'un jugador. Voldrem que cada jugador jugui des de la seva màquina, per tant, haurem de buscar algun protocol de comunicació asíncron.

Has de tenir alguna mena d'*endpoint* que gestioni una partida i retorni als jugadors el resultat de qui ha guanyat.

A més del bon funcionament del joc es valorarà l'estètica, usabilitat i accessibilitat.

**Requisit principal de l'activitat:**

A part que sigui jugable, el requisit principal d'aquesta activitat és que s'ha de desenvolupar a partir d'agents d'IA com Claude, Codex, OpenCode, etc. És igual d'important que funcioni com la documentació i exposició de com s'ha aconseguit el resultat. Algunes de les dades que el professorat voldrà saber són:

- Quines eines d'intel·ligència artificial s'han utilitzat.
- Quina idea s'ha pensat i com se li ha demanat a l'agent.
- Quins prompts o directrius s'han demanat i què ha contestat? Un bon exemple és exportar la conversa amb l'agent i destacar en la presentació els punts més importants.
- Has hagut d'investigar alguna tecnologia o tots els requisits te'ls ha satisfet la IA? Per exemple, si et suggereix l'ús de la tecnologia X, l'has investigada o has copiat el suggerit per la IA?
- Els primers resultats proporcionats per la IA han funcionat? En cas contrari quines reformulacions al codi o als prompts has hagut de fer?

Aprofita mentre vas treballant amb la IA per anar documentant allò que fas i així ja tindràs la presentació mig preparada. No ens interessa tant la resposta que la IA t'hagi donat (no facis un còpia-enganxa de la resposta de la IA en la presentació), sinó més aviat cap a quins camins t'ha portat. Presenta-ho de forma esquemàtica i entenedora.

## Com hi respon Atlas de Aethria

| Requisit | Resposta del projecte | Evidència i límit |
|---|---|---|
| Joc bàsic sobre un mapa compartit | Dos regnes competeixen en una illa de 20 territoris. | [Memòria, apartat 1](01_Memoria.md). La proposta resultant és d'estratègia per torns, més complexa que un hyper-casual curt. Cal mesurar-ne la durada i la facilitat d'aprenentatge. |
| Més d'un jugador | Dues persones; mode local i connexió directa amb un amfitrió. | [Arquitectura](07_Arquitectura_i_multijugador.md). La prova entre dos equips físics encara s'ha de documentar. |
| Login o identificació | Nom del jugador, codi de sala i token individual; no hi ha comptes d'usuari. | [Servei de sales](../server/README.md). Identificació temporal per a una partida. |
| Sala d'espera o master | L'amfitrió crea una sala i comparteix una invitació. La partida comença en entrar el segon jugador. | [Captura de la sala](Capturas/Sala.jpg) i [codi de la interfície](../Assets/Scripts/Conquest/AtlasInterface.cs). |
| Tauler aleatori i punts d'inici | La distribució de terrenys i números varia. La graella és 5 × 4 i les dues capitals tenen posicions fixes oposades. | [Regles locals](../Assets/Scripts/Conquest/ConquestGame.cs) i [servidor](../server/index.js). No es presenta la posició de les capitals com a aleatòria. |
| Objectiu compartit i guanyador | Conquerir la capital rival o guanyar per puntuació després de 30 rondes. | [Regles vigents](06_Regles_1.2.md) i [captura del resultat](Capturas/Resultado.jpg). |
| Un ordinador per jugador i protocol asíncron | Unity envia peticions HTTP asíncrones; el servei utilitza long polling per comunicar canvis. | [Arquitectura, apartats 3 i 4](07_Arquitectura_i_multijugador.md). Les proves disponibles al mateix PC no substitueixen una prova entre màquines. |
| Endpoint que gestiona la partida i retorna el resultat | API per crear sala, unir-s'hi, enviar accions, llegir l'estat i consultar el guanyador. | `GET /api/rooms/CODIGO/result?token=TOKEN`. [Contracte de l'API](07_Arquitectura_i_multijugador.md). |
| Estètica, usabilitat i accessibilitat | Ambientació coherent, producció/nivell/tropes separats i banderí per a N3. | [Avaluació visual i millores](08_Usabilitat_accessibilitat_i_millores.md). No hi ha una validació completa amb usuaris ni d'accessibilitat. |
| Desenvolupament amb agents d'IA | ChatGPT, Codex, Antigravity amb Claude i GPT-OSS, i generació d'imatges. | [Memòria, apartat 2](01_Memoria.md), amb procedència diferenciada de les evidències. OpenCode és un exemple de l'enunciat, no una eina atribuïda al projecte. |
| Idea, peticions i respostes | Taula d'iteracions i fragments originals seleccionats. | [Prompts i iteracions](02_Prompts_i_iteracions.md) i [extractes](03_Extractes_converses.md). La selecció no és una exportació completa. |
| Investigació i ajuda rebuda | Es descriu el treball tècnic guiat per IA i l'aportació humana. | [Memòria, apartat 4](01_Memoria.md). Es distingeix aquest treball de la recerca externa personal que no està registrada. |
| Errors i reformulacions | URL retallada, bloqueig HTTP, producció incorrecta i avantatge d'obertura. | [Iteracions](02_Prompts_i_iteracions.md) i [verificació](05_Verificacio.md). |
| Explicar el camí seguit de manera esquemàtica | Decisions, exemples de petició/canvi i demostració breu. | [Guió](04_Guio_exposicio.md) i [preguntes per a la defensa](09_Preguntes_per_a_la_defensa.md). |

## Distinció entre implementació i verificació

El codi pot implementar una funcionalitat sense que s'hagi provat en totes les situacions. La [verificació](05_Verificacio.md) separa les proves disponibles de les pendents. Aquesta correspondència documenta l'abast de l'entrega; no substitueix una prova de joc amb dos participants en equips diferents.

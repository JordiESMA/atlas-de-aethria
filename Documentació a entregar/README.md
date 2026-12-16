# Documentació a entregar · Atlas de Aethria

**Autor:** Jordi Estirado Martínez · **Actualització:** 16 de desembre de 2026  
**Projecte:** joc d'estratègia per torns per a dues persones, desenvolupat amb agents d'IA.

Aquesta carpeta reuneix l'enunciat, la correspondència amb els requisits, el procés de treball amb IA, les decisions personals, els problemes trobats i les evidències. El projecte Unity i el servidor es mantenen a l'arrel del repositori.

## Per on començar

| Document | Què hi trobarà el professorat |
|---|---|
| [00 · Enunciat i correspondència](00_Enunciat_i_correspondencia.md) | Enunciat complet i taula de requisits amb implementació, evidències i límits. |
| [01 · Memòria](01_Memoria.md) | Idea, eines d'IA utilitzades, aportació personal, tecnologies i evolució del joc. |
| [02 · Prompts i iteracions](02_Prompts_i_iteracions.md) | Petició, resposta de l'agent, decisió i canvi que va provocar. |
| [03 · Extractes de converses](03_Extractes_converses.md) | Missatges reals seleccionats de Codex, conservats en l'idioma original. |
| [04 · Guió de l'exposició](04_Guio_exposicio.md) | Recorregut breu amb exemples de decisions, captures i demostració. |
| [05 · Verificació](05_Verificacio.md) | Proves executades, resultats registrats i comprovacions pendents. |
| [06 · Regles vigents](06_Regles_1.2.md) | Regles de la versió 1.2, conservades a l'entrega 1.2.1. |
| [07 · Arquitectura i multijugador](07_Arquitectura_i_multijugador.md) | Sala d'espera, tauler aleatori, comunicació asíncrona i endpoint de resultat. |
| [08 · Usabilitat, accessibilitat i millores](08_Usabilitat_accessibilitat_i_millores.md) | Decisions visuals, límits d'accessibilitat i millores futures concretes. |
| [09 · Preguntes per a la defensa](09_Preguntes_per_a_la_defensa.md) | Explicacions curtes per preparar les preguntes del professorat. |

## Què s'ha utilitzat i com es documenta

El treball inclou ChatGPT, Codex amb els noms de treball Sol/Luna/Astra, Antigravity amb Claude i GPT-OSS, i generació d'imatges amb IA. La [memòria](01_Memoria.md) relaciona cada eina amb l'ús que Jordi ha explicat.

Els extractes originals disponibles són de Codex. L'ús de ChatGPT i Antigravity s'incorpora a partir de l'explicació de Jordi del 16/12/2026; aquesta carpeta no conté una exportació original d'aquelles sessions. A [prompts i iteracions](02_Prompts_i_iteracions.md) es diferencia entre cites literals, resums i informació aportada posteriorment.

## Material de suport

- [Captures del desenvolupament](Capturas/): portada, regnes, sales, tauler, nivells i resultat.
- [Bitàcola històrica](Bitacora-IA.md): evolució tècnica i decisions del desenvolupament.
- [Evidències de l'entrega del 30/11/2026](EVIDENCIES.txt) i [comprovacions de la reorganització del 16/12/2026](EVIDENCIES_REORGANITZACIO_2026-12-16.txt).
- [Notes de l'entrega i reorganització](NOTES_RELEASE.md).
- [Guia del joc en PDF](Guia_de_juego_Atlas_de_Aethria.pdf) i [Word](Guia_de_juego_Atlas_de_Aethria.docx): documenten la base 1.1. Cal llegir-les amb les [regles vigents](06_Regles_1.2.md).
- [Proposta visual de caselles i nivells](Propuesta_visual_casillas_y_niveles.png).

## Accés al joc

Descarrega la [release per a Windows](https://github.com/JordiESMA/atlas-de-aethria/releases/latest), extreu tot el ZIP i obre `AtlasDeAethria/Atlas de Aethria.exe`. No cal instal·lar Unity ni Node.js per jugar amb el paquet.

El repositori conté aquesta documentació actualitzada. Els ZIP publicats anteriorment poden conservar la carpeta històrica `documentacion/`. La reorganització no substitueix automàticament aquells arxius de la release. L'[eina de preparació](herramientas/Preparar-Entrega.ps1) genera els futurs paquets amb el nom **Documentació a entregar**.

La comunicació entre dos jugadors està implementada. Les evidències disponibles acrediten proves al mateix ordinador; la connexió entre dos ordinadors físics i entre xarxes diferents continua pendent d'una verificació documentada.

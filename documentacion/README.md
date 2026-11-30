# Documentació i entrega d’Atlas de Aethria

**Autor:** Jordi (JordiESMA) · **Data:** 30 de novembre de 2026

Joc d’estratègia per torns per a dues persones, desenvolupat amb l’ajuda d’agents d’IA. Aquesta carpeta recull el procés, les decisions, els errors i les evidències que demana l’activitat. El codi del joc es manté fora d’aquesta carpeta, a l’arrel del repositori.

## Ordre de lectura

| Material | Contingut |
| --- | --- |
| [Memòria de l’activitat](01_Memoria.md) | Idea, eines d’IA, tecnologies, intervenció humana i conclusions. |
| [Prompts i iteracions](02_Prompts_i_iteracions.md) | Petició → resposta o proposta → problema → decisió. |
| [Extractes de conversa](03_Extractes_converses.md) | Selecció de missatges reals; no és una transcripció completa. |
| [Guió de l’exposició](04_Guio_exposicio.md) | Vuit blocs amb idees breus, imatges i demostració. |
| [Verificació de l’entrega](05_Verificacio.md) | Proves repetides, resultats i límits. |
| [Regles vigents](06_Regles_1.2.md) | Resum actualitzat, inclosa la restricció d’atac de la versió 1.2. |
| [Bitàcola històrica](Bitacora-IA.md) | Evolució detallada del desenvolupament. |
| [Guia PDF](Guia_de_juego_Atlas_de_Aethria.pdf) i [Word](Guia_de_juego_Atlas_de_Aethria.docx) | Instal·lació i mecàniques de la base 1.1; llegir amb les regles vigents. |
| [Captures](Capturas/) | Pantalles del joc. |

## Correspondència amb l’enunciat

- **Quines eines d’IA?** Memòria, apartat 2.
- **Quina idea i com es va demanar?** Memòria, apartat 1; extractes inicials.
- **Quins prompts i què va respondre l’agent?** Registre d’iteracions i extractes reals.
- **Quines tecnologies s’han investigat?** Memòria, apartat 3: comprovació tècnica amb IA i límit de la recerca personal acreditada.
- **Van funcionar els primers resultats?** Registre d’iteracions i verificació.
- **Exposició esquemàtica?** Guió de vuit blocs amb captures i demostració.

## Què s’entrega

1. [Repositori amb el projecte Unity](https://github.com/JordiESMA/atlas-de-aethria): `Assets/`, `Packages/`, `ProjectSettings/` i `server/`, fora de `documentacion/`.
2. Aquesta carpeta amb la documentació acadèmica.
3. [Última release](https://github.com/JordiESMA/atlas-de-aethria/releases/latest): ZIP jugable amb `AtlasDeAethria/` i `documentacion/` com a carpetes germanes, i ZIP independent de documentació.

Per jugar: extreure tot el ZIP i obrir `AtlasDeAethria/Atlas de Aethria.exe`. No cal instal·lar Unity ni Node.js. Per a l’exposició és suficient el mode local; la connexió entre dos equips físics encara està pendent de verificació.

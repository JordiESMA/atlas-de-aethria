# Atlas de Aethria 1.2.1 — Documentació i entrega

Entrega de l’activitat amb el joc Windows i la documentació del procés amb IA. Manté les regles de la versió 1.2.

## Descàrregues

- **Atlas-de-Aethria-P2P-Entrega.zip:** joc complet. Extreu-lo i obre `AtlasDeAethria/Atlas de Aethria.exe`. La documentació és a `documentacion/`, fora de la carpeta del joc.
- **Atlas-de-Aethria-Documentacion.zip:** només el material acadèmic, en català, amb guies i captures.
- **Guia_de_juego_Atlas_de_Aethria.pdf:** guia d’instal·lació i joc de la base 1.1. Llegir-la amb `documentacion/06_Regles_1.2.md` per a les regles vigents.
- **SHA256SUMS.txt:** sumes de comprovació dels dos ZIP.

## Canvis

- Carpeta `documentacion/` amb memòria, prompts i iteracions, extractes reals de converses, guió de vuit blocs, verificació, bitàcola, guies i captures.
- Projecte Unity i servei a l’arrel del repositori, fora de la documentació.
- README actualitzat amb l’accés a l’entrega i la regla que impedeix encadenar atacs des de territoris nous.
- Joc recompilat i servei de StreamingAssets sincronitzat amb `server/index.js`.

## Verificació

Tres proves del servidor correctes; 100 mapes i 6.000 tirades, accions i una partida de 60 torns amb dos clients HTTP. Unity valida 100 mapes i 6.000 torns, i la build Windows acaba correctament. La simulació de l’obertura corregida dona 0/5.000 victòries abans del torn rival; aquesta dada es limita a l’estratègia simulada.

La connexió entre dos ordinadors físics continua pendent. Per a P2P entre xarxes, la xarxa de l’amfitrió ha d’acceptar connexions entrants; una invitació no evita NAT o CGNAT.

[Documentació de l’activitat](https://github.com/JordiESMA/atlas-de-aethria/tree/main/documentacion) · [Instruccions del joc](https://github.com/JordiESMA/atlas-de-aethria#readme)

# Verificació de l’entrega

Comprovacions del 30/11/2026. La release 1.2.1 conserva les regles 1.2 i actualitza l’organització de la documentació, la versió del paquet i la sincronització del servei inclòs.

## Proves repetides en aquesta entrega

| Comprovació | Resultat | Abast |
| --- | --- | --- |
| `node --check server/index.js` | Correcte. | Sintaxi del servei. |
| `node --test server/tests/production.test.js` | 3 proves correctes, 0 errors. | 100 mapes, 6.000 tirades, nivells, recursos, compres, millores, reclutament, moviment i conquesta; dos clients HTTP completen 60 torns i consulten el resultat. |
| `node server/tests/opening-balance.js` | 0 victòries d’obertura de J1 en 5.000 intents. | Estratègia concreta de reclutament i atac per la ruta directa amb `AttackReadyTurn`. |
| Unity `AtlasProductionReview.Run` | `ATLAS_PRODUCTION_OK` | 100 mapes, 6.000 torns, les dotze combinacions terreny/nivell i les dues condicions de victòria. |
| Unity `AtlasBuild.BuildWindowsPlayer` | `ATLAS_BUILD_RESULT=Succeeded` | Recompilació del paquet Windows amb el projecte actual. |

El 84,7 % anterior prové de la conversa i de la bitàcola del desenvolupament. En aquesta entrega es repeteix el cas corregit, no es torna a executar el codi anterior.

La revisió del paquet va detectar que el `index.js` inclòs al joc no coincidia amb el servei actual del repositori. La recompilació copia el servei actual a StreamingAssets. Es comprova la igualtat SHA-256 entre `server/index.js`, `Assets/StreamingAssets/P2PHost/index.js` i la còpia de la build abans d’empaquetar.

Les sortides breus es guarden a [Evidències](EVIDENCIES.txt). Els logs complets de Unity són locals a `Logs/EntregaRules.log` i `Logs/Entrega121Build.log`; se n’inclouen els marcadors de resultat, evitant publicar dades locals de llicència.

## Verificacions anteriors

La [bitàcola](Bitacora-IA.md) i els [extractes reals](03_Extractes_converses.md) registren proves visuals a 1280 × 720 i 1024 × 768, compra i millora, i dues instàncies de Unity que completen 60 torns en un sol ordinador. Les captures d’aquesta carpeta són evidències del desenvolupament; no s’han regenerat totes per a la release 1.2.1.

La guia PDF va ser renderitzada i inspeccionada durant el desenvolupament. La maquetació del Word no es va poder validar amb LibreOffice. En aquesta entrega es conserven aquests documents i s’afegeix el [resum de regles actualitzat](06_Regles_1.2.md).

## Què queda pendent

- Connexió entre dos ordinadors físics en una LAN i des de xarxes diferents.
- Durada real, usabilitat i equilibri global amb diversos jugadors.
- Validar tots els camins de joc i tots els formats de pantalla.

La simulació d’obertures no substitueix una avaluació completa del balanç. Els clients HTTP a localhost no certifiquen la connexió externa.

## Com repetir la verificació

1. Amb Node.js 18 o superior, executar les tres ordres de la taula des de l’arrel.
2. Obrir el projecte amb Unity 6000.6.10f1 i executar **Atlas → Verify production rules**.
3. Executar **Atlas → Build Windows Player**, que també sincronitza el servei inclòs.
4. Executar `powershell -ExecutionPolicy Bypass -File documentacion/herramientas/Preparar-Entrega.ps1` des de l’arrel. Genera els dos ZIP i `SHA256SUMS.txt` a `Build/Entrega-1.2.1/` i comprova els fitxers essencials.

El paquet jugable manté `AtlasDeAethria/` i `documentacion/` com a carpetes germanes. Els binaris es publiquen a Releases; el projecte editable continua a l’arrel de Git.

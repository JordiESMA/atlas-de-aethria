# Preguntes per preparar la defensa

Aquest document serveix per estudiar el procés. Les respostes s'han d'explicar amb paraules pròpies i amb exemples del projecte.

## Quina part he fet jo i quina ha fet la IA?

Jo vaig definir la idea, concretar regles i dissenys, provar el resultat i prioritzar les correccions. La IA va proposar i implementar gran part del codi i va executar les comprovacions tècniques registrades. Un exemple personal és demanar que els nivells fossin més fàcils de reconèixer.

## Per què vaig combinar eines i models?

Perquè necessitava ajudes diferents segons la fase. ChatGPT per a conversa; Codex per treballar sobre el projecte; Sol per interactuar, Luna per explorar dissenys i Astra per a tasques més complexes. A Antigravity vaig utilitzar Claude per començar la base del codi i GPT-OSS per definir el disseny. El criteri era el resultat en aquella tasca.

Els extractes originals disponibles són de Codex. Les altres fases es documenten segons l'explicació posterior de Jordi.

## Com passava d'una idea general a una instrucció útil?

Concretant el comportament que volia: comprar territoris, diferenciar funcions, fer una sola tirada o acabar el torn manualment. Quan una proposta no encaixava, indicava què havia de canviar. El redisseny del tauler n'és un exemple.

## La IA ho va resoldre tot a la primera?

No. El projecte va requerir revisar el camp d'adreça, la connexió HTTP, la producció dels nivells i l'atac inicial. Descriure un error observable, com quedar-se connectant a una sala, va orientar la revisió amb l'agent.

## Vaig investigar tecnologies o vaig seguir les propostes de la IA?

Les evidències mostren un procés tècnic guiat per IA. L'agent va proposar tecnologies, explicar-les, revisar codi i executar proves. Jo vaig dirigir què havia de fer el joc i vaig contrastar el resultat observable. No hi ha un registre de recerca externa independent personal que permeti atribuir-me totes les comprovacions de l'agent.

Puc explicar el paper de les tecnologies utilitzades: Unity per al joc, Node.js per al servei de partides i HTTP asíncron per comunicar els clients amb l'amfitrió.

## Per què hi ha un servei Node.js si en diem P2P?

Perquè un dels jugadors allotja la partida al seu ordinador. En aquest PC s'executen el client Unity i el servei que valida les regles. El convidat es connecta a aquest servei. No hi ha un servidor central dedicat al núvol.

## Quin endpoint informa de qui ha guanyat?

`GET /api/rooms/CODIGO/result?token=TOKEN`. Retorna si la partida ha acabat, el guanyador, els noms, les puntuacions i un missatge. El valor del guanyador s'ha d'interpretar juntament amb l'estat final de la partida.

## Quina part del mapa és aleatòria?

La distribució de terrenys i números de producció. La graella és 5 × 4 i les dues capitals conserven posicions fixes oposades. Les casernes inicials reben números 5 i 9.

## Què vol dir equilibrar les casernes inicials?

Les casernes produeixen tropes quan surt el seu número als daus. Els números 5 i 9 tenen la mateixa probabilitat amb dos daus. Això iguala la freqüència d'activació prevista dels dos inicis, tot i que les tirades concretes continuen sent aleatòries.

## Què es va corregir de l'atac inicial?

Un territori comprat o conquerit ha d'esperar fins al següent torn propi normal abans d'atacar. Això talla la cadena immediata de conquestes. La prova específica corregida dona 0/5.000 victòries d'obertura amb l'estratègia registrada; no demostra tot el balanç del joc.

## Una invitació garanteix poder jugar des de qualsevol xarxa?

No. La invitació facilita l'adreça i el codi de sala. L'amfitrió ha de ser accessible i poden intervenir el router, el tallafoc o CGNAT. La prova entre equips i entre xarxes s'ha de documentar a part.

## Què milloraria després?

El menú d'abandonament, el resultat online quan el rival abandona i la recuperació després d'una desconnexió. També estudiaria guardar partides, facilitar la gestió de tropes i revisar la usabilitat amb jugadors reals.

**Suport:** [memòria](01_Memoria.md), [iteracions](02_Prompts_i_iteracions.md), [arquitectura](07_Arquitectura_i_multijugador.md), [regles](06_Regles_1.2.md), [millores](08_Usabilitat_accessibilitat_i_millores.md) i [verificació](05_Verificacio.md).

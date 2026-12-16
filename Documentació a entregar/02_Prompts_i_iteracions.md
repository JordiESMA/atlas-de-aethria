# Prompts, decisions i iteracions

Aquest document mostra com les peticions van canviar el projecte. Els registres originals disponibles corresponen a Codex. L'ús de ChatGPT per a conversa i d'Antigravity amb Claude per a la base del codi i GPT-OSS per al disseny consta per l'explicació posterior de Jordi del 16/12/2026. No hi ha una transcripció original d'aquestes fases en aquesta entrega i no se n'han reconstruït cites literals. La [memòria](01_Memoria.md) recull els usos de Sol, Luna i Astra explicats per Jordi.

Les cites identificades com a literals provenen dels [extractes de conversa](03_Extractes_converses.md). La resta de directrius són resums de la [bitàcola](Bitacora-IA.md), no transcripcions inventades. Les respostes s’expliquen amb paraules pròpies per destacar els camins que va obrir l’agent.

| Etapa | Prompt o directriu | Què va proposar o detectar l’agent | Resultat i aprenentatge |
| --- | --- | --- | --- |
| Idea | Literal: «quiero un juego que sea uno contra otro asi de conquistar rollo monoopoly pero si» | Joc de conquesta per torns i daus. | Es va escollir un joc únic en lloc de continuar amb el recull de minijocs. |
| Economia | Literal: «depene que zona sea yo haria asi rollo catan que compras fabricas algunas haces huerto en otra entrenas tropas sabes» | Terrenys especialitzats i recursos per al propietari. | Huorts, fàbriques, mines i casernes amb funcions diferents. |
| Durada | Resum: partides de 30–60 minuts. | Límit de rondes i temporitzador inicial. | Després es va eliminar el temps límit a petició de l’usuari; la durada prevista no queda garantida. |
| Torn | Resum: una tirada, ressaltat persistent i accions fins a acabar manualment. | Revisió de les restriccions que el prototip havia introduït. | Eliminació de dues accions màximes i del temporitzador; cal descriure les regles amb precisió. |
| Connexió inicial | Resum: provar el mode remot. | El camp d’adreça retallava la URL a 18 caràcters. | Una interfície pot impedir una connexió encara que el servidor funcioni. |
| Presentació | Literal: «ahora revisa todo lo visual y mejoralo todo pero todo, la pantalla de inicio, cuando eliges nombres todo pero todo hazlo, el mapa mejoralo como se ven niveles y tdoo todo todo emjoralo» | Separar número de producció, nivell i tropes; il·lustracions per estats. | Redisseny de portada, noms, sala, tauler i resultat. |
| P2P | Resum: connexió directa amb amfitrió. | Servei local autoritatiu, inici automàtic i invitacions. | El codi de sala facilita entrar, però no obre ports ni evita CGNAT. |
| Error real de sala | Literal: «el servidor p2p no funciona no enteind oque pasa pero me sale conectando sala» | El registre mostrava que Unity bloquejava HTTP abans d’enviar la petició. | Es va revisar la configuració HTTP; les proves posteriors al mateix PC no certifiquen una LAN física. |
| Producció | Resum: més casernes, reforç de capital i producció segons nivell. | Terrenys N1 no produïen i conquestes remotes podien quedar a N0. | Producció des de N1, tres nivells i sis casernes per mapa. |
| Equilibri i N3 | Literal: «mejora el punto 1 y intenta equilibrar el punto 2 en el 3 pon como algo visual sencillo» | Corregir l’obertura, igualar probabilitats inicials i marcar N3. | Espera abans d’atacar des d’un territori nou, casernes inicials 5/9 i banderí daurat. |

## Exemple per explicar a classe

1. **Observació:** el joc podia completar una partida, però una estratègia guanyava abans que J2 jugués.
2. **Evidència inicial:** la conversa i la bitàcola registren 4.234 victòries de J1 en 5.000 obertures, un 84,7 %.
3. **Reformulació:** l’usuari va prioritzar corregir aquest punt.
4. **Canvi:** `AttackReadyTurn` impedeix atacar des d’un territori recentment adquirit fins al següent torn propi normal.
5. **Comprovació actual:** la mateixa ruta d’atac amb la restricció dona 0/5.000 victòries d’obertura.
6. **Conclusió limitada:** s’ha bloquejat aquesta cadena immediata; encara cal avaluar l’equilibri global amb jugadors.

Aquest cas mostra una decisió i una comprovació, i és més útil per a l’exposició que copiar una resposta llarga de l’agent.

# Arquitectura i multijugador

## 1. Un ordinador per jugador

Cada participant obre el client Unity al seu ordinador. L'amfitrió també executa el servei Node.js inclòs al paquet. El joc inicia aquest servei automàticament.

El client amfitrió i el client convidat es comuniquen amb el mateix servei. Aquest servei conserva l'estat i valida les accions. En aquesta implementació, el nom P2P descriu l'allotjament directe al PC d'un jugador; les regles de la partida les centralitza el servei d'aquell ordinador.

**Fonts:** [llançador de l'amfitrió](../Assets/Scripts/Conquest/ConquestHostLauncher.cs), [client de xarxa](../Assets/Scripts/Conquest/ConquestNetworkClient.cs) i [servei](../server/index.js).

## 2. Identificació i sala d'espera

No hi ha un sistema de comptes ni un login permanent. Per jugar es fa servir:

- Un nom visible.
- Un codi de sala de sis caràcters.
- Un token individual que identifica cada jugador davant del servei.

L'amfitrió crea una sala en estat d'espera i comparteix una invitació. En entrar el segon jugador, el servei inicia la partida i escull qui comença. Actualment no hi ha un pas addicional en què tots dos hagin de prémer «Preparat».

![Sala d'espera](Capturas/Sala.jpg)

## 3. Generació del tauler i objectiu

El tauler és una graella de 5 × 4 amb dues capitals en posicions fixes oposades. La distribució dels altres terrenys i els números de producció varia entre partides.

Hi ha sis casernes, quatre mines, quatre horts, quatre fàbriques i dues capitals. Es reserva una caserna prop de cada capital amb números de producció 5 i 9, que tenen la mateixa probabilitat amb dos daus.

Els dos jugadors actuen sobre el mateix estat del mapa. Guanya qui conquereix la capital rival o qui obté més punts al final de 30 rondes.

**Fonts:** [generació local i regles](../Assets/Scripts/Conquest/ConquestGame.cs) i [generació al servidor](../server/index.js).

## 4. Comunicació asíncrona

El client utilitza `UnityWebRequest` dins de corrutines: envia una petició i espera la resposta sense haver d'aturar la interfície.

Per rebre canvis utilitza long polling:

1. El client demana l'estat indicant la versió que coneix.
2. Si no hi ha novetats, el servidor manté la petició pendent fins a un canvi o un màxim de 20 segons.
3. El servidor retorna l'estat i el client torna a esperar actualitzacions.
4. En enviar una acció, el client inclou la versió esperada. El servidor pot rebutjar una acció feta sobre un estat antic.

El joc és per torns i la comunicació és asíncrona. No s'ha implementat amb WebSockets.

## 5. Endpoints de la partida

| Mètode i ruta | Funció |
|---|---|
| `GET /api/health` | Comprovar que el procés del servidor respon. |
| `POST /api/rooms` | Crear la sala i obtenir l'accés de l'amfitrió. |
| `POST /api/rooms/CODIGO/join` | Incorporar el segon jugador. |
| `GET /api/rooms/CODIGO?token=TOKEN&after=VERSION&wait=1` | Llegir l'estat i esperar canvis. |
| `POST /api/rooms/CODIGO/actions` | Enviar una acció perquè el servidor la validi. |
| `GET /api/rooms/CODIGO/result?token=TOKEN` | Consultar si la partida ha acabat, el guanyador i les puntuacions. |

L'endpoint de resultat retorna:

| Camp | Significat |
|---|---|
| `finished` | Indica si la partida ha acabat. |
| `winner` | 0 per a J1, 1 per a J2; -1 per a empat o partida encara en curs. Cal llegir-lo amb `finished`. |
| `players` | Noms dels dos jugadors. |
| `scores` | Puntuacions calculades a partir del mapa. |
| `message` | Explicació del resultat o indicació que la partida continua. |

**Implementació:** [server/index.js](../server/index.js). La prova de [clients HTTP](../server/tests/production.test.js) cobreix una partida de 60 torns i la consulta final.

## 6. Connexió i límits

A la mateixa xarxa es pot utilitzar l'adreça local de l'amfitrió. Des de xarxes diferents, l'adreça ha de ser accessible i pot caldre reenviar TCP 3080. NAT, CGNAT o el tallafoc poden impedir la connexió; el codi de sala no resol aquests punts.

El protocol actual és HTTP sense TLS. Les sales i els tokens es conserven en memòria i desapareixen en tancar el servei. Això limita la recuperació de partides i la continuïtat si es tanca l'amfitrió.

Les proves registrades amb dos clients al mateix ordinador no acrediten encara una partida entre dos equips físics. Els passos d'ús es troben al [README del servidor](../server/README.md) i els resultats a [verificació](05_Verificacio.md).

# Regles vigents de la versió 1.2

Aquest resum completa la guia PDF i Word de la base 1.1, especialment en la correcció de l’atac d’obertura. La versió d’entrega 1.2.1 conserva les regles 1.2 i actualitza la documentació i el paquet.

- **Jugadors i mapa:** dues persones, 20 caselles en 5 × 4, veïnes si comparteixen un costat. Dues capitals, sis casernes, quatre horts, quatre fàbriques i quatre mines.
- **Torn:** una tirada, producció i accions fins a prémer Terminar turno. En local es tira amb el botó; el servei remot resol la tirada a l’inici del torn. No hi ha temporitzador ni límit fix de dues accions.
- **Producció:** els territoris dels dos jugadors produeixen quan surt el seu número. Els neutrals no produeixen. La capital de qui tira rep una tropa, fins i tot amb un 7.
- **Compra:** 5 d’or per una casella neutral veïna, que comença a N1.
- **Millores:** N2 costa 5 d’or i 2 materials; N3 costa 7 d’or i 3 materials.
- **Reclutament:** 2 de menjar i 2 d’or per una tropa, a la capital o una caserna N2/N3.
- **Moviment i atac:** origen amb almenys dues tropes i destí veí per costat. Un territori comprat o conquerit rep `AttackReadyTurn = CompletedTurns + 2`; no pot iniciar atacs fins al següent torn propi normal. Aquesta restricció evita encadenar conquestes immediates.
- **Equilibri inicial:** les casernes veïnes de les capitals tenen números 5 i 9, amb la mateixa probabilitat amb dos daus.
- **Lectura visual:** cartela de producció, escut de nivell i fitxa T de tropes. N3 incorpora un banderí daurat.
- **Final:** conquesta de la capital rival, rendició en mode remot o puntuació després de 30 rondes. Cada territori i tropa suma un punt; cada edifici, dos; cada capital afegeix cinc. Pot haver-hi empat.

| Terreny | N1 | N2 | N3 |
| --- | --- | --- | --- |
| Hort | 2 menjar | 3 menjar | 4 menjar |
| Fàbrica | 2 materials | 3 materials | 4 materials |
| Mina | 3 or | 4 or | 5 or |
| Caserna | 2 tropes | 3 tropes | 4 tropes |

Per a P2P, els dos clients han de tenir la mateixa versió. L’amfitrió manté obert el joc i l’altre jugador utilitza l’adreça i el codi o la invitació. Entre xarxes diferents pot caldre reenviar TCP 3080; el codi no travessa NAT/CGNAT. Vegeu [les instruccions del servei](../server/README.md).

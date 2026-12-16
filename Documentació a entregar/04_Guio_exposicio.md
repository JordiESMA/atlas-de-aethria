# Guió de l'exposició d'Atlas de Aethria

Guió només de la part d'Atlas. Durada orientativa: 7–9 minuts amb una demostració breu. Si es projecten vídeos complets, cal sumar-ne el temps real. Les preguntes del professorat s'han de comptar a part.

Explicar les decisions amb paraules pròpies i utilitzar un o dos prompts com a exemple del canvi que van provocar.

## 1. Què és el joc · 40 segons

- Estratègia per torns per a dues persones sobre un mapa compartit.
- Compra de territoris, recursos, millores i tropes.
- Objectiu: conquerir la capital rival o guanyar per punts després de 30 rondes.
- La distribució de terrenys i números varia; les capitals mantenen posicions fixes.

**Mostrar:** [tauler](Capturas/Tablero.jpg).

## 2. Quines eines d'IA vaig utilitzar i per què · 60 segons

| Eina | Explicació breu |
|---|---|
| ChatGPT | Conversa sobre la idea i resolució de dubtes. |
| Codex | Desenvolupament, correccions i comprovacions del projecte. |
| Sol, Luna i Astra | Sol per parlar i interactuar, Luna per explorar i aprofundir en dissenys, Astra per a tasques més complexes. |
| Antigravity | Claude per començar la base del codi i GPT-OSS per definir el disseny. |
| Generació d'imatges | Explorar l'estètica del mapa, els terrenys i els castells. |

**Criteri de tria:** què necessitava en aquella fase i quin resultat obtenia. Els usos addicionals consten per l'explicació de Jordi; els extractes originals seleccionats són de Codex.

## 3. De la idea a les peticions concretes · 50 segons

- La compra i la conquesta parteixen de referències a Monopoly.
- La producció i els territoris especialitzats es van explicar amb la referència de Catan.
- Vaig anar concretant una sola tirada i un final de torn manual.
- La IA va transformar aquestes peticions en regles i codi.

**Mostrar:** un prompt breu dels [extractes](03_Extractes_converses.md). Explicar què va canviar, en lloc de llegir tota la resposta.

## 4. Decisions de disseny i revisió visual · 60 segons

- Territoris amb funcions diferents.
- Torn acabat manualment.
- Producció, nivell i tropes representats per separat.
- Banderí daurat per distingir N3.
- Casernes inicials amb números 5 i 9, igualment probables amb dos daus.
- Espera per atacar des d'un territori nou.

**Mostrar:** [N1](Capturas/Nivel-1.jpg), [N2](Capturas/Nivel-2.jpg) i [N3](Capturas/Nivel-3.jpg), escollint només els detalls necessaris.

## 5. Multijugador i tecnologies · 50 segons

- Cada jugador pot obrir el seu client Unity.
- Un dels ordinadors executa el servei Node.js i crea la sala.
- La comunicació és HTTP asíncrona amb long polling.
- L'endpoint de resultat retorna si s'ha acabat, qui ha guanyat i les puntuacions.
- Una invitació conté una adreça i un codi; la connectivitat entre xarxes també depèn del router i del proveïdor.

**Suport:** [arquitectura i API](07_Arquitectura_i_multijugador.md). Distingir la funcionalitat implementada de les proves pendents entre dos equips.

## 6. Què no va funcionar a la primera · 60 segons

Triar dos casos:

| Cas | Què vaig comunicar o prioritzar | Cap a on va portar |
|---|---|---|
| «Conectando a la sala» | Descriure el bloqueig observable. | Revisar HTTP a Unity i el tractament dels errors. |
| Avantatge del primer jugador | Demanar revisar l'atac inicial i equilibrar els dos inicis. | Espera per atacar i ajust dels números de les casernes. |

La prova específica d'obertura corregida dona 0/5.000 victòries abans del torn rival. La dada anterior registrada era del 84,7 %. Aquesta prova no certifica el balanç global del joc.

## 7. Demostració · 60–90 segons

1. Obrir una partida i identificar capitals i números de producció.
2. Fer una tirada i mostrar els recursos que produeix.
3. Comprar o millorar un territori i explicar-ne el cost.
4. Acabar el torn.
5. Mostrar el resultat o un fragment curt del funcionament online, segons el temps disponible.

**Suport:** [captura del resultat](Capturas/Resultado.jpg) i [sala](Capturas/Sala.jpg). Les captures són del desenvolupament i no acrediten per si soles una prova entre dos equips físics.

## 8. Aportació personal, aprenentatge i futur · 40 segons

- Jo definia què volia aconseguir, provava el resultat i prioritzava les revisions.
- La IA proposava i implementava gran part de la solució tècnica.
- Vaig aprendre a concretar peticions i contrastar el comportament obtingut.
- Millores detectades: menú d'abandonament i resultat online quan el rival abandona.
- Comprovacions pendents: partida entre dos equips, connexió externa, durada i equilibri amb jugadors.

**Tancar mostrant:** aquesta carpeta, el repositori i l'accés a la release.

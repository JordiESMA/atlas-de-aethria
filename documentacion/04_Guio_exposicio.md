# Guió de l’exposició

Durada orientativa: 7–9 minuts. Cada bloc pot convertir-se en una diapositiva. Presentar decisions i resultats amb paraules pròpies; reservar els prompts literals per a un o dos exemples breus.

## 1. Què hem construït · 40 segons

- Atlas de Aethria: estratègia per torns per a dues persones.
- 20 territoris, recursos, edificis i conquesta.
- Objectiu: capital rival o puntuació al final de 30 rondes.

**Mostrar:** [portada](Capturas/Portada.jpg).

## 2. D’on surt la idea · 50 segons

- Es van explorar minijocs i es va triar la conquesta.
- Referències: compra de zones de Monopoly i producció de Catan.
- La petició de terrenys diferents va definir l’economia.

**Explicar:** «La IA va proposar alternatives; la direcció la van fixar les meves peticions.»

## 3. Com s’ha utilitzat la IA · 50 segons

- Codex: ideació, codi, correccions, proves i documentació.
- Imatges generades amb IA per orientar i vestir el tauler.
- Decisions humanes: regles, estètica, errors detectats i prioritats.

**Mostrar:** un prompt sobre terrenys dels [extractes](03_Extractes_converses.md), i resumir què va canviar.

## 4. Tecnologies i aprenentatge · 60 segons

- Unity i C#: joc i interfície.
- Node.js i HTTP: el jugador amfitrió gestiona la sala.
- GitHub: projecte i paquet jugable separats.
- Una invitació no resol la connectivitat entre xarxes.

**Explicar amb precisió:** les evidències són de comprovació tècnica guiada per IA; no atribuir-se una recerca externa independent que no consta.

## 5. Què no va funcionar a la primera · 70 segons

- Camp d’adreça massa curt: URL incompleta.
- Bloqueig d’HTTP a Unity: pantalla «Conectando a la sala».
- Regles inicials diferents de les desitjades: temps límit i dues accions.
- Solució de treball: descriure el problema observable, revisar i tornar a provar.

**Mostrar:** [sala](Capturas/Sala.jpg) i un fragment breu de la petició sobre la connexió.

## 6. La correcció més significativa · 60 segons

- Abans: 84,7 % de victòries de J1 abans del torn rival en la simulació documentada.
- Canvi: territori nou espera abans de llançar atacs.
- Després: 0/5.000 en repetir aquella estratègia.
- Això corregeix el cas provat; no certifica tot el balanç.

**Mostrar:** resultat de la prova a [Verificació](05_Verificacio.md).

## 7. Demostració del joc · 90 segons

1. Obrir el mode local i introduir els noms.
2. Tirar els daus i identificar recursos, nivell i tropes.
3. Comprar un territori neutral veí i mostrar el cost.
4. Si hi ha recursos, millorar-lo i comparar la producció.
5. Acabar el torn i mostrar el canvi de jugador.

**Suport si la demo falla:** [tauler](Capturas/Tablero.jpg), [N1](Capturas/Nivel-1.jpg), [N2](Capturas/Nivel-2.jpg) i [resultat](Capturas/Resultado.jpg). Les captures són del desenvolupament i no substitueixen una demostració de connexió entre dos equips.

## 8. Què demostren les proves i què queda · 50 segons

- Proves actuals: producció, costos, accions, 60 torns HTTP i obertures.
- Falta: dos equips físics, xarxa externa, durada i balanç amb jugadors.
- Aprenentatge: donar instruccions concretes, contrastar i reformular.

**Tancar mostrant:** repositori, carpeta `documentacion/` i última release.

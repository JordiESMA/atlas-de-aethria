# Notes de l'entrega i reorganització documental

## Actualització del 16/12/2026

- La documentació del repositori es reuneix a **Documentació a entregar**.
- S'hi incorpora l'enunciat complet i la correspondència amb cada requisit.
- La memòria i el guió recullen l'ús de ChatGPT, Sol/Luna/Astra i Antigravity amb Claude i GPT-OSS explicat per Jordi.
- Els extractes originals de Codex, la bitàcola, les captures i les guies es conserven.
- S'afegeixen l'arquitectura del multijugador, l'endpoint de resultat, l'avaluació d'usabilitat i accessibilitat i les preguntes de defensa.
- Es revisen els enllaços i l'eina que genera els futurs paquets.
- El codi i les regles del joc no es modifiquen en aquesta reorganització.

## Joc publicat 1.2.1

La versió 1.2.1 conserva les regles de la 1.2 i l'espera abans d'atacar des de territoris nous. El [projecte editable](../README.md) i el servei continuen fora d'aquesta carpeta.

Els [ZIP publicats anteriorment](https://github.com/JordiESMA/atlas-de-aethria/releases/latest) conserven el seu contingut històric, que pot utilitzar la carpeta `documentacion/`. Aquesta reorganització del repositori no ha substituït els binaris ni els arxius de la release.

La guia PDF i Word explica la base 1.1. Cal llegir-la amb les [regles vigents](06_Regles_1.2.md).

## Preparar els paquets amb la carpeta nova

Des de l'arrel del projecte, amb una build Windows disponible:

```powershell
powershell -NoProfile -File ".\Documentació a entregar\herramientas\Preparar-Entrega.ps1"
```

La sortida per defecte és `Build/Entrega-Documentacio-Actualitzada/`. Genera:

- `Atlas-de-Aethria-P2P-Entrega.zip`: joc, servei i carpeta **Documentació a entregar**.
- `Atlas-de-Aethria-Documentacion.zip`: només la carpeta documental.
- `SHA256SUMS.txt`: sumes de comprovació dels paquets generats.

L'eina comprova que el servei del repositori, el de StreamingAssets i el de la build coincideixin abans de crear el paquet. Si la carpeta de preparació ja existeix, cal triar una altra sortida per evitar barrejar versions.

## Verificació

La [verificació](05_Verificacio.md) conserva els resultats històrics i la repetició de proves Node.js del 16/12/2026. La connexió entre dos ordinadors físics i les partides amb usuaris continuen pendents d'una evidència documentada.

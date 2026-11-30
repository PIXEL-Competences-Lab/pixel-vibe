# Installation sur Windows

Utilise l'outil **PowerShell** pour tout ce qui suit. Tant que Git n'est pas installé,
l'outil Bash n'existe pas sous Windows. Une fois Git installé, il n'apparaîtra qu'après
un redémarrage de Claude : continue en PowerShell jusqu'à la fin.

Les installations passent par **winget**, le gestionnaire d'applications de Windows.
Elles peuvent prendre plusieurs minutes : donne-leur un délai long (10 minutes).

## Le mot de passe passe par la fenêtre de Windows

Pendant une installation, Windows peut afficher sa fenêtre bleue
« Voulez-vous autoriser cette application à apporter des modifications à votre appareil ? ».
Préviens avant : « Une fenêtre de Windows va peut-être vous demander l'autorisation.
Cliquez sur **Oui**. Si elle demande un mot de passe, tapez-le dans cette fenêtre, pas ici. »
La fenêtre s'ouvre parfois derrière les autres : si rien ne bouge au bout d'une minute,
dis-lui de regarder la barre des tâches (une icône clignote).

Si elle refuse ou si le délai expire, winget renvoie une erreur : demande-lui si elle veut réessayer.

## Avant tout : winget

Le script de vérification indique `winget|ok` ou `winget|manquant`.
S'il manque (vieux Windows 10), ouvre la page du Microsoft Store :

```powershell
Start-Process "ms-windows-store://pdp/?productid=9NBLGGH4NNS1"
```

Dis : « Le Microsoft Store s'ouvre sur "Programme d'installation d'application". Cliquez sur
**Installer** ou **Mettre à jour**, puis dites-moi quand c'est fait. »

## Rafraîchir le PATH

Un outil fraîchement installé n'est pas vu par Claude tant qu'il n'a pas redémarré.
Avant chaque vérification, mets la commande derrière ce rafraîchissement :

```powershell
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User'); git --version
```

## Les installations

Les options communes, à mettre à chaque fois :
`-e --source winget --accept-package-agreements --accept-source-agreements --silent`

| Outil | Commande | Vérification |
|---|---|---|
| Git | `winget install --id Git.Git -e --source winget --accept-package-agreements --accept-source-agreements --silent` | `git --version` |
| Node.js LTS | `winget install --id OpenJS.NodeJS.LTS -e --source winget --accept-package-agreements --accept-source-agreements --silent` | `node --version; npm.cmd --version` |
| CLI GitHub | `winget install --id GitHub.cli -e --source winget --accept-package-agreements --accept-source-agreements --silent` | `gh --version` |
| VS Code | `winget install --id Microsoft.VisualStudioCode -e --source winget --scope user --accept-package-agreements --accept-source-agreements --silent` | relancer le script de vérification |

Pour VS Code, `--scope user` évite la demande d'autorisation. Si ça échoue, réessaie sans
`--scope user`.

Si winget répond qu'une version est déjà installée, c'est bon : passe au suivant.

Sous PowerShell, appelle `npm.cmd` plutôt que `npm` : la stratégie d'exécution des scripts
de Windows bloque parfois `npm.ps1`.

## Si winget ne fonctionne pas du tout

Donne les liens officiels à ouvrir et à installer à la main, en laissant les options par défaut :
- Git : https://git-scm.com/download/win
- Node.js : https://nodejs.org (bouton « LTS »)
- CLI GitHub : https://cli.github.com
- VS Code : https://code.visualstudio.com

Puis relance le script de vérification.

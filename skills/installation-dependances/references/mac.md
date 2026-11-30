# Installation sur Mac

Toutes les commandes passent par l'outil Bash.
Prépare d'abord un dossier temporaire neuf pour les téléchargements, et réutilise-le :

```bash
mktemp -d
```

Note le chemin obtenu : on l'appelle `DOSSIER` ci-dessous. Remplace-le par sa vraie valeur
dans chaque commande (le shell ne garde pas les variables d'une commande à l'autre).

## Le mot de passe passe par la fenêtre de macOS

Pour les installations qui ont besoin des droits administrateur, lance la commande à travers
`osascript … with administrator privileges`. macOS affiche alors **sa** fenêtre de mot de passe.
Tu ne vois jamais le mot de passe. N'utilise jamais `sudo` directement : il attendrait une
saisie dans un terminal que la personne ne voit pas.

Préviens avant : « Une fenêtre de macOS va s'ouvrir et vous demander le mot de passe de votre
Mac (celui de votre session). Tapez-le dedans. »

Si elle clique sur Annuler, la commande renvoie l'erreur `-128` : demande-lui si elle veut réessayer.

## 1. Git (outils de ligne de commande d'Apple)

```bash
xcode-select --install
```

Une fenêtre d'Apple s'ouvre. Dis à la personne : « Cliquez sur **Installer**, puis acceptez la
licence. Ça prend de 5 à 15 minutes. Dites-moi quand c'est terminé. »
Ce paquet apporte aussi `python3`, qui sert aux étapes suivantes.

Vérification, quand elle dit que c'est fini : `xcode-select -p && git --version`

## 2. Node.js (version LTS)

Trouver le numéro de la dernière version LTS :

```bash
curl -fsSL https://nodejs.org/dist/index.json | python3 -c 'import json,sys; print(next(r["version"] for r in json.load(sys.stdin) if r["lts"]))'
```

Le résultat ressemble à `v24.11.1` : on l'appelle `VERSION`. Télécharger l'installeur officiel :

```bash
curl -fL -o "DOSSIER/node.pkg" "https://nodejs.org/dist/VERSION/node-VERSION.pkg"
```

Installer (fenêtre de mot de passe de macOS) :

```bash
osascript -e 'do shell script "installer -pkg \"DOSSIER/node.pkg\" -target /" with administrator privileges'
```

Vérification : `/usr/local/bin/node --version && /usr/local/bin/npm --version`

## 3. CLI GitHub

Trouver l'installeur Mac de la dernière version :

```bash
curl -fsSL https://api.github.com/repos/cli/cli/releases/latest | python3 -c 'import json,sys; print(next(a["browser_download_url"] for a in json.load(sys.stdin)["assets"] if a["name"].endswith("_macOS_universal.pkg")))'
```

Télécharger puis installer (fenêtre de mot de passe de macOS) :

```bash
curl -fL -o "DOSSIER/gh.pkg" "URL_OBTENUE"
```

```bash
osascript -e 'do shell script "installer -pkg \"DOSSIER/gh.pkg\" -target /" with administrator privileges'
```

Vérification : `/usr/local/bin/gh --version`

**Si aucun `.pkg` n'est trouvé** (GitHub a changé ses fichiers), installe sans mot de passe dans le
dossier personnel : prends l'archive dont le nom finit par `_macOS_arm64.zip` (puce Apple, `uname -m`
renvoie `arm64`) ou `_macOS_amd64.zip` (Intel), décompresse-la dans `DOSSIER`, puis :

```bash
mkdir -p ~/.local/bin && cp DOSSIER/gh_*/bin/gh ~/.local/bin/gh
```

Et ajoute `~/.local/bin` au PATH dans `~/.zprofile` s'il n'y est pas déjà
(`grep -q '.local/bin' ~/.zprofile 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zprofile`).
Dis-le à la personne.

## 4. VS Code

```bash
curl -fL -o "DOSSIER/vscode.zip" "https://update.code.visualstudio.com/latest/darwin-universal/stable"
```

```bash
ditto -x -k "DOSSIER/vscode.zip" /Applications/
```

Si `/Applications` refuse l'écriture, installe dans le dossier personnel à la place :

```bash
mkdir -p ~/Applications && ditto -x -k "DOSSIER/vscode.zip" ~/Applications/
```

Vérification : `ls -d "/Applications/Visual Studio Code.app" ~/Applications/"Visual Studio Code.app" 2>/dev/null`

## Ménage

À la fin : `rm -rf "DOSSIER"`

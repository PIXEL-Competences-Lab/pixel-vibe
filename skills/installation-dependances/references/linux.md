# Installation sur Linux

Toutes les commandes passent par l'outil Bash.

## Reconnaître la distribution et le processeur

```bash
. /etc/os-release; echo "$ID | $ID_LIKE"; uname -m
```

- `ubuntu`, `debian`, `linuxmint`, `pop`, ou `debian` dans ID_LIKE → famille **Debian** (`apt-get`, paquets `.deb`)
- `fedora`, ou `fedora`/`rhel` dans ID_LIKE → famille **Fedora** (`dnf`, paquets `.rpm`)
- Autre chose (Arch, openSUSE…) → donne les commandes à taper à la main (voir en bas) et
  installe Node.js et gh dans le dossier personnel comme ci-dessous, ça marche partout.

Processeur : `x86_64` → `x64` pour Node, `amd64` pour gh ; `aarch64` → `arm64` pour les deux.

Prépare un dossier temporaire neuf (`mktemp -d`) : on l'appelle `DOSSIER`. Remplace-le par sa
vraie valeur dans chaque commande.

## Le mot de passe passe par la fenêtre du système

Pour ce qui demande les droits administrateur (Git et VS Code), lance la commande à travers
`pkexec`. Le bureau affiche alors **sa** fenêtre d'authentification. N'utilise jamais `sudo` :
il attendrait une saisie dans un terminal que la personne ne voit pas.

Préviens avant : « Une fenêtre de votre ordinateur va vous demander votre mot de passe.
Tapez-le dedans, pas ici. »

Si `pkexec` est absent ou répond qu'aucun agent d'authentification n'est disponible, donne à la
personne la commande avec `sudo` à copier dans **son propre terminal**, et attends qu'elle dise
« c'est fait ».

Node.js et la CLI GitHub s'installent dans le dossier personnel : pas de mot de passe.

## 1. Git (souvent déjà présent)

- Debian : `pkexec sh -c 'apt-get update && apt-get install -y git'`
- Fedora : `pkexec dnf install -y git`

Vérification : `git --version`

## 2. Node.js (version LTS, dans le dossier personnel)

Trouver la dernière version LTS :

```bash
curl -fsSL https://nodejs.org/dist/index.json | python3 -c 'import json,sys; print(next(r["version"] for r in json.load(sys.stdin) if r["lts"]))'
```

Le résultat ressemble à `v24.11.1` : on l'appelle `VERSION`. `ARCH` vaut `x64` ou `arm64`.

```bash
curl -fL -o "DOSSIER/node.tar.gz" "https://nodejs.org/dist/VERSION/node-VERSION-linux-ARCH.tar.gz"
```

```bash
rm -rf ~/.local/share/nodejs && mkdir -p ~/.local/share/nodejs ~/.local/bin && tar -xzf "DOSSIER/node.tar.gz" -C ~/.local/share/nodejs --strip-components=1 && for b in node npm npx; do ln -sf ~/.local/share/nodejs/bin/$b ~/.local/bin/$b; done
```

Vérification : `~/.local/bin/node --version && ~/.local/bin/npm --version`

## 3. CLI GitHub (dans le dossier personnel)

```bash
curl -fsSL https://api.github.com/repos/cli/cli/releases/latest | python3 -c 'import json,sys; print(next(a["browser_download_url"] for a in json.load(sys.stdin)["assets"] if a["name"].endswith("_linux_ARCHGH.tar.gz")))'
```

(`ARCHGH` vaut `amd64` ou `arm64`.) Puis :

```bash
curl -fL -o "DOSSIER/gh.tar.gz" "URL_OBTENUE" && tar -xzf "DOSSIER/gh.tar.gz" -C "DOSSIER" && mkdir -p ~/.local/bin && cp DOSSIER/gh_*/bin/gh ~/.local/bin/gh
```

Vérification : `~/.local/bin/gh --version`

## Rendre ~/.local/bin visible

Beaucoup de distributions l'ajoutent déjà au PATH à l'ouverture de session. Sinon :

```bash
grep -q '.local/bin' ~/.profile 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.profile
```

Dis à la personne que la modification sera prise en compte à sa prochaine ouverture de session.

## 4. VS Code (paquet officiel de Microsoft)

`ARCH` vaut `x64` ou `arm64`.

- Debian :
  ```bash
  curl -fL -o "DOSSIER/code.deb" "https://update.code.visualstudio.com/latest/linux-deb-ARCH/stable"
  ```
  ```bash
  pkexec apt-get install -y "DOSSIER/code.deb"
  ```
- Fedora :
  ```bash
  curl -fL -o "DOSSIER/code.rpm" "https://update.code.visualstudio.com/latest/linux-rpm-ARCH/stable"
  ```
  ```bash
  pkexec dnf install -y "DOSSIER/code.rpm"
  ```

Vérification : `command -v code`

## Autres distributions

Donne les commandes à taper dans son terminal, par exemple pour Arch :
`sudo pacman -S git code`. Pour openSUSE : `sudo zypper install git`, et VS Code via
https://code.visualstudio.com.

## Ménage

À la fin : `rm -rf "DOSSIER"`

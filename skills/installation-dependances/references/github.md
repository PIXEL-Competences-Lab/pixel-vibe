# Connecter GitHub et régler l'identité Git

Commun à Mac, Windows et Linux. Si `gh` n'est pas encore dans le PATH, utilise son chemin
complet (`/usr/local/bin/gh`, `~/.local/bin/gh`, ou sous Windows `& "$env:ProgramFiles\GitHub CLI\gh.exe"`).

## 1. Le compte GitHub existe-t-il ?

Demande : « Avez-vous déjà un compte GitHub ? »

Si non : « Créez-le vous-même sur https://github.com/signup (gratuit), puis revenez me dire
quand c'est fait. » Ne remplis rien à sa place.

## 2. Se connecter

La connexion se fait **dans le navigateur**. La personne ne donne ni mot de passe ni jeton à Claude.

Lance la commande **en arrière-plan**, car elle attend que la personne valide dans son navigateur :

```
gh auth login --hostname github.com --git-protocol https --web
```

Lis sa sortie au bout de quelques secondes. Elle contient un code à 8 caractères
(forme `ABCD-1234`) et l'adresse https://github.com/login/device. Dis à la personne :

> Ouvrez https://github.com/login/device dans votre navigateur, connectez-vous à GitHub si
> besoin, tapez le code **ABCD-1234**, puis cliquez sur **Authorize**. Dites-moi quand c'est fait.

Attends que la commande se termine, puis vérifie :

```
gh auth status
```

**Si la commande en arrière-plan échoue ou n'affiche pas de code**, la personne le fait elle-même
dans un terminal, ouvert depuis l'ordinateur :
- Mac : application **Terminal** (Cmd + Espace, tapez « Terminal »)
- Windows : **PowerShell** (menu Démarrer, tapez « PowerShell »)
- Linux : le terminal du bureau

Elle y tape `gh auth login --web --git-protocol https`, appuie sur Entrée, et suit les
instructions. Puis tu vérifies avec `gh auth status`.

## 3. Laisser git utiliser cette connexion

```
gh auth setup-git
```

Ainsi, quand Claude enregistrera le projet sur GitHub, aucun mot de passe ne sera demandé.

## 4. L'identité Git

Git signe chaque version avec un nom et une adresse e-mail. **Ne devine jamais l'adresse.**

Récupère le nom affiché du compte et les deux informations qui servent à l'adresse privée :

```
gh api user --jq '.name, .login, .id'
```

Pose la question (avec l'outil de questions si tu l'as) :

- **Nom** : propose le nom du compte GitHub, ou laisse-la en taper un autre.
- **Adresse e-mail**, deux choix :
  - « Adresse privée fournie par GitHub (recommandé) » : `ID+LOGIN@users.noreply.github.com`,
    avec l'ID et le login obtenus ci-dessus. Son adresse réelle n'apparaît alors nulle part.
  - « Une autre adresse » : elle la tape elle-même.

Puis :

```
git config --global user.name "NOM CHOISI"
```

```
git config --global user.email "ADRESSE CHOISIE"
```

```
git config --global init.defaultBranch main
```

Vérification : `git config --global user.name` et `git config --global user.email`

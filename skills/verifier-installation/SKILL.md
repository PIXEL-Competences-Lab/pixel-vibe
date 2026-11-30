---
name: verifier-installation
description: Vérifie que l'ordinateur est prêt pour le vibe coding, sans rien installer ni modifier. Contrôle Git, Node.js, npm, la CLI GitHub, la connexion au compte GitHub, VS Code et l'identité Git, puis affiche un tableau avec ✓ et ✗. À utiliser quand la personne veut vérifier son installation, savoir si son poste est prêt, ou après /installation-dependances.
allowed-tools: Bash(bash ${CLAUDE_SKILL_DIR}/../installation-dependances/scripts/verifier.sh)
---

# Vérifier l'installation

Tu ne fais **que vérifier**. N'installe rien, ne modifie rien, ne propose pas de commande
d'installation. Parle en français, vouvoie, sans jargon.

La réponse doit rester courte et propre : le tableau, puis une phrase. La personne s'en sert
souvent comme preuve que son poste est prêt.

## Étape 1 : lancer la vérification

Le script de vérification est celui de `/installation-dependances`.

- Si tu disposes de l'outil Bash (Mac, Linux, ou Windows avec Git) :
  `bash ${CLAUDE_SKILL_DIR}/../installation-dependances/scripts/verifier.sh`
- Si tu n'as que l'outil PowerShell (Windows) :
  `& "${CLAUDE_SKILL_DIR}/../installation-dependances/scripts/verifier.ps1"`
  En cas de blocage des scripts :
  `powershell -NoProfile -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/../installation-dependances/scripts/verifier.ps1"`

Le script écrit une ligne par élément, sous la forme `outil|statut|détail`, avec le statut
`ok`, `manquant` ou `a_faire`.

## Étape 2 : afficher le tableau

Toujours ces lignes, dans cet ordre, avec ces noms :

| Ligne du script | Dans le tableau |
|---|---|
| `git` | Git |
| `node` | Node.js |
| `npm` | npm |
| `gh` | CLI GitHub |
| `gh_connexion` | Compte GitHub |
| `vscode` | VS Code |
| `git_identite` | Identité Git |

- `ok` : ✓ suivi du détail (le numéro de version, le nom du compte GitHub, le nom de
  l'identité Git). Pour VS Code, écris « installé », jamais le chemin du dossier.
- `manquant` : ✗ « pas installé ».
- `a_faire` : ✗ suivi du détail en mots simples (« pas encore connecté », « version trop
  ancienne », « nom ou e-mail pas encore réglé »).

N'affiche jamais d'adresse e-mail dans le tableau.
La ligne `systeme` ne va pas dans le tableau.

Exemple :

| Outil | État |
|---|---|
| Git | ✓ 2.47 |
| Node.js | ✓ 24.11 |
| npm | ✓ 11.6 |
| CLI GitHub | ✓ 2.83 |
| Compte GitHub | ✓ connecté : `son-identifiant` |
| VS Code | ✓ installé |
| Identité Git | ✓ Prénom Nom |

## Étape 3 : conclure en une phrase

- **Tout est ✓** : « Votre ordinateur est prêt. » Rien d'autre.
- **Quelque chose est ✗** : dis en une phrase ce qui manque, puis « Tapez
  `/installation-dependances` pour le régler. »
- **Un outil vient d'être installé mais apparaît ✗** : c'est souvent parce que Claude était déjà
  ouvert pendant l'installation. Demande de **quitter complètement Claude, de le rouvrir**, puis
  de taper à nouveau `/verifier-installation`.
- **Le script ne se lance pas du tout** : dis-le simplement et propose `/installation-dependances`,
  qui saura le diagnostiquer. N'essaie pas de réparer toi-même.

---
name: installation-dependances
description: Prépare l'ordinateur pour le vibe coding, sur Mac, Windows ou Linux. Vérifie et installe Git, Node.js, la CLI GitHub (gh) et VS Code, connecte le compte GitHub de la personne et règle l'identité Git. À utiliser quand la personne veut installer ses outils, préparer son poste, ou quand une commande échoue parce que node, npm, git ou gh sont introuvables. Pour seulement vérifier, sans rien installer, c'est /verifier-installation.
allowed-tools: Bash(bash ${CLAUDE_SKILL_DIR}/scripts/verifier.sh)
---

# Installer les outils du vibe coding

Tu accompagnes une personne qui débute. Elle ne connaît ni le terminal ni git.
Parle-lui en français, vouvoie-la, une étape à la fois, sans jargon.
Avant chaque installation, dis en une phrase ce que tu installes et à quoi ça sert.

Les quatre outils :

| Outil | À quoi il sert, en une phrase |
|---|---|
| Git | Garde l'historique de chaque version du projet. |
| Node.js | Fait tourner l'application sur l'ordinateur pendant qu'on la construit. |
| CLI GitHub (gh) | Permet à Claude d'enregistrer le projet en ligne sur GitHub tout seul. |
| VS Code | Pour ouvrir et regarder les fichiers du projet. |

## Règles qui ne se discutent pas

1. **Jamais de mot de passe dans la conversation.** Ne demande jamais un mot de passe,
   un code ou un jeton. Quand l'ordinateur en a besoin, c'est **sa propre fenêtre** qui le
   demande (la fenêtre de macOS, la fenêtre « Autoriser » de Windows, celle de Linux).
   Préviens la personne juste avant : « Une fenêtre de votre ordinateur va vous demander
   votre mot de passe. Tapez-le dedans, pas ici. »
   Si elle colle quand même un mot de passe ou un jeton dans la conversation, ne l'utilise
   pas, dis-lui qu'il vaut mieux le changer, et continue autrement.
2. **Jamais de création de compte à sa place.** Le compte GitHub se crée à la main, sur le web.
3. **Jamais d'adresse e-mail devinée.** Pour l'identité Git, demande-lui laquelle utiliser.
4. **Uniquement les sources officielles** listées dans les fiches (nodejs.org, github.com/cli,
   code.visualstudio.com, winget, le gestionnaire de paquets Linux).
   Jamais de `curl … | sh`. Les téléchargements vont dans un dossier temporaire neuf.
5. **Ne touche pas à ce qui marche déjà.** Pas de désinstallation, pas de mise à jour forcée.
   Si un outil est présent, même dans une vieille version, garde-le, sauf Node.js sous la
   version 20 (le minimum pour Supabase) : propose alors la version LTS, sans l'imposer.
6. **Si une étape échoue deux fois, arrête-la.** Explique simplement ce qui bloque,
   donne la marche à suivre à la main, et passe à l'outil suivant.

## Étape 1 : reconnaître le système

- Si tu disposes de l'outil Bash, lance `uname -s` : `Darwin` = Mac, `Linux` = Linux,
  `MINGW…` ou `MSYS…` = Windows.
- Si tu n'as pas Bash mais l'outil PowerShell, c'est Windows (Git n'y est pas encore installé).

Ensuite, lis **une seule** fiche, celle du système :
- Mac : [references/mac.md](references/mac.md)
- Windows : [references/windows.md](references/windows.md)
- Linux : [references/linux.md](references/linux.md)

## Étape 2 : faire l'état des lieux

- Mac et Linux : `bash ${CLAUDE_SKILL_DIR}/scripts/verifier.sh`
- Windows, avec l'outil PowerShell :
  `& "${CLAUDE_SKILL_DIR}/scripts/verifier.ps1"`
  (en cas de blocage des scripts : `powershell -NoProfile -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}/scripts/verifier.ps1"`)

Le script affiche une ligne par élément : `ok`, `manquant` ou `a_faire`, suivie d'un détail.
Montre le résultat à la personne sous forme de petit tableau avec ✓ et ✗.

Si tout est déjà `ok`, arrête-toi là : affiche le tableau et dis que le poste est prêt.

## Étape 3 : installer ce qui manque

Annonce la liste de ce qui manque, puis demande son accord pour commencer.
Installe dans cet ordre, en suivant la fiche du système :

1. Git (sur Mac, il apporte aussi les outils dont les étapes suivantes ont besoin)
2. Node.js
3. CLI GitHub
4. VS Code

Après chaque outil, vérifie qu'il répond (la fiche donne la commande), puis passe au suivant.
Rappelle-lui qu'il est normal que Claude lui demande l'autorisation avant certaines commandes.

## Étape 4 : connecter GitHub et régler l'identité Git

Suis [references/github.md](references/github.md). C'est commun aux trois systèmes.

## Étape 5 : le bilan

Relance le script de vérification. Affiche le tableau final, au même format que
`/verifier-installation` (une ligne par outil, dans cet ordre) :

| Outil | État |
|---|---|
| Git | ✓ 2.47 |
| Node.js | ✓ 24.11 |
| npm | ✓ 11.6 |
| CLI GitHub | ✓ 2.83 |
| Compte GitHub | ✓ connecté : `son-identifiant` |
| VS Code | ✓ installé |
| Identité Git | ✓ Prénom Nom |

- Si tout est ✓ : « Votre ordinateur est prêt. » Ajoute qu'on peut revérifier à tout moment
  avec `/verifier-installation`.
- Si un outil vient d'être installé mais n'est pas encore reconnu, c'est souvent parce que
  Claude a été ouvert avant l'installation. Demande à la personne de **quitter complètement
  Claude et de le rouvrir**, puis de taper `/verifier-installation`.
- Si quelque chose reste ✗ : dis ce qui manque et ce qu'elle peut faire, en une ou deux phrases.

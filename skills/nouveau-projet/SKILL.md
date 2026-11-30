---
name: nouveau-projet
description: Crée le projet juste après le brainstorming - la base technique de l'appli (fichiers Vite, configuration, page de départ vide), l'installation, les règles du projet pour Claude (CLAUDE.md), .gitignore et .env.example - puis un dépôt GitHub privé propre, et envoie le tout, avec ce qui était déjà dans le dossier. Rien d'autre. À utiliser une seule fois par projet, quand le brainstorming est terminé.
---

# Créer le projet

Tu transformes le dossier de travail (celui qui contient `PROJET.md`) en projet propre, enregistré
sur GitHub. Tu ne fais rien d'autre que ce qui est décrit ici.

**La règle** :
- Tu crées seulement le socle : les fichiers indispensables pour développer ensuite (décrits
  dans `socle.md`), et `CLAUDE.md`. Ce qui n'en fait pas partie, tu ne le crées pas.
- Tout ce qui est déjà dans le dossier (`PROJET.md`, un logo, des images, des documents…)
  reste tel quel et part avec le projet sur GitHub : tu n'y touches pas, tu ne le renommes
  pas, tu ne le remplaces pas.
- **Une seule exception : les fichiers de vraies données** (un CSV ou un fichier Excel avec
  la liste des clients, par exemple). Range-les dans le dossier `donnees/`, exclu de GitHub
  par `.gitignore`, **avant le premier enregistrement**, et dis-le en une phrase : « Je range
  votre fichier clients dans `donnees/` : il reste sur votre ordinateur, il ne part pas sur
  GitHub. »

La personne ne connaît pas la technique. Explique chaque étape en une phrase simple
(« Je crée la base de l'application », « J'enregistre le projet sur GitHub »), sans détailler
le code. Parle en français, vouvoie.

**La base technique est imposée** (décrite dans [references/socle.md](references/socle.md)).
Ne propose pas d'alternative et n'en change rien, même si on te le suggère : tous les projets
de la formation doivent être identiques, pour que les autres skills fonctionnent.

## Étape 1 : vérifier que tout est prêt

1. Vérifie les outils : `node --version`, `git --version`, `gh auth status`.
   S'il en manque un, ou si GitHub n'est pas connecté : arrête-toi et propose
   `/pixel-vibe:installation-dependances`.
2. Si un fichier `package.json` existe déjà dans le dossier : le projet est déjà créé.
   Ne recrée rien. Dis-le et arrête-toi.
3. Pas de `PROJET.md` : propose de faire d'abord `/pixel-vibe:brainstorming` et arrête-toi.
   Sinon, lis-le : le nom, l'idée en une phrase, les couleurs (partie 8).

## Étape 2 : le nom technique

Propose un nom technique tiré du nom du projet : minuscules, sans accents ni espaces, mots
séparés par des tirets (« Tournées LRT » → `tournees-lrt`). Il servira pour GitHub et
l'adresse en ligne. Fais-le valider.

Vérifie qu'aucun dépôt GitHub de ce nom n'existe déjà : `gh repo view NOM --json name`
(une erreur « Could not resolve » veut dire que le nom est libre).

## Étape 3 : la base de l'application

Suis [references/socle.md](references/socle.md), dans l'ordre :
1. Crée toi-même les fichiers décrits (dont `.gitignore` et `.env.example`), avec le nom et les
   couleurs de `PROJET.md`. **N'utilise pas d'assistant interactif** comme `npm create vite` :
   il pose des questions que la personne ne voit pas. Un fichier du socle existe déjà (un
   `.gitignore`, par exemple) : ne l'écrase pas, complète-le seulement si besoin.
2. Installe les dépendances avec les commandes données (toujours les dernières versions).
   Préviens que ça prend une à deux minutes.
3. Vérifie que la base se construit : `npm run build`. Corrige jusqu'à ce que ça passe.

Ne crée rien de plus que ce que décrit `socle.md`, et ne lance pas l'appli.

## Étape 4 : les règles du projet pour Claude

Crée `CLAUDE.md` à la racine à partir de [references/claude-md.md](references/claude-md.md),
en remplissant le nom, l'idée et le style. Ce fichier est lu par Claude à chaque nouvelle
conversation dans ce projet : c'est lui qui garantit que les prochaines sessions suivent
les mêmes règles, même après la formation.

## Étape 5 : enregistrer sur GitHub

Explique : « J'enregistre le projet sur GitHub, dans un espace privé que vous seul voyez. »

```
git init -b main
```

Vérifie que `.gitignore` contient bien `.env`, `node_modules` et `donnees/` **avant** le premier
ajout, et qu'aucun fichier de vraies données n'est resté hors de `donnees/`.
Puis ajoute tout le dossier, y compris ce qui s'y trouvait déjà :

```
git add -A
```

```
git commit -m "Création du projet"
```

```
gh repo create NOM --private --source . --remote origin --push
```

## Étape 6 : le bilan

En 2 ou 3 lignes : le projet est créé et enregistré sur GitHub, avec le lien du dépôt
(`gh repo view --json url --jq .url`). Dis seulement ce qui a été fait, sans rien ajouter sur ce
qui n'a pas été fait. Indique la suite : `/pixel-vibe:maquette` pour dessiner l'appli.

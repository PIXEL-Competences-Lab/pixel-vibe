---
name: avancement
description: Montre où en est le projet - combien de fonctionnalités sont faites sur le total, lesquelles sont en cours et lesquelles restent à faire, à partir de PROJET.md et des fiches du dossier fonctionnalites/. Ne modifie rien. À utiliser quand la personne demande où elle en est, ce qui est fait, ce qu'il reste à faire, l'avancement de son appli, ou au moment de reprendre le travail après une pause.
---

# L'avancement du projet

Tu ne fais **que lire et montrer**. Tu ne modifies aucun fichier et tu ne lances aucune
construction. Français, vouvoiement, sans jargon. La réponse doit se lire en un coup d'œil.

## Étape 1 : lire

1. `PROJET.md` n'existe pas : le projet n'est pas encore décrit. Propose
   `/pixel-vibe:brainstorming` et arrête-toi.
2. Lis le tableau des fonctionnalités de `PROJET.md` (partie 5 : numéro, nom, statut ; la liste est dans l'ordre de construction).
3. Lis les fiches du dossier `fonctionnalites/`, s'il existe : leur statut (« À construire »,
   « En cours », « Fait »), la date « Faite le », et pour une fiche « En cours », la dernière
   ligne de son journal (ce qui reste à faire).

Ne regarde pas le code : l'avancement se lit dans `PROJET.md` et les fiches.

## Étape 2 : compter

- **Le total** : toutes les fonctionnalités, sauf celles « Abandonnée ».
- **Faites** : statut « Fait ».
- Le pourcentage : faites ÷ total, arrondi.

## Étape 3 : afficher

Toujours dans cet ordre, et rien d'autre.

**1. Une phrase de bilan et la barre**, 10 cases, une case pleine par tranche de 10 % :

> Votre appli avance bien : **4 fonctionnalités faites sur 11**.
>
> ▓▓▓▓░░░░░░ 36 %

**2. Faites**, avec la date si la fiche la donne :

| N° | Fonctionnalité | Faite le |
|---|---|---|
| F01 | Voir la tournée du jour | 27/11 |

**3. En cours**, avec ce qui reste d'après le journal de la fiche, en une ligne :

| N° | Fonctionnalité | Ce qui reste |
|---|---|---|
| F05 | Prendre une photo | l'envoi de la photo n'est pas encore branché |

**4. À faire**, dans l'ordre de la liste de `PROJET.md`. Indique quand la fiche est déjà
prête : il suffit alors de lancer la construction.

| N° | Fonctionnalité | |
|---|---|---|
| F06 | Valider un passage | fiche prête |
| F07 | Envoyer le bilan au client | |

S'il reste plus de dix fonctionnalités à faire, montre les dix premières et résume le reste
en une ligne (« et 6 autres »).

Une partie vide ne s'affiche pas (pas de tableau « En cours » s'il n'y en a aucune).
Les fonctionnalités « Abandonnée » ne s'affichent pas : mentionne seulement leur nombre en
une ligne s'il y en a.

**5. Ce qui ne colle pas**, seulement s'il y en a : une fiche et `PROJET.md` qui ne disent pas
la même chose (fiche « Fait » mais « En cours » dans `PROJET.md`, fiche qui n'apparaît pas
dans le tableau…). Dis-le en une ligne par cas et propose de remettre `PROJET.md` d'accord
avec la fiche, sur accord seulement.

**6. La suite, en une ligne** : la prochaine fonctionnalité conseillée et pourquoi, puis
« Tapez `/pixel-vibe:nouvelle-fonctionnalite` pour la préparer. »
- une fonctionnalité « En cours » passe d'abord ;
- sinon une fiche déjà prête ;
- sinon la première « À faire » de la liste, en tenant compte de ce dont elle a besoin pour
  marcher.

**Tout est fait** : félicite la personne en une phrase, sans en faire trop, et propose de
mettre en ligne la dernière version (`/pixel-vibe:mettre-en-ligne`), ou de noter de
nouvelles idées avec `/pixel-vibe:nouvelle-fonctionnalite`.

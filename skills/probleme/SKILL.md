---
name: probleme
description: Aide quand « ça ne marche pas » dans l'application - vérifie d'abord que tout fonctionne et que le test a été fait correctement (souvent, ce n'est pas un bug), puis cherche la cause pas à pas, la corrige avec l'accord de la personne et fait retester. À utiliser dès que la personne dit que quelque chose ne marche pas, plante, ne s'affiche pas, a disparu, ou se comporte bizarrement, sur l'ordinateur, en ligne ou sur le téléphone.
argument-hint: "[description du problème]"
---

# « Ça ne marche pas »

La personne est peut-être agacée ou inquiète. Reste calme et rassurant : « On va regarder
ensemble, rien n'est perdu. » Français, vouvoiement, sans jargon.

**Règle d'or : ne touche pas au code avant d'avoir vérifié.** Très souvent, l'appli fonctionne
et c'est le test qui a été mal fait (mauvaise adresse, ancienne version, fonctionnalité pas
encore construite…). Corriger du code qui marche crée de vrais bugs.

## Étape 1 : comprendre ce qui s'est passé

Si la description ne le dit pas déjà, demande, **une question à la fois** :
1. Qu'avez-vous fait, étape par étape ?
2. Qu'est-ce que vous attendiez ?
3. Qu'est-ce qui s'est passé à la place ? (un message d'erreur, une page blanche, rien…)
4. Où : sur l'ordinateur, sur l'appli en ligne, ou sur le téléphone ?

Une capture d'écran aide beaucoup : propose-la.

## Étape 2 : vérifier que tout fonctionne

Fais ces vérifications toi-même, sans rien modifier, et note ce que tu trouves.

1. **L'appli se construit-elle ?** `npm run build`. Une erreur ici est souvent la vraie cause.
2. **L'appli tourne-t-elle ?** Si le test était sur l'ordinateur : une commande `npm run dev`
   est-elle active ? Sinon, c'est simplement qu'elle est arrêtée (`/pixel-vibe:demarrer`).
3. **Qu'est-ce qui a changé récemment ?** `git status`, `git diff --stat`, et les dernières
   sauvegardes (`git log -5 --oneline`). Un problème apparu juste après une modification
   vient presque toujours de cette modification.
4. **La fonctionnalité existe-t-elle ?** Dans `PROJET.md`, regarde son statut. « À faire »
   veut dire qu'elle n'est pas encore construite.
5. **En ligne :** la dernière mise en ligne a-t-elle réussi ?
   ```
   gh api "repos/{owner}/{repo}/deployments?per_page=1" --jq '.[0].id'
   ```
   ```
   gh api "repos/{owner}/{repo}/deployments/ID/statuses" --jq '.[0].state'
   ```
   `failure` : la mise en ligne a échoué, la version en ligne est l'ancienne.
   Et la dernière modification a-t-elle bien été sauvegardée ? (sinon elle n'est pas en ligne)
6. **Base de données :** si `src/lib/supabase.ts` existe, le fichier `.env` est-il présent avec
   ses clés ? En ligne, les mêmes clés sont-elles déclarées dans Vercel ?
7. **Voir par toi-même :** si tu disposes d'un aperçu intégré à l'application Claude, refais
   le parcours de la personne, regarde l'écran et lis les messages d'erreur de la console.

## Étape 3 : classer le problème

### A. Ce n'est pas un bug : le test était mal fait

Les cas fréquents :
- **Mauvaise adresse** : un ancien onglet, `localhost` au lieu de l'adresse en ligne, ou l'inverse.
- **Ancienne version** : la modification n'est pas sauvegardée, donc pas en ligne ; ou l'appli
  installée sur le téléphone affiche encore l'ancienne version (la fermer complètement et la
  rouvrir, ou recharger la page).
- **Fonctionnalité pas encore construite** (statut « À faire »).
- **Mauvais compte ou mauvais rôle** : connecté avec un compte qui n'a pas le droit de voir ça.
- **Données filtrées** : un filtre, une date ou une recherche cache ce qu'on cherche.
- **Mauvais geste** : un autre bouton, un écran différent de celui prévu.

Explique avec bienveillance, sans culpabiliser (« C'est un piège classique »), montre comment
tester correctement, et fais refaire le test. **Ne modifie aucun code.**

### B. C'est une fonctionnalité qui manque ou qui est mal comprise

L'appli fait ce qui était prévu, mais pas ce que la personne voulait. Propose de l'ajouter ou de
la préciser dans `PROJET.md`, puis de la construire avec `/pixel-vibe:nouvelle-fonctionnalite`,
dans une conversation vide.

### C. C'est un problème d'installation ou d'environnement

Outil manquant, appli arrêtée, téléphone qui ne voit pas l'ordinateur, clés absentes…
Oriente vers le bon skill (`/verifier-installation` pour voir ce qui manque,
`/installation-dependances` pour l'installer, `/pixel-vibe:demarrer`,
`/pixel-vibe:mettre-en-ligne`) ou règle-le directement si c'est simple.

### D. C'est un vrai bug

1. Explique la cause **en une phrase simple** (« Quand la liste est vide, l'écran essaie
   d'afficher le premier client, qui n'existe pas »).
2. Propose la correction **la plus petite possible**, et attends l'accord.
3. Corrige, puis `npm run build`.
4. Fais refaire **exactement** le même parcours de test.

## Les règles de la réparation

- Corrige uniquement le problème signalé. Pas de nettoyage ni d'amélioration au passage.
- Ne supprime jamais de données pour « débloquer ».
- Ne désactive **jamais** une protection (règles d'accès de Supabase, connexion obligatoire)
  pour faire fonctionner quelque chose : trouve la vraie cause.
- **Deux tentatives qui échouent : arrête-toi.** Propose plutôt de reprendre dans une
  conversation vide avec un résumé clair du problème et de ce qui a déjà été essayé, ou
  d'appeler le formateur.

## Étape 4 : clôturer

1. Une fois réparé et retesté : propose de sauvegarder (`/pixel-vibe:sauvegarder`).
2. Si le bug révèle un cas oublié, ajoute-le à « C'est terminé quand » de la fonctionnalité
   concernée dans `PROJET.md`, pour qu'il soit vérifié la prochaine fois.
3. Si la conversation a été longue, conseille de repartir d'une conversation vide (`/clear`)
   pour la suite.

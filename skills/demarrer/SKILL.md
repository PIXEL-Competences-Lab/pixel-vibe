---
name: demarrer
description: Lance l'application sur l'ordinateur (http://localhost:3000) pour la voir et la tester pendant qu'on la construit, et donne aussi le lien à ouvrir sur un téléphone du même wifi. À utiliser quand la personne veut voir son appli, la relancer, l'ouvrir sur son téléphone, ou quand l'appli ne s'affiche plus. Pour l'arrêter, c'est /arreter.
---

# Démarrer l'application

La personne veut voir son application tourner. Parle en français, vouvoie, sans jargon.

Explique une fois, simplement : « L'application tourne maintenant sur votre ordinateur.
Chaque modification que nous faisons s'affiche toute seule, sans rien relancer. Si vous fermez
Claude ou éteignez l'ordinateur, elle s'arrête : il suffira de relancer cette commande. »

## Étape 1 : vérifier

1. Pas de `package.json` dans le dossier : le projet n'est pas encore créé.
   Propose `/pixel-vibe:nouveau-projet` et arrête-toi.
2. Pas de dossier `node_modules` (par exemple après avoir récupéré le projet sur un autre
   ordinateur) : lance `npm install` d'abord (`npm.cmd install` sous Windows en PowerShell)
   et préviens que ça prend une minute.
3. Si l'appli tourne déjà (une commande `npm run dev` lancée plus tôt dans cette conversation
   est encore active) : ne la relance pas, redonne simplement les liens.

## Étape 2 : lancer

Lance `npm run dev` **en arrière-plan** : la commande ne s'arrête pas d'elle-même, elle doit
continuer à tourner pendant qu'on travaille.

Au bout de quelques secondes, lis sa sortie. Elle contient deux adresses :
- `Local: http://localhost:3000/` : pour cet ordinateur ;
- `Network: http://192.168.x.x:3000/` : pour un téléphone connecté au **même wifi**.

Si le port 3000 est déjà occupé, le numéro affiché peut être différent : prends celui qui est
affiché, et propose `/pixel-vibe:arreter` la prochaine fois avant de relancer.
S'il y a plusieurs adresses `Network`, garde celle qui commence par `192.168.` ou `10.`.

Si la sortie montre une erreur au lieu des adresses : explique-la en une phrase simple
et propose de la corriger.

## Étape 3 : ouvrir

**Sur l'ordinateur.** Si tu disposes d'un aperçu intégré à l'application Claude
(outil de prévisualisation), ouvre l'adresse `Local` dedans. Sinon, ouvre-la dans le
navigateur de l'ordinateur :
- Mac : `open http://localhost:3000/`
- Windows (PowerShell) : `Start-Process "http://localhost:3000/"`
- Linux : `xdg-open http://localhost:3000/`

**Sur le téléphone.** Donne l'adresse `Network` en gros, et explique :
1. Le téléphone doit être sur le **même wifi** que l'ordinateur (pas en 4G).
2. Ouvrez le navigateur du téléphone (Safari ou Chrome) et tapez cette adresse.
3. Si l'ordinateur affiche une fenêtre demandant d'autoriser les connexions entrantes
   (pare-feu de Mac ou de Windows), cliquez sur **Autoriser**.

Si le téléphone n'arrive pas à ouvrir la page : le wifi de l'entreprise isole souvent les
appareils entre eux. Ce n'est pas grave : on testera sur le téléphone une fois l'appli en ligne.

À préciser si on demande comment **installer l'appli sur le téléphone** : ça se fait après
la mise en ligne (`/pixel-vibe:mettre-en-ligne`), pas pendant le développement.

## Étape 4 : le récapitulatif

Termine par un encadré court :

| | |
|---|---|
| Sur cet ordinateur | http://localhost:3000/ |
| Sur un téléphone (même wifi) | http://192.168.x.x:3000/ |
| Pour arrêter | `/pixel-vibe:arreter` |

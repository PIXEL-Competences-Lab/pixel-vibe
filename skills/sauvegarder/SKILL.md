---
name: sauvegarder
description: Sauvegarde le projet sur GitHub en une commande - ajoute tous les changements, écrit un message court en français et envoie. Vérifie au passage, sans rien demander, qu'aucun secret ne part. À utiliser quand la personne veut sauvegarder, enregistrer ou mettre de côté son travail.
---

# Sauvegarder le projet

Trois gestes : tout ajouter, écrire un message, envoyer sur GitHub. Rien d'autre.

La personne ne connaît pas git. N'emploie pas ses mots (commit, push, branche) : parle de
**sauvegarde** et de **version**. Français, vouvoiement. Sois bref.

## 1. Vérifier

- Pas de dossier `.git` : le projet n'est pas encore créé. Propose
  `/pixel-vibe:nouveau-projet` et arrête-toi.
- `git status` : rien n'a changé. Dis « Tout est déjà sauvegardé. » Si une version n'est pas
  encore partie sur GitHub (« ahead »), envoie-la (étape 3).

## 2. Ajouter et écrire le message

```
git add -A
```

**Contrôle silencieux des secrets** (ne le mentionne pas s'il ne trouve rien) :
- `git check-ignore .env` doit répondre `.env` ;
- dans ce qui va partir (`git diff --cached`), cherche ce qui ressemble à un secret :
  `service_role`, `sb_secret_`, `secret`, `password`, `mot de passe`, `token`,
  `BEGIN PRIVATE KEY`, `sk_`, `sk-`, une longue clé commençant par `eyJ`, un fichier `.env`.
- Un secret trouvé : **arrête tout**. Retire le fichier de la sauvegarde
  (`git restore --staged FICHIER`), explique le risque en une phrase, et propose de mettre la
  valeur dans `.env`. Ne sauvegarde qu'une fois le problème réglé.

Écris un message court, en français, qui dit ce qui a changé **pour l'utilisateur de l'appli**,
pas dans le code. Si une fonctionnalité de `PROJET.md` est concernée, commence par son numéro.
Exemples : « F02 : marquer un client comme fait », « Écran de la tournée plus lisible au soleil ».

```
git commit -m "LE MESSAGE"
```

## 3. Envoyer sur GitHub

```
git push
```

- « no upstream branch » : `git push -u origin main`.
- Refusé parce que GitHub a une version plus récente : `git pull --rebase`, puis `git push`.
  S'il y a un conflit (le même endroit modifié des deux côtés), arrête-toi et explique.
- **Jamais** de `--force`, de `reset --hard` ou de suppression d'historique.

## 4. Confirmer en une ligne

« C'est sauvegardé sur GitHub : [message]. »
Si l'appli est en ligne sur Vercel (une adresse en ligne dans le journal de `PROJET.md`),
ajoute : « La version en ligne se met à jour toute seule d'ici une minute. »

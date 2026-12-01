---
name: mettre-en-ligne
description: Met l'application en ligne sur Vercel en la reliant à GitHub (guidage pas à pas sur le site de Vercel), vérifie qu'elle répond, explique comment l'installer sur un téléphone (iPhone ou Android) et comment brancher un nom de domaine. Après la première mise en ligne, chaque sauvegarde met l'appli à jour automatiquement. À utiliser quand la personne veut publier son appli, obtenir une adresse en ligne, l'installer sur son téléphone, ou utiliser son propre nom de domaine.
argument-hint: "[telephone | domaine]"
---

# Mettre l'application en ligne

On relie le dépôt GitHub du projet à **Vercel**, un service qui héberge l'appli. Ensuite,
chaque sauvegarde (`/pixel-vibe:sauvegarder`) met automatiquement la version en ligne à jour.

Tu ne peux pas cliquer sur le site de Vercel à la place de la personne : tu la guides, une
étape à la fois, en attendant qu'elle dise « c'est fait ». Les libellés du site peuvent
légèrement changer : décris aussi ce qu'on cherche (« le bouton pour ajouter un projet »).
Français, vouvoiement, sans jargon.

- `telephone` : va directement à « Installer l'appli sur le téléphone ».
- `domaine` : va directement à « Utiliser son propre nom de domaine ».

## Étape 1 : vérifier

1. Pas de `package.json` ou pas de dépôt GitHub (`git remote -v` vide) : propose
   `/pixel-vibe:nouveau-projet` et arrête-toi.
2. `npm run build` doit passer. Sinon, on ne met pas en ligne une version cassée :
   propose de corriger d'abord.
3. `vercel.json` doit exister avec la règle de réécriture (sinon, recharger une page autre que
   l'accueil donnerait une erreur en ligne) :
   `{ "rewrites": [{ "source": "/(.*)", "destination": "/" }] }`. Crée-le s'il manque.
4. **Aucune règle d'accès `TEMPORAIRE`** ne doit rester dans la base : cherche `TEMPORAIRE`
   dans `supabase/migrations/` et dans les questions ouvertes de `PROJET.md`, et, avec le
   connecteur Supabase, regarde les règles ouvertes à tous (`get_advisors`, type `security`).
   S'il en reste une : **ne mets pas en ligne**. Explique en une phrase que les données
   seraient lisibles par n'importe qui, et propose de faire d'abord les comptes
   (`/pixel-vibe:nouvelle-fonctionnalite`).
5. Tout doit être sauvegardé et envoyé sur GitHub (`git status` propre, rien en avance).
   Sinon, déroule la sauvegarde comme dans `/pixel-vibe:sauvegarder`, sur accord.

## Étape 2 : est-ce déjà en ligne ?

Regarde si Vercel a déjà publié ce dépôt :

```
gh api "repos/{owner}/{repo}/deployments?per_page=1" --jq '.[0].id'
```

S'il y a un résultat, récupère l'adresse :

```
gh api "repos/{owner}/{repo}/deployments/ID/statuses" --jq '[.[] | select(.environment_url != null)][0].environment_url'
```

Déjà en ligne : donne l'adresse, rappelle que chaque sauvegarde la met à jour, et propose
l'installation sur le téléphone ou le nom de domaine. Arrête-toi là.

## Étape 3 : la première mise en ligne (sur le site de Vercel)

Annonce : « On va relier votre projet GitHub à Vercel. C'est à faire une seule fois,
environ 5 minutes, sur le site de Vercel. »

1. **Le compte.** Ouvrez https://vercel.com/signup. Choisissez l'offre gratuite (Hobby) et
   **« Continue with GitHub »** : le compte Vercel est alors relié à GitHub. Si vous avez
   déjà un compte, connectez-vous.
2. **Ajouter le projet.** Sur le tableau de bord, cliquez sur **Add New…** puis **Project**.
3. **Choisir le dépôt.** Dans la liste « Import Git Repository », trouvez `NOM-DU-DEPOT` et
   cliquez sur **Import**.
   S'il n'apparaît pas : cliquez sur **Adjust GitHub App Permissions** (ou « Configure GitHub
   App »), autorisez Vercel à accéder à ce dépôt, puis revenez.
4. **Les réglages.** Vercel reconnaît normalement tout seul **Vite** (Framework Preset).
   Ne changez rien d'autre.
5. **Les clés (seulement si la base de données est branchée).** Si `.env.example` contient
   des variables qui commencent par `VITE_`, dépliez **Environment Variables** et ajoutez-les
   une par une : le nom, et la valeur qui se trouve dans le fichier `.env`.
   Tu peux afficher les valeurs des variables `VITE_` (elles sont de toute façon visibles par
   les visiteurs de l'appli). **N'affiche jamais** une autre valeur de `.env`, et ne fais
   jamais ajouter de clé `service_role` ou secrète.
6. **Publier.** Cliquez sur **Deploy** et attendez environ une minute. Vercel affiche
   « Congratulations » et une adresse en `….vercel.app`.

Demande-lui de coller l'adresse ici (ou retrouve-la avec l'étape 2).

## Étape 4 : vérifier que ça marche

1. `curl -sI ADRESSE` doit répondre `200`.
2. `curl -sI ADRESSE/manifest.webmanifest` doit répondre `200` (c'est ce qui rend l'appli
   installable).
3. Demande-lui d'ouvrir l'adresse sur l'ordinateur et sur son téléphone (en 4G aussi :
   c'est maintenant accessible de partout).
4. Si la base de données est branchée et que l'appli a des comptes : rappelle d'ajouter
   l'adresse en ligne dans Supabase (**Authentication** › **URL Configuration** :
   « Site URL » et « Redirect URLs »), sinon la connexion échouera en ligne.

## Étape 5 : noter et expliquer la suite

1. Note l'adresse dans `PROJET.md` (journal, partie 12 : « Mise en ligne : ADRESSE »), puis
   sauvegarde (cela déclenche d'ailleurs une première mise à jour).
2. Explique : « À partir de maintenant, chaque sauvegarde met l'appli en ligne à jour
   automatiquement, en une minute environ. »
3. Propose l'installation sur le téléphone.

## Installer l'appli sur le téléphone

Donne l'adresse en ligne (pas l'adresse `localhost` ni `192.168…` : l'installation ne marche
qu'avec l'appli en ligne).

**iPhone** (avec Safari obligatoirement) :
1. Ouvrez l'adresse dans **Safari**.
2. Touchez le bouton **Partager** (le carré avec une flèche vers le haut).
3. Choisissez **Sur l'écran d'accueil**, puis **Ajouter**.

**Android** (avec Chrome) :
1. Ouvrez l'adresse dans **Chrome**.
2. Touchez le menu **⋮** en haut à droite.
3. Choisissez **Installer l'application** (ou **Ajouter à l'écran d'accueil**).

L'icône apparaît sur l'écran d'accueil et l'appli s'ouvre en plein écran, comme une vraie appli.
Les mises à jour arrivent toutes seules : il suffit de fermer et rouvrir l'appli.

## Utiliser son propre nom de domaine

Facultatif. L'adresse `….vercel.app` fonctionne très bien.

1. Demande quel nom elle veut. Conseille un **sous-domaine** d'un site existant
   (`app.monentreprise.fr`) : ça ne touche pas au site actuel.
2. Sur Vercel : ouvrez le projet › **Settings** › **Domains**, tapez le nom, **Add**.
3. Vercel affiche l'enregistrement à créer (en général un `CNAME`). Il se crée chez le
   fournisseur du nom de domaine (OVH, Gandi, Ionos…), ou par la personne qui gère le site.
   Recopie-lui exactement ce que Vercel affiche, et propose un court message à transmettre
   à ce prestataire.
4. La mise en service prend de quelques minutes à quelques heures. Vercel affiche
   « Valid Configuration » quand c'est bon.

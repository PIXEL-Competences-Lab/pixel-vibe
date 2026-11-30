# Brancher Supabase (données, comptes, photos)

À lire quand une fonctionnalité doit **garder des informations** (au-delà des données
d'exemple), gérer des **comptes** ou stocker des **photos**, et que `src/lib/supabase.ts`
n'existe pas encore, ou qu'une nouvelle table est nécessaire.

Supabase est la base de données et le système de comptes du projet. Le projet se crée sur
le site de Supabase, puis **c'est toi qui modifies la base**, avec la CLI Supabase installée
dans le projet (`npx supabase …`). La personne n'a pas de SQL à copier-coller.

## Les règles de sécurité, non négociables

1. **Chaque table a ses règles d'accès activées** (Row Level Security) **dès sa création**,
   avec des règles écrites explicitement. Une table sans règles = des données lisibles par
   n'importe qui sur Internet.
2. **Seule la clé publique** (« publishable key », ou ancienne « anon key ») va dans l'appli.
   La clé secrète (« secret key » / « service_role ») et le mot de passe de la base ne doivent
   **jamais** apparaître dans la conversation, le code ou `.env`.
3. **Tant que les comptes ne sont pas en place**, la base ne contient **que des données
   fictives**. Une règle d'accès ouverte à tous est alors tolérée, marquée
   `-- TEMPORAIRE : à remplacer quand les comptes seront en place`, et notée dans les
   questions ouvertes de `PROJET.md`.
4. **Avec des comptes**, chaque règle d'accès vérifie qui est connecté (`auth.uid()`) et son
   rôle. Les inscriptions libres sont désactivées : les comptes sont créés par invitation.
5. **Aucune modification de la base sans accord.** Avant chaque envoi vers Supabase
   (`db push`), dis en mots simples ce qui va changer et attends un « oui ». Si une table,
   une colonne ou des données vont être **supprimées**, dis-le clairement : c'est définitif.
   N'utilise jamais `db reset --linked` : cette commande efface toute la base en ligne.

## 1. Créer le projet Supabase (une seule fois, sur le site)

Guide la personne, une étape à la fois :

1. Ouvrez https://supabase.com, **Sign in** puis **Continue with GitHub**.
2. **New project** : choisissez l'organisation, donnez le nom du projet, et la région
   **Europe (Paris)** si elle est proposée (sinon une région européenne).
3. Mot de passe de la base : cliquez sur **Generate a password** et gardez-le dans un
   gestionnaire de mots de passe. **Ne me le donnez pas** : vous le taperez vous-même une
   seule fois, à l'étape 3 de la partie 2.
4. **Create new project**, puis attendez une à deux minutes.
5. Ouvrez les réglages de clés : **Project Settings** › **API Keys** (ou le bouton
   **Connect** en haut). Copiez ici :
   - l'**URL du projet** (`https://xxxx.supabase.co`) ;
   - la **clé publique** (`sb_publishable_…`, ou à défaut la clé `anon`).
   Ces deux informations sont publiques par nature : elles peuvent être collées dans la
   conversation. Rien d'autre.
   L'identifiant du projet (`project-ref`) est la partie `xxxx` de l'URL.

## 2. Installer la CLI Supabase dans le projet (une seule fois)

La CLI s'installe **dans le projet**, pas sur l'ordinateur : c'est la méthode officielle
sous Windows, sans droits administrateur. Elle demande Node.js 20 minimum
(`/verifier-installation` le contrôle).

1. Toi, avec l'outil Bash :
   ```bash
   npm install supabase --save-dev
   npx supabase init
   ```
   `init` crée le dossier `supabase/` (avec `config.toml` et son propre `.gitignore`).
   S'il pose des questions (réglages VS Code, Deno…), réponds non.
   Si le projet a déjà des fichiers `supabase/migrations/001_….sql` d'avant, garde-les :
   ils restent valables.
2. **Connexion au compte Supabase, faite par la personne.** Cette commande a besoin d'un
   vrai terminal : tu ne peux pas la lancer toi-même. Guide-la :
   « Dans VS Code, ouvrez le dossier du projet, puis le menu **Terminal** › **Nouveau
   terminal**. Tapez cette commande et appuyez sur Entrée : »
   ```
   npx.cmd supabase login
   ```
   (`npx.cmd` et non `npx` : sous Windows, PowerShell bloque souvent `npx` tout court.
   Sur Mac ou Linux, c'est `npx supabase login`.)
   « Votre navigateur s'ouvre : connectez-vous et autorisez. Si le terminal demande un
   code de vérification, recopiez dans le terminal celui affiché dans le navigateur.
   Dites-moi quand il affiche “You are now logged in”. »
   Aucun code ni jeton ne passe par la conversation.
3. **Relier le dossier au projet Supabase, dans le même terminal :**
   ```
   npx.cmd supabase link --project-ref xxxx
   ```
   (remplace `xxxx` par l'identifiant du projet avant de le donner.)
   « S'il vous demande le mot de passe de la base, collez-le **dans le terminal**, pas ici,
   puis Entrée. Rien ne s'affiche pendant que vous le collez, c'est normal. »
   Le mot de passe est rangé dans le coffre de mots de passe de l'ordinateur : il ne sera
   plus redemandé.
4. Vérifie de ton côté, avec l'outil Bash : `npx supabase migration list`. Si la commande
   répond par un tableau (même vide), tout est relié. Si elle se plaint d'un mot de passe ou
   d'une connexion, refais faire l'étape 3.

## 3. Relier l'appli

1. Crée `.env` (jamais sauvegardé) et complète `.env.example` (sans les valeurs) :
   ```
   VITE_SUPABASE_URL=https://xxxx.supabase.co
   VITE_SUPABASE_PUBLISHABLE_KEY=sb_publishable_xxx
   ```
2. `npm install @supabase/supabase-js`
3. Crée `src/lib/supabase.ts` :
   ```ts
   import { createClient } from '@supabase/supabase-js'

   export const supabase = createClient(
     import.meta.env.VITE_SUPABASE_URL,
     import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY
   )
   ```
4. Si l'appli est déjà en ligne : rappelle d'ajouter ces deux variables dans Vercel
   (projet › **Settings** › **Environment Variables**), puis de sauvegarder pour relancer
   la mise en ligne.

## 4. Créer ou modifier des tables

Toujours par un fichier de modification (« migration »), jamais en changeant la base à la main :
le projet garde ainsi la trace de chaque changement.

1. Déduis les tables de la partie 6 de `PROJET.md` (« Les données »), uniquement celles dont la
   fonctionnalité a besoin. Explique-les en mots simples avant de les créer.
2. Crée le fichier : `npx supabase migration new clients` (un nom court qui dit ce que fait
   le changement). Il apparaît dans `supabase/migrations/<date>_clients.sql`. Écris-y le SQL :
   la table, `alter table … enable row level security;` et ses règles d'accès.
   Ne modifie jamais un fichier de migration déjà envoyé : crée-en un nouveau.
3. Montre ce qui va partir : `npx supabase db push --dry-run`. Explique à la personne, en mots
   simples, ce qui va changer dans sa base, et attends son « oui » (règle 5).
4. Envoie : `npx supabase db push`. Vérifie toi-même que la commande s'est bien terminée.
   En cas d'erreur, lis le message, corrige le fichier de migration et recommence à l'étape 3.
5. Mets à jour les types à partir de la vraie base, avec l'outil Bash :
   `npx supabase gen types typescript --linked > src/types/database.ts`
6. Si l'appli lisait un vrai fichier rangé dans `donnees/` (un CSV de clients, par exemple),
   verse ses lignes dans la table, puis vérifie avec la personne que le nombre de lignes est
   le bon. Sinon, verse les données d'exemple de `src/data/`.
7. Branche l'appli sur la table à la place du fichier de `donnees/` ou des données d'exemple
   de `src/data/`. Le fichier de `donnees/` reste sur l'ordinateur ; l'appli ne le lit plus.

Si la personne a changé quelque chose directement sur le site de Supabase (table créée à la
main, par exemple), récupère-le d'abord avec `npx supabase db pull` avant toute nouvelle
migration, sinon l'envoi peut échouer.

## 5. Les comptes (quand une fonctionnalité en a besoin)

1. Sur Supabase : **Authentication** › **Sign In / Providers** : laisser **Email** actif,
   **désactiver « Allow new users to sign up »** (personne ne peut s'inscrire seul).
2. Les utilisateurs sont invités : **Authentication** › **Users** › **Invite user**. Ils
   reçoivent un e-mail pour choisir leur mot de passe. C'est la personne qui saisit leurs
   adresses sur le site de Supabase, pas toi.
3. Les rôles (ex. intervenant, responsable) : une table `profils` liée à `auth.users`, avec
   une colonne `role`, et des règles d'accès qui s'en servent.
4. Dans l'appli : un écran de connexion (e-mail + mot de passe, saisis par l'utilisateur dans
   l'appli, jamais dans la conversation), et les écrans protégés redirigent vers la connexion.
5. Remplace les règles marquées `TEMPORAIRE` par des règles basées sur les comptes, et retire
   la question ouverte correspondante de `PROJET.md`.
6. Une fois en ligne : **Authentication** › **URL Configuration** › ajouter l'adresse en ligne
   dans « Site URL » et « Redirect URLs ».

## 6. Les photos

Un espace de stockage (**Storage** › **New bucket**) **privé**, avec des règles d'accès
comme pour les tables. Les photos de téléphone sont réduites avant l'envoi (largeur 1600 px
environ) pour ne pas saturer l'offre gratuite.

## 7. L'offre gratuite

Elle suffit largement pour démarrer. À savoir : un projet gratuit inactif pendant une semaine
est mis en pause (on le relance d'un clic depuis le tableau de bord de Supabase).

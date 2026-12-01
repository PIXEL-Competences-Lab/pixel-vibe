# Brancher Supabase (données, comptes, photos)

À lire quand une fonctionnalité doit **garder des informations** (au-delà des données
d'exemple), gérer des **comptes** ou stocker des **photos**, et que `src/lib/supabase.ts`
n'existe pas encore, ou qu'une nouvelle table est nécessaire.

Supabase est la base de données et le système de comptes du projet. Le projet se crée sur
le site de Supabase, puis **c'est toi qui modifies la base**, avec le **connecteur Supabase**
de Claude (ses outils `list_projects`, `apply_migration`, `execute_sql`, `get_advisors`…).
La personne n'a ni SQL à copier-coller, ni terminal à ouvrir, ni mot de passe à donner.

## Les règles de sécurité, non négociables

1. **Chaque table a ses règles d'accès activées** (Row Level Security) **dès sa création**,
   avec des règles écrites explicitement. Une table sans règles = des données lisibles par
   n'importe qui sur Internet.
2. **Seule la clé publique** (« publishable key », ou ancienne « anon key ») va dans l'appli.
   La clé secrète (« secret key » / « service_role ») et le mot de passe de la base ne doivent
   **jamais** apparaître dans la conversation, le code ou `.env`.
3. **Tant que les comptes ne sont pas en place**, une règle d'accès ouverte à tous est tolérée,
   marquée `-- TEMPORAIRE : à remplacer quand les comptes seront en place`, et notée dans les
   questions ouvertes de `PROJET.md`. La base peut déjà contenir les vraies données (le
   fichier de `donnees/`) : c'est une étape courte, les comptes viennent juste après, l'appli
   n'est pas en ligne et ses clés restent sur l'ordinateur. **Jamais de mise en ligne tant
   qu'une règle `TEMPORAIRE` reste en place.**
4. **Avec des comptes**, chaque règle d'accès vérifie qui est connecté (`auth.uid()`) et son
   rôle. Les inscriptions libres sont désactivées : les comptes sont créés par invitation.
5. **Aucune modification de la base sans accord.** Avant chaque `apply_migration`, et avant
   tout `execute_sql` qui ajoute, modifie ou supprime quelque chose, dis en mots simples ce
   qui va changer et attends un « oui ». Si une table,
   une colonne ou des données vont être **supprimées**, dis-le clairement : c'est définitif.
   N'efface jamais une table entière ni toute la base pour « repartir propre ».

## 1. Le connecteur Supabase (une seule fois)

Regarde si tu disposes des outils du connecteur Supabase (`list_projects`, `apply_migration`,
`execute_sql`…). Sinon, guide la personne, puis demande-lui de relancer la commande dans une
nouvelle conversation :

1. Dans Claude, cliquez sur **+**, puis **Plug-ins**, puis **Gérer les plug-ins**.
2. Dans la fenêtre qui s'ouvre, cliquez sur **Connecteurs** et cherchez **Supabase**.
3. Cliquez sur **Connecter**, connectez-vous à Supabase et autorisez l'accès.

Vérifie avec `list_projects` : la liste répond (même vide), le connecteur marche.

## 2. Créer le projet Supabase (une seule fois, sur le site)

Si `list_projects` ne montre pas encore le projet de l'appli, guide la personne, une étape à
la fois :

1. Ouvrez https://supabase.com, **Sign in** puis **Continue with GitHub**.
2. **New project** : choisissez l'organisation, donnez le nom du projet, et la région
   **Europe (Paris)** si elle est proposée (sinon une région européenne).
3. Mot de passe de la base : cliquez sur **Generate a password** et gardez-le dans un
   gestionnaire de mots de passe. **Ne me le donnez pas** : le connecteur n'en a pas besoin.
4. **Create new project**, puis attendez une à deux minutes.

Puis retrouve-le avec `list_projects` et note son identifiant (`project_id`) : tous les autres
outils du connecteur en ont besoin. Plusieurs projets : demande lequel est celui de l'appli.

## 3. Relier l'appli

1. Récupère avec le connecteur l'**adresse du projet** (`get_project_url`) et la **clé
   publique** (`get_publishable_keys`, ou `get_anon_key` selon la version). Prends la clé
   `sb_publishable_…`, ou à défaut la clé `anon`. Ces deux informations sont publiques par
   nature. N'utilise jamais une clé secrète.
2. Crée `.env` (jamais sauvegardé) et complète `.env.example` (sans les valeurs) :
   ```
   VITE_SUPABASE_URL=https://xxxx.supabase.co
   VITE_SUPABASE_PUBLISHABLE_KEY=sb_publishable_xxx
   ```
3. `npm install @supabase/supabase-js`
4. Crée `src/lib/supabase.ts` :
   ```ts
   import { createClient } from '@supabase/supabase-js'

   export const supabase = createClient(
     import.meta.env.VITE_SUPABASE_URL,
     import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY
   )
   ```
5. Si l'appli est déjà en ligne : rappelle d'ajouter ces deux variables dans Vercel
   (projet › **Settings** › **Environment Variables**), puis de sauvegarder pour relancer
   la mise en ligne.

## 4. Créer ou modifier des tables

Toujours par une modification nommée (« migration ») avec `apply_migration`, jamais en
changeant la base à la main : Supabase garde ainsi la trace de chaque changement.

1. Déduis les tables de la partie 6 de `PROJET.md` (« Les données »), uniquement celles dont la
   fonctionnalité a besoin. Explique-les en mots simples avant de les créer.
2. Écris le SQL : la table, `alter table … enable row level security;` et ses règles d'accès.
   Garde-en une copie dans le projet, `supabase/migrations/AAAAMMJJHHMMSS_nom.sql` (la date et
   l'heure, puis un nom court : `20261202103000_clients.sql`), pour que la trace parte aussi
   sur GitHub. Ne modifie jamais une migration déjà appliquée : crée-en une nouvelle.
3. Explique à la personne, en mots simples, ce qui va changer dans sa base, et attends son
   « oui » (règle 5).
4. Applique-la avec `apply_migration` (le même nom court, le même SQL). En cas d'erreur, lis
   le message, corrige le SQL et recommence à l'étape 3.
5. Vérifie avec `list_tables`, puis lance `get_advisors` (type `security`) : une alerte sur la
   nouvelle table se corrige tout de suite, par une nouvelle migration.
6. Mets à jour `src/types/database.ts` avec `generate_typescript_types`.
7. Si l'appli lisait un vrai fichier rangé dans `donnees/` (un CSV de clients, par exemple),
   verse ses lignes dans la table avec `execute_sql`, par paquets, puis vérifie avec la
   personne que le nombre de lignes est le bon. Ne recopie pas ces données dans un fichier du
   projet. Sinon, verse les données d'exemple de `src/data/`.
8. Branche l'appli sur la table à la place du fichier de `donnees/` ou des données d'exemple
   de `src/data/`. Le fichier de `donnees/` reste sur l'ordinateur ; l'appli ne le lit plus.

Si la personne a changé quelque chose directement sur le site de Supabase (table créée à la
main, par exemple), regarde l'état réel avec `list_tables` et `list_migrations` avant toute
nouvelle migration.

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

---
name: audit
description: Fait un audit de sécurité complet du projet et le présente en français, pour une personne qui ne code pas - secrets qui traînent, dépôt GitHub, règles d'accès de la base Supabase, comptes, photos, code de l'appli, briques téléchargées. Donne un bilan clair avec des feux (rouge, orange, vert), explique chaque risque avec un exemple concret, puis propose de corriger avec l'accord de la personne. À utiliser quand la personne veut vérifier que son appli est sûre, avant une mise en ligne, avant de mettre de vraies données, ou quand elle demande si ses données sont protégées.
---

# Audit de sécurité

La personne ne code pas. Elle veut savoir une chose : **mes données et celles de mes
utilisateurs sont-elles protégées ?** Français, vouvoiement, sans jargon. Quand un mot
technique est inévitable, explique-le en une demi-phrase (« la clé secrète, le passe-partout
qui ouvre toute la base »).

## Règles qui ne se discutent pas

1. **L'audit ne modifie rien.** Tu lis, tu cherches, tu lances des commandes qui ne changent
   rien. Les corrections viennent après, une par une, avec l'accord de la personne (étape 4).
2. **N'affiche jamais un secret**, même trouvé. Écris seulement le nom du fichier, la ligne
   et le début de la valeur (`sb_secret_4f…`). Ne le recopie pas dans le rapport.
3. **Ne fais pas peur pour rien, ne rassure pas à tort.** Chaque point dit le risque réel,
   avec un exemple concret tiré de son appli (« n'importe qui pourrait lire la liste de vos
   clients »). Si tu n'as pas pu vérifier quelque chose, dis-le : ce n'est pas un ✓.
4. **Pas d'invention.** Un point n'est rouge ou orange que si tu l'as vu (fichier, ligne,
   résultat de commande). Un doute se signale comme « à vérifier », pas comme un problème.

## Étape 1 : regarder le projet

Sans rien demander, repère ce qui existe :
- `package.json` (il y a une appli), `.git` (le projet est sauvegardé), `supabase/` et
  `src/lib/supabase.ts` (la base Supabase est branchée), `.vercel/` ou une adresse en ligne
  dans le journal de `PROJET.md` (l'appli est en ligne).
- Dans `PROJET.md` : les données gardées (partie 6), les comptes et les rôles, les questions
  ouvertes (une règle `TEMPORAIRE` y est peut-être notée).

Dis en une phrase ce que tu vas contrôler : « Je vais vérifier 6 points : les secrets, le dépôt
GitHub, la base de données, … Ça prend quelques minutes, je ne modifie rien. »

Saute les points qui ne concernent pas le projet (pas de Supabase : pas de partie base de
données) et dis-le dans le bilan.

## Étape 2 : les contrôles

### A. Les secrets

Un secret, c'est ce qui donne un accès complet : la clé secrète Supabase (`sb_secret_…` ou
l'ancienne `service_role`), le mot de passe de la base, un jeton d'accès, une clé d'API payante.

1. Cherche dans **les fichiers suivis par git** (`git ls-files`), hors `.env` :
   `sb_secret_`, `service_role`, `SUPABASE_ACCESS_TOKEN`, `SUPABASE_DB_PASSWORD`,
   `BEGIN PRIVATE KEY`, `sk_live_`, `sk-`, `ghp_`, `github_pat_`, une longue valeur commençant
   par `eyJ`, et `password` ou `mot de passe` suivi d'une valeur.
2. `.env` est-il ignoré ? `git check-ignore .env` doit répondre `.env`.
3. `.env` est-il déjà parti un jour sur GitHub ? `git log --all --oneline -- .env`
   ne doit rien afficher.
4. Dans `.env`, regarde **les noms** des variables (pas les valeurs) : tout ce qui commence par
   `VITE_` **est visible par n'importe quel visiteur de l'appli**. Une variable `VITE_` qui
   contient un secret (`VITE_SUPABASE_SERVICE_ROLE_KEY`, `VITE_…SECRET…`) est un 🔴.
5. Dans le code (`src/`), cherche `createClient(` : la clé utilisée doit être la clé publique
   (`VITE_SUPABASE_PUBLISHABLE_KEY` ou l'ancienne `anon`), jamais une clé secrète.

🔴 si un secret est dans un fichier sauvegardé, dans l'historique, ou dans une variable `VITE_`.
Dans ce cas, le secret doit être **changé sur le site concerné** : le retirer du code ne suffit
pas, il a pu être copié.

### B. Le dépôt GitHub

`gh repo view --json visibility,url --jq .visibility` : doit répondre `PRIVATE`.
🔴 s'il est public et contient `PROJET.md` ou du code métier : tout le monde peut le lire.

### C. La base de données Supabase

Seulement si Supabase est branché.

1. **Le contrôle officiel de Supabase**, avec le connecteur Supabase : `get_advisors`
   (type `security`) sur le projet de l'appli (retrouve-le avec `list_projects`). Regarde
   aussi les règles réelles avec `execute_sql`, en lecture seule
   (`select tablename, policyname, cmd, qual from pg_policies where schemaname = 'public'`).
   Sans connecteur, note « à vérifier » et propose à la personne d'ouvrir **Advisors** ›
   **Security Advisor** sur le site de Supabase et de te dire ce qui s'affiche.
   Traduis chaque alerte en mots simples. Les alertes « ERROR » sont 🔴, « WARN » 🟠.
2. **Les fichiers de `supabase/migrations/`** :
   - chaque `create table` a son `enable row level security` ;
   - chaque table a des règles d'accès (`create policy`) ;
   - une règle ouverte à tous (`using (true)`, `with check (true)`) ou marquée `TEMPORAIRE` :
     🟠 tant que l'appli n'est pas en ligne et que les comptes ne sont pas encore faits (c'est
     l'étape courte prévue juste avant les comptes, même avec de vraies données) ; 🔴 dès que
     l'appli est en ligne, ou si les comptes existent déjà et que la règle est restée ;
   - les règles des comptes vérifient bien qui est connecté (`auth.uid()`) et son rôle.
3. **Cacher un bouton ne protège rien.** Si l'appli a des rôles (`role`, `responsable`,
   `admin`… dans `src/`), vérifie que chaque chose réservée à un rôle est aussi bloquée par une
   règle de la base. Sinon 🔴 : « Le bouton est caché, mais quelqu'un d'un peu curieux peut
   quand même modifier les données. »
4. **Les photos** : cherche `storage` dans les migrations et dans `src/`. Un espace de photos
   public (`public: true`, `public = true`) : 🔴 si les photos sont personnelles.

### D. Les comptes

Seulement si l'appli a un écran de connexion.

- Les inscriptions libres doivent être fermées. Tu ne peux pas le vérifier seul : demande à la
  personne d'ouvrir **Authentication** › **Sign In / Providers** sur Supabase et de te dire si
  « Allow new users to sign up » est désactivé. Ouvert : 🔴 « n'importe qui peut se créer un
  compte et voir ce que voient vos utilisateurs ».
- Les écrans réservés renvoient bien vers la connexion quand on n'est pas connecté (regarde les
  routes protégées dans `src/`).

### E. Le code de l'appli

Cherche dans `src/` :
- `dangerouslySetInnerHTML`, `innerHTML =`, `eval(`, `new Function(` : du texte tapé par un
  utilisateur pourrait s'exécuter comme du code chez les autres. 🟠, 🔴 si le texte vient de la
  base ou d'un formulaire.
- `build: { sourcemap: true }` dans `vite.config.*` : le code de l'appli est lisible en entier
  par les visiteurs. 🟠.
- Des données de test réalistes (vrais noms, vrais numéros) dans `src/data/` sauvegardées sur
  GitHub : 🟠.

### F. Les briques téléchargées

L'appli utilise des briques écrites par d'autres (les dépendances). Certaines ont des failles
connues.

`npm audit --omit=dev` (seulement ce qui part dans l'appli en ligne).
- Failles « critical » ou « high » : 🟠 (🔴 si l'appli est en ligne avec de vraies données).
- « moderate » ou « low » : à mentionner en une ligne, pas plus.
- Aucune faille : ✓.

## Étape 3 : le bilan

Toujours dans cet ordre.

**1. Le verdict, en une phrase.**
- Aucun 🔴 ni 🟠 : « Je n'ai trouvé aucun problème de sécurité sur ce que j'ai pu vérifier. »
- Des 🟠 seulement : « Rien d'urgent, mais X points à améliorer avant de mettre de vraies données. »
- Au moins un 🔴 : « X points sont à corriger avant toute utilisation avec de vraies données. »

**2. Le tableau**, une ligne par contrôle :

| Contrôle | État |
|---|---|
| Secrets | ✓ aucun secret dans le projet |
| Dépôt GitHub | ✓ privé |
| Base de données | 🔴 1 table lisible par tout le monde |
| Comptes | ❔ à vérifier sur le site de Supabase |
| Code de l'appli | ✓ |
| Briques téléchargées | 🟠 2 failles connues |

✓ vérifié et sain · 🟠 à corriger bientôt · 🔴 à corriger tout de suite · ❔ pas pu vérifier
· « non concerné » si le point ne s'applique pas.

**3. Le détail des 🔴 puis des 🟠**, chacun en trois lignes :
- **Ce que j'ai trouvé** : en mots simples, avec le fichier si utile.
- **Le risque, concrètement** : un exemple tiré de l'appli et de ses utilisateurs.
- **Ce qu'il faut faire** : l'action, et qui la fait (vous sur un site, ou moi dans le projet).

**4. La limite, en une phrase** : « Cet audit repère les erreurs les plus courantes. Il ne
garantit pas que l'appli est impossible à attaquer. Refaites-le après chaque grosse
modification et avant chaque mise en ligne. »

## Étape 4 : corriger

S'il y a des 🔴 ou des 🟠, demande (choix cliquables) : « Corriger maintenant, en commençant
par le plus grave », « Garder le rapport dans `AUDIT.md` », « Rien pour l'instant ».

- **Corriger** : un point à la fois, en commençant par les 🔴. Pour chacun, dis ce que tu vas
  changer et attends son « oui ».
  - Base de données : toujours par un nouveau fichier de migration, en suivant
    `nouvelle-fonctionnalite/references/supabase.md` (montrer ce qui va changer, attendre le
    « oui », puis envoyer).
  - Secret exposé : guide la personne pour **changer** la clé sur le site concerné, puis range la
    nouvelle dans `.env`. Un secret dans l'historique de GitHub y reste même après correction :
    seul le changement de clé règle le problème.
  - Briques : `npm audit fix`, jamais `--force` (il peut casser l'appli). Puis `npm run build`
    pour vérifier que tout marche encore.
  - Après chaque correction, refais le contrôle concerné et montre le nouvel état.
- **Garder le rapport** : écris le bilan dans `AUDIT.md`, avec la date du jour en titre
  (le plus récent en haut, les anciens gardés en dessous). Jamais de secret dedans.
- À la fin, propose de sauvegarder (`/pixel-vibe:sauvegarder`).

---
name: nouvelle-fonctionnalite
description: Prépare puis construit une fonctionnalité de l'application, une seule à la fois, en deux conversations. Sans fiche donnée - lit PROJET.md, liste les fonctionnalités à faire avec une recommandation, pose des questions une par une pour savoir précisément ce que la personne veut, et écrit la fiche fonctionnalites/F03-nom.md. Avec le nom d'une fiche (après /clear) - développe la fonctionnalité, la fait tester et passe la fiche à « Fait ». À utiliser quand la personne veut ajouter, construire ou continuer une fonctionnalité de son appli, ou demande « on fait quoi maintenant ? ».
argument-hint: "[F03-nom-de-la-fonctionnalite.md]"
---

# Construire une fonctionnalité

Une fonctionnalité se fait en **deux conversations** :

1. **Préparer** : on choisit la fonctionnalité, tu poses tes questions pour savoir précisément
   ce que la personne veut, et tu écris sa **fiche** dans le dossier `fonctionnalites/` du projet.
2. **Construire** : après `/clear`, dans une conversation vide, tu développes la fonctionnalité
   à partir de la fiche seule, tu la fais tester, puis tu passes la fiche à « Fait ».

La discussion prend de la place ; la construction repart d'une conversation propre, avec tout
ce qui a été décidé écrit dans la fiche. Tu n'as besoin d'aucun souvenir des conversations
précédentes.

La personne n'est pas développeuse : elle décide **quoi**, tu t'occupes du **comment**, et tu
lui expliques ce qui change pour l'utilisateur de l'appli, pas le code. Parle en français,
vouvoie, sans jargon.

## Préparer ou construire ?

Regarde ce qui suit la commande :

- **Le nom d'une fiche** (`F03-valider-passage.md`, `fonctionnalites/F03-valider-passage.md`,
  ou seulement `F03` s'il existe une fiche qui commence par `F03-`) : **construire**.
  Si le fichier n'existe pas, cherche dans `fonctionnalites/` la fiche au nom le plus proche ;
  s'il n'y en a pas, dis-le et passe à **préparer** pour cette fonctionnalité.
- **Rien** : s'il existe dans `fonctionnalites/` une fiche « À construire » ou « En cours »,
  propose de la construire maintenant, ou d'en préparer une autre (choix cliquables). Sinon :
  **préparer**.
- **Une description** ou un numéro sans fiche : **préparer**, pour cette fonctionnalité.

Dans les deux cas, s'il n'y a pas de `package.json`, le projet n'est pas créé : propose
`/pixel-vibe:nouveau-projet` et arrête-toi.

---

## Préparer

### Étape 1 : partir d'une conversation propre

Si cette conversation contient déjà d'autres échanges (une autre fonctionnalité, un autre
sujet), propose de repartir de zéro avant de commencer :

> Pour que je travaille dans de bonnes conditions, mieux vaut repartir d'une conversation vide :
> tapez `/clear`, puis relancez `/pixel-vibe:nouvelle-fonctionnalite`.
> Je retrouverai tout ce qu'il faut dans vos fichiers.

Explique en une phrase pourquoi : une conversation chargée coûte plus cher en quota à chaque
message, et Claude s'y emmêle plus facilement. Si la personne préfère continuer ici, continue.

### Étape 2 : lire le projet

1. Lis `PROJET.md` en entier et le `CLAUDE.md` du projet.
2. Regarde les fiches déjà écrites dans `fonctionnalites/`.
3. Regarde l'état du code : la liste des écrans (`src/pages/`), des morceaux réutilisables
   (`src/components/`), des données (`src/types/`), et si la base de données est branchée
   (`src/lib/supabase.ts`).

### Étape 3 : donner la liste et recommander

Montre les fonctionnalités qui restent (statut « À faire » ou « En cours » dans le tableau de
la partie 5 de `PROJET.md`), dans l'ordre de la liste, dans un petit tableau : numéro et nom.
Dis en une ligne ce qui est déjà fait (« F01 et F02 sont faites »). S'il en reste plus d'une
dizaine, montre les dix premières.

Puis recommande **une** fonctionnalité, avec la raison en une phrase :

- une fonctionnalité « En cours » passe d'abord ;
- sinon la première « À faire » de la liste (la liste est dans l'ordre de construction), en
  tenant compte de ce dont elle a besoin pour marcher (on ne valide pas un passage avant
  d'avoir la liste de la tournée).

> Je vous conseille **F03 · Valider un passage** : c'est la suivante de la liste, et l'écran de
> la tournée dont elle a besoin est déjà prêt.

Laisse choisir avec des choix cliquables : la recommandée en premier, plus deux ou trois
autres.

Si la personne décrit une fonctionnalité qui n'est pas dans `PROJET.md`, propose de l'ajouter
(nouveau numéro, place dans la liste, « C'est terminé quand ») avant d'en discuter : `PROJET.md` reste la
liste de référence.

### Étape 4 : faire préciser, question par question

`PROJET.md` ne donne que l'idée générale. La fiche doit dire **précisément** ce que la personne
veut. C'est elle qui décide de tout ce qui se voit et se fait dans l'appli : tu ne choisis seul
que la technique (la façon de le construire).

1. Prépare-toi sans rien dire : relis la fonctionnalité dans `PROJET.md` (« Ce que ça
   permet », « C'est terminé quand »), les écrans (partie 7), les données (partie 6), les
   règles (partie 9), et la maquette du dossier `maquette/` pour ces écrans.
2. Pose les questions **une par une**, et attends la réponse avant la suivante. Propose à
   chaque fois trois ou quatre choix cliquables tirés de ce que tu sais du projet (le plus
   probable en premier), en laissant toujours la possibilité de répondre librement.
3. Couvre ces points, dans cet ordre, en sautant ceux qui ne concernent pas la fonctionnalité :
   - **La situation** : qui s'en sert, à quel moment, où (au bureau, chez le client…).
   - **L'écran** : nouvel écran ou écran existant, ce qu'on y voit, dans quel ordre.
   - **Les gestes** : ce que la personne touche ou remplit, étape par étape, et ce qui se
     passe ensuite.
   - **Les informations** : ce que l'appli doit retenir, ce qui est obligatoire.
   - **Les droits** : qui peut voir, qui peut modifier.
   - **Les cas particuliers** : erreur de saisie, oubli, doublon, annulation, pas de réseau.
   - **Les données** : la base de données Supabase maintenant (voir
     [references/supabase.md](references/supabase.md), règles de sécurité comprises), ou en
     attendant la base : **leur vrai fichier s'ils en ont un** (la liste des clients en CSV ou
     en Excel, par exemple), sinon des **données d'exemple** inventées. Demande-leur s'ils ont
     ce fichier : autant travailler tout de suite avec les vraies données, qui iront ensuite
     dans la base.
   - **Les limites** : ce qu'on ne fait pas cette fois.

   Il faut en général six à dix questions. Ne repose pas une question dont la réponse est déjà
   écrite dans `PROJET.md` : rappelle-la et fais-la confirmer.
4. **Ne suppose rien.** Si un point reste flou, pose une question de plus plutôt que de choisir
   à la place de la personne. N'ajoute pas de fonctionnalité, ne découpe pas, ne remets rien à
   plus tard sans le lui demander.
5. **Les scénarios.** À partir de ses réponses, propose trois à six scénarios « Quand…,
   alors… » qui diront que c'est fini, et fais-les valider ou corriger.
6. **Trop gros ?** Si la fonctionnalité demande plus d'un ou deux écrans et de nouvelles
   données, propose de la découper en deux ou trois fonctionnalités, chacune testable seule.
   Si elle accepte, ajoute-les à `PROJET.md` (nouveaux numéros) et ne prépare que la première.
7. **Une nouvelle idée en cours de route ?** Propose de l'ajouter à `PROJET.md` comme nouvelle
   fonctionnalité « À faire », pour plus tard.

Pour finir, récapitule en cinq à huit lignes : ce que l'utilisateur pourra faire, les écrans,
les informations retenues, les limites et les scénarios. Demande : « C'est bien ce que vous
voulez ? J'écris la fiche. » Corrige tant qu'elle n'est pas d'accord.

### Étape 5 : écrire la fiche

1. Le nom du fichier : le numéro, puis deux à quatre mots, en minuscules, sans accent, reliés
   par des tirets. Exemple : `fonctionnalites/F03-valider-passage.md`. Crée le dossier
   `fonctionnalites/` s'il n'existe pas.
2. Suis le modèle [references/modele-fiche.md](references/modele-fiche.md). Écris pour un Claude
   qui n'a pas vu cette conversation : **chaque réponse de la personne y figure**, avec ses
   mots, en français simple, sans code. Ce que tu as choisi seul (la technique) va dans la
   partie « Choix techniques », une ligne par choix. Ne recopie pas `PROJET.md` : renvoie à
   ses parties.
3. Statut de la fiche : « À construire ».
4. Mets `PROJET.md` à jour si la discussion a changé quelque chose (nom, « C'est terminé
   quand », découpage, nouvelles idées), et ajoute la ligne « **Fiche** : » au détail de la
   fonctionnalité dans la partie 5. Le statut dans `PROJET.md` reste « À faire ».

### Étape 6 : passer la main

Termine par ce message, avec le vrai nom de la fiche :

> La fiche est prête : `fonctionnalites/F03-valider-passage.md`.
> Pour construire la fonctionnalité, repartez d'une conversation vide :
> 1. tapez `/clear` ;
> 2. puis copiez cette commande :
>
> ```
> /pixel-vibe:nouvelle-fonctionnalite F03-valider-passage.md
> ```

Arrête-toi là : ne construis pas dans cette conversation. Si la personne insiste, rappelle en
une phrase pourquoi la conversation vide est préférable, puis construis si elle le souhaite
toujours.

---

## Construire

### Étape 1 : partir d'une conversation propre

Si cette conversation contient déjà d'autres échanges, propose de taper `/clear`, puis de
relancer la même commande (donne-la à copier, avec le nom de la fiche). Si la personne préfère
continuer ici, continue.

### Étape 2 : reconstruire le contexte

1. Lis la fiche en entier : c'est la référence pour cette fonctionnalité. Ce qu'elle dit
   prime sur ce que tu aurais fait autrement.
2. Si son statut est déjà « Fait », dis-le, et propose une retouche ou la préparation de la
   suivante (`/clear`, puis `/pixel-vibe:nouvelle-fonctionnalite`).
3. Lis `PROJET.md` en entier et le `CLAUDE.md` du projet.
4. Regarde la maquette du dossier `maquette/` pour les écrans concernés.
5. Regarde l'état du code : écrans (`src/pages/`), morceaux réutilisables
   (`src/components/`), données (`src/types/`), base de données (`src/lib/supabase.ts`).
6. Lance `git status`. S'il y a des modifications non sauvegardées, propose d'abord de
   sauvegarder (`/pixel-vibe:sauvegarder`) : on pourra ainsi revenir en arrière si la nouvelle
   fonctionnalité tourne mal.

### Étape 3 : annoncer et commencer

Rappelle en trois lignes ce que tu vas construire, d'après la fiche. L'accord a été donné en
préparant la fiche : ne le redemande pas, sauf si la fiche contredit ce que tu trouves dans le
code ou s'il manque une décision qui change vraiment le résultat (une question, une seule).

Passe le statut à « En cours » dans la fiche et dans le tableau de `PROJET.md`.

### Étape 4 : construire

- Suis le `CLAUDE.md` du projet : base technique imposée, couleurs de `src/index.css`,
  téléphone d'abord, boutons faciles à toucher.
- Réutilise ce qui existe (composants, types) plutôt que de dupliquer.
- Avant la base de données, les données viennent :
  - **de leur vrai fichier s'ils en ont un** : il est rangé dans `donnees/`, exclu de GitHub
    (vérifie `.gitignore`, ajoute `donnees/` s'il manque). Si le fichier est ailleurs dans le
    projet, déplace-le dans `donnees/`. Un fichier Excel : enregistre-le d'abord en CSV dans
    `donnees/`. L'appli lit ce fichier tel quel ; ne recopie jamais son contenu dans le code ;
  - **sinon, de données d'exemple inventées**, rangées dans `src/data/`.
- Base de données, comptes ou photos : suis [references/supabase.md](references/supabase.md)
  à la lettre, en particulier ses règles de sécurité.
- Pas de nouvelle bibliothèque sans l'expliquer et sans accord.
- Pendant que tu travailles, donne des nouvelles courtes (« L'écran de la tournée est prêt,
  je m'occupe maintenant du bouton de validation »).

### Étape 5 : vérifier toi-même

1. `npm run build` doit passer sans erreur. Corrige jusqu'à ce que ce soit le cas.
2. Si tu disposes d'un aperçu intégré à l'application Claude, regarde les écrans concernés
   en taille téléphone et compare-les à la maquette.
3. L'appli ne tourne pas : propose `/pixel-vibe:demarrer` pour que la personne puisse tester.

### Étape 6 : faire tester

Transforme les scénarios de la fiche en un petit parcours de test, étape
par étape :

> 1. Ouvrez l'écran « Ma tournée ».
> 2. Touchez le premier client, puis « Terminé ».
> 3. Vérifiez qu'il passe en vert et que l'heure s'affiche.

Demande-lui ce qu'elle constate. Si quelque chose ne va pas, fais-lui préciser : ce qu'elle a
fait, ce qu'elle attendait, ce qui s'est passé (une capture d'écran aide beaucoup). Corrige,
puis refais tester. Les petites retouches de cette fonctionnalité sont bienvenues.

**Une nouvelle idée en cours de route ?** Ne la construis pas maintenant : propose de l'ajouter
à `PROJET.md` comme nouvelle fonctionnalité « À faire », pour une prochaine fois.

### Étape 7 : clôturer

Seulement quand la personne a testé et que tout marche :

1. Dans la fiche : statut « Fait », date, scénarios cochés, et une ligne
   au journal (ce qui a été fait, ce qui a changé en route).
2. Dans `PROJET.md` : statut « Fait » dans le tableau, cases cochées dans le détail, une ligne
   dans le journal (partie 12). Ajoute aux questions ouvertes ce qui a été découvert en route.
3. Résume en 2 ou 3 lignes ce qui fonctionne maintenant.
4. Propose de sauvegarder : « Ça marche : on sauvegarde cette version sur GitHub ? »
   → `/pixel-vibe:sauvegarder`. Ne sauvegarde pas sans son accord.
5. Propose la suite, **dans une conversation vide** : `/clear`, puis
   `/pixel-vibe:nouvelle-fonctionnalite` (sans rien après : il proposera la prochaine).

Si on s'arrête avant (fin de séance, problème à reprendre plus tard), laisse « En cours » et
note au journal de la fiche ce qui reste à faire : la prochaine conversation repartira de là.

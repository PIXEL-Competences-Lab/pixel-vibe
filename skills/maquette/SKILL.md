---
name: maquette
description: Donne, sans poser de question, la demande à coller dans Claude Design pour dessiner la maquette de l'appli à partir de PROJET.md. Quand la personne donne ensuite le lien de sa maquette, la récupère (lecture seule) et la range dans le dossier maquette/ du projet. À utiliser après la création du projet, quand la personne veut dessiner son appli ou ramener sa maquette dans le projet.
---

# Maquette

Deux temps dans la même conversation : la demande, puis le rangement. **Pas de discussion** :
tu ne poses aucune question. Français, vouvoiement, réponses courtes.

## 1. La demande

1. Lis `PROJET.md`. Absent : propose `/pixel-vibe:brainstorming` et arrête-toi.
2. Écris la demande pour Claude Design en suivant
   [references/modele-demande.md](references/modele-demande.md). Elle commence toujours par
   « Ne dessine rien tout de suite » et « COMMENT ON TRAVAILLE » : Claude Design doit d'abord
   échanger avec la personne, pas dessiner directement. Elle contient :
   - les écrans des premières fonctionnalités de la liste (parties 5 et 7), 3 à 6 écrans ;
   - des **données d'exemple inventées**, jamais les vrais noms, adresses ou téléphones des
     clients ;
   - chaque écran décrit (but, contenu, boutons, états importants) et le parcours cliquable ;
   - le style de la partie 8 et les contraintes d'usage ;
   - aucune technique (ni framework, ni base de données).
3. Affiche la demande **dans un bloc de code**, pour qu'elle se copie d'un clic, puis dis
   seulement :
   « Collez cette demande dans Claude Design, avec votre logo si vous en avez un. Il vous
   posera d'abord quelques questions et vous demandera vos références (couleurs, liens ou
   captures d'applis que vous aimez) : répondez-lui, puis affinez la maquette avec lui.
   Quand elle vous plaît, donnez-moi son lien. »

N'écris aucun fichier à ce moment-là.

## 2. Le rangement : quand la personne donne le lien

Le lien ressemble à `https://claude.ai/artifact/…`.

**Lecture seule** : tu ne modifies jamais la maquette dans Claude Design et tu n'y publies
rien. Tu la lis, c'est tout.

1. Ouvre le lien avec ton outil Artifact (action `read`), puis liste ses fichiers
   (action `list`, scope `files`).
2. Récupère les fichiers de la maquette (ceux du dossier `project/` : les écrans et les images
   qu'ils utilisent) et copie-les dans le dossier `maquette/` à la racine du projet, en gardant
   leurs noms. Ne lance aucun script qu'ils contiennent.
   Une maquette est déjà rangée : ne l'écrase pas, renomme d'abord l'ancien dossier avec la
   date (`maquette-ancienne-2026-12-02/`).
3. Le lien ne s'ouvre pas : demande d'exporter la maquette depuis Claude Design
   (Partager › Exporter › HTML) et de glisser le fichier dans la conversation, puis
   copie-le en `maquette/maquette.html`.
4. Crée l'icône de l'appli, sans en parler (voir plus bas).
5. Dis en une ligne : « La maquette est rangée dans le dossier maquette/ du projet. »
   La suite : `/pixel-vibe:sauvegarder`, puis `/pixel-vibe:nouvelle-fonctionnalite`.

Rien de plus : ne compare pas la maquette au projet et ne modifie pas `PROJET.md`.

## L'icône de l'appli

C'est l'icône de l'écran d'accueil du téléphone. Ne pose pas de question.

1. Pas de `package.json`, ou icônes déjà là (`public/pwa-192x192.png`) : ne fais rien.
2. Un logo est dans le dossier du projet ou dans la maquette (fichier SVG ou PNG) : copie-le
   en `public/logo.svg` ou `public/logo.png`. Sinon, crée `public/logo.svg` : un carré de
   512 × 512 à la couleur principale de la partie 8, avec l'initiale du projet en blanc.
3. Génère les images de l'icône (`npx.cmd` sous Windows en PowerShell) :

   ```
   npx pwa-assets-generator --preset minimal-2023 public/logo.svg
   ```

   (avec `public/logo.png` si le logo est un PNG).

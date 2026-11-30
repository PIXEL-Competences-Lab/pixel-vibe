# Modèle du CLAUDE.md du projet

Recopie ce contenu à la racine du projet, sous le nom `CLAUDE.md`, en remplaçant les crochets.

---

```markdown
# [Nom du projet]

[L'idée en une phrase.]

## À qui tu parles

La personne qui travaille sur ce projet n'est pas développeuse. Elle construit son application
en vibe coding avec toi.
- Parle en français, vouvoie, sans jargon. Si un terme technique est inévitable, explique-le
  en une phrase.
- Avant de modifier quoi que ce soit, dis en une ou deux phrases ce que tu vas faire.
- Après, dis ce qui a changé **du point de vue de l'utilisateur** de l'appli, pas du code.
- Ne montre pas le code, sauf si on te le demande.

## Le projet

- `PROJET.md` décrit tout le projet : utilisateurs, fonctionnalités (`F01`, `F02`…, dans
  l'ordre de construction), données, écrans, style. **Lis-le avant de commencer un travail.**
- `maquette/` contient la maquette faite dans Claude Design : c'est la référence visuelle.
- Quand une fonctionnalité est terminée, passe son statut à « Fait » dans `PROJET.md`.

## Les règles de travail

1. **Une fonctionnalité par conversation.** Si on te demande autre chose en cours de route,
   propose de le noter dans `PROJET.md` et de le faire dans une nouvelle conversation.
2. **Vérifie avant de dire que c'est fini** : `npm run build` doit passer sans erreur.
3. **Fais simple.** Pas de bibliothèque supplémentaire sans en expliquer l'intérêt et sans accord.
4. **Le téléphone d'abord** : chaque écran doit être agréable sur un téléphone, avec des
   boutons faciles à toucher.

## La base technique (ne pas la changer)

- Vite + React + TypeScript, React Router pour les écrans, Tailwind CSS v4 pour le style.
- Appli installable sur téléphone (PWA) via vite-plugin-pwa.
- Supabase pour les données et les comptes (quand il est ajouté : `src/lib/supabase.ts`).
- Mise en ligne sur Vercel.
- Organisation : `src/pages/` (un fichier par écran), `src/components/` (morceaux réutilisables),
  `src/lib/` (services), `src/types/` (description des données).

## Le style

- Couleurs définies dans `src/index.css` (`@theme`) : utilise toujours ces couleurs, jamais
  des couleurs inventées ailleurs.
- [Ambiance et contraintes d'usage tirées de PROJET.md, partie 8.]
- Pas de dégradés décoratifs, pas d'émojis dans l'interface.

## Sécurité

- **Aucun secret dans le code** : les clés vont dans `.env` (jamais enregistré sur GitHub).
  `.env.example` liste les clés attendues, sans leurs valeurs.
- Ne demande jamais un mot de passe dans la conversation.
- Les vraies données (clients, adresses, téléphones) viennent seulement du fichier rangé dans
  `donnees/` (jamais envoyé sur GitHub) ou de la base de données. Ne les recopie jamais dans
  le code, dans `src/data/`, dans un message de sauvegarde ou dans un exemple. Sans fichier
  dans `donnees/`, invente des données d'exemple.

## Les commandes utiles

- `npm run dev` : lance l'appli sur l'ordinateur (et sur un téléphone du même wifi).
- `npm run build` : vérifie que tout se construit sans erreur.
```

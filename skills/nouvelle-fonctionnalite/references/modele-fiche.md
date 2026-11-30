# Modèle de fiche de fonctionnalité

Fichier : `fonctionnalites/F03-valider-passage.md` (numéro, puis deux à quatre mots en
minuscules, sans accent, reliés par des tirets).

Écrire pour un Claude qui n'a pas vu la discussion : chaque réponse de la personne y est, avec
ses mots, en français simple, sans code. Ne pas recopier `PROJET.md` : y renvoyer. Retirer les
parties qui ne concernent pas la fonctionnalité plutôt que de les laisser avec des crochets.
Ne rien écrire qui n'ait pas été demandé ou validé : la fiche dit ce que la personne veut, pas
ce que Claude imagine.

Statut : À construire (fiche écrite) · En cours (construction commencée) · Fait (testé par la
personne).

```markdown
# F03 · [Nom de la fonctionnalité]

> **Statut** : À construire · **Préparée le** : [date] · **Faite le** : [date, à la fin]

## Ce que ça permet

[Deux ou trois phrases, du point de vue de l'utilisateur de l'appli, avec un exemple concret.]

## La situation

[Qui s'en sert, à quel moment, où.]

## L'écran

- **[Nom de l'écran]** (nouveau / existant) : [ce qu'on y voit, dans l'ordre].
  Maquette : [fichier ou capture du dossier `maquette/`, ou « pas de maquette »].

## Les gestes, étape par étape

1. [Ce que la personne touche ou remplit]
2. [Ce qui se passe ensuite]

## Les informations retenues

- **[Information]** : [obligatoire ou non, précision] (voir `PROJET.md`, partie 6)
- Où : [base de données Supabase / données d'exemple pour l'instant]

## Qui a le droit

- [Qui voit, qui modifie]

## Les cas particuliers

- **[Cas]** : [ce que l'appli fait]

## Pas compris cette fois

- [Ce qui est remis à plus tard, avec l'accord de la personne]

## Les scénarios (c'est terminé quand)

- [ ] Quand [situation], alors [résultat attendu].
- [ ] […]

## Choix techniques

- [Ce que Claude a choisi seul pour le construire, une ligne par choix]

## Journal

| Date | Ce qui a été fait |
|---|---|
| [date] | Fiche préparée |
```

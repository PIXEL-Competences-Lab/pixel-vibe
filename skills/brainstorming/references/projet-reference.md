# Gestion de tournée tondeuse

> **Statut** : Validé · **Dernière mise à jour** : 30/11/2026 14:34

## 1. L'idée en une phrase

Une application qui permet à nos intervenants de faire leur tournée d'entretien des robots tondeuses chez nos clients, et de valider chaque passage sur place avec l'heure d'arrivée et l'heure de départ, pour être sûrs que tout a été fait.

## 2. Le problème aujourd'hui

- Comment ça se passe aujourd'hui : on passe chez chaque client tous les 15 jours pour l'entretien de son robot, avec 3 ou 4 intervenants. Nous créons les plannings nous-mêmes. Le soir, on n'a pas de moyen simple d'être sûrs que tous les passages ont été faits.
- Ce qui fait perdre du temps : l'ordre de la tournée n'est pas optimisé. On voudrait le trajet le plus court, du départ jusqu'au retour. Pour voir l'état des robots, on se connecte un par un à chaque compte client dans l'appli Kress Fleet.
- Ce qui est oublié ou source d'erreurs : on n'a pas de vrai suivi pour être sûrs que chaque passage a bien été fait. Sur place, on ne sait pas toujours quelle est la maison, ni ce qu'il y a de particulier sur le terrain. Les remarques (un talus à faire, un problème de lames ou de roues, le robot à nettoyer la prochaine fois) ne sont notées nulle part de façon partagée.
- Ce qui existe déjà et qu'on peut reprendre : un fichier CSV avec tous nos clients et leurs adresses ; l'appli Kress Fleet pour l'état des robots.

**L'appli sera réussie si** (dans six mois) :
- tous les passages sont validés dans l'appli, avec l'heure d'arrivée et de départ, et on voit tout de suite s'il en manque un ;
- chaque intervenant suit le trajet le plus court, de son point de départ jusqu'au retour, sans avoir à le préparer lui-même ;
- un intervenant qui arrive chez un client retrouve les photos et les notes des visites précédentes : il reconnaît la maison, il sait qu'il y a le talus à faire, ou que les lames sont à vérifier ;
- on voit sur une carte où se trouvent tous nos robots.

## 3. Les utilisateurs

| Rôle | Qui (à peu près combien) | Appareil | Où | Ce qu'il fait avec l'appli |
|---|---|---|---|---|
| Intervenant | 3 ou 4 personnes | Téléphone | Sur le terrain, chez les clients | Voit sa tournée du jour, se rend chez les clients dans l'ordre, valide chaque passage sur place |
| Gérant | 2 personnes | Ordinateur (à confirmer) | Au bureau | Crée les plannings, vérifie que tous les passages ont été faits, corrige les heures si besoin |

### Les mots du métier

À compléter.

## 4. Le parcours de chaque rôle

### Intervenant : une journée type

1. Ouvre l'appli et voit sa tournée du jour, une dizaine de clients, déjà dans l'ordre du trajet le plus court. La tournée est chargée dès le matin, pour pouvoir travailler sans réseau.
2. Avant de partir, regarde la fiche de chaque client : photo de la maison, particularités du terrain, tâches laissées la dernière fois.
3. Se rend chez le premier client, indique son arrivée (l'heure est enregistrée), fait l'entretien du robot.
4. Pendant ou après le passage, note les remarques, laisse une tâche pour la prochaine visite, prend une photo si besoin.
5. En repartant, valide le passage « client fait » (le client passe au vert, l'heure de départ est enregistrée). Si le client est absent ou l'accès impossible, marque « pas fait » avec la raison.
6. Passe au client suivant. Tout est envoyé dès que le réseau revient.

### Gérant : une journée type

1. Crée ou modifie les plannings : pour un jour donné, attribue à chaque intervenant ses clients, à partir du fichier clients. Le trajet le plus court est calculé.
2. Le soir, regarde les passages : en vert ceux qui sont faits, avec leurs heures, et ceux qui manquent. Les passages « pas fait » sont listés avec leur raison, à replanifier.
3. Lit les remarques, les tâches et les photos laissées par les intervenants.
4. Corrige une heure si besoin, depuis le bureau. Chaque correction reste visible (qui, quand).
5. Regarde sur une carte où se trouvent tous les robots.

## 5. Les fonctionnalités

### Vue d'ensemble

Les fonctionnalités dans l'ordre où on va les construire : la première de la liste d'abord.

| N° | Fonctionnalité | Pour qui | Statut |
|---|---|---|---|
| F18 | La carte des clients | Intervenant, gérant | À faire |
| F21 | Les clients passent dans la base de données | Intervenant, gérant | À faire |
| F22 | Les comptes : se connecter, en gérant ou en intervenant | Intervenant, gérant | À faire |
| F10 | Attribuer à chaque intervenant ses clients pour un jour donné | Gérant | À faire |
| F01 | Ma tournée du jour : arriver, valider le passage, et le suivi par le gérant | Intervenant, gérant | À faire |
| F05 | Les notes et les photos d'un passage | Intervenant, gérant | À faire |
| F23 | Gérer les clients depuis l'appli : un formulaire pour ajouter, modifier, retirer | Gérant | À faire |
| F08 | Marquer un passage « pas fait », avec la raison et une photo | Intervenant | À faire |
| F15 | Voir les passages « pas fait » avec leur raison, à replanifier | Gérant | À faire |
| F11 | Calculer automatiquement le trajet le plus court | Gérant | À faire |
| F17 | Retrouver les remarques, tâches et photos laissées par les intervenants | Gérant | À faire |
| F03 | Fiche de chaque maison : photos, particularités, tâches précédentes | Intervenant | À faire |
| F12 | Modifier le planning au fil des semaines | Gérant | À faire |
| F09 | Travailler sans réseau, et tout envoyer au retour du réseau | Intervenant | À faire |
| F16 | Corriger une heure depuis le bureau, avec l'historique des corrections | Gérant | À faire |
| F13 | Voir les clients dont le passage est dû (tous les 15 jours) | Gérant | À faire |
| F19 | Vérifier chaque nuit l'état des robots et alerter le matin (Kress Fleet) | Gérant | À faire |
| F20 | Envoyer un message au client quand son robot a été entretenu | Client | À faire |

Statut : À faire · En cours · Fait · Abandonnée

Note sur la difficulté : **F09** (sans réseau) et **F19** (Kress Fleet) sont les plus délicates. F19 dépend de ce que Kress Fleet permet, à vérifier plus tard.

### Le détail

#### F18 · La carte des clients

- **Pour qui** : intervenant, gérant
- **Ce que ça permet** : sur le téléphone, voir où se trouvent tous nos clients, et donc tous nos robots. Toucher un point ouvre la fiche du client. Les clients viennent de notre fichier clients (CSV) ; s'il n'est pas prêt, de clients d'exemple inventés, en attendant.
- **C'est terminé quand** :
  - [ ] j'ouvre l'appli : je vois un point par client, à son adresse
  - [ ] je touche un point : la fiche du client s'ouvre
  - [ ] une adresse est introuvable : le client apparaît dans une liste à part
- **Remarques** : le fichier clients contient des données personnelles : il reste sur l'ordinateur et ne part pas sur GitHub avec les sauvegardes. Ses clients passent dans la base de données avec F21.

#### F21 · Les clients passent dans la base de données

- **Pour qui** : intervenant, gérant
- **Ce que ça permet** : les clients de la carte (ceux du fichier clients, ou ceux d'exemple) passent dans une base de données en ligne. On ne repasse plus par le fichier : une modification se voit chez tout le monde.
- **C'est terminé quand** :
  - [ ] un client ajouté dans la base apparaît sur la carte au rechargement
  - [ ] un client modifié dans la base : sa fiche affiche la nouvelle information
  - [ ] la base ne répond pas : l'appli affiche un message clair, pas une page blanche

#### F22 · Les comptes : se connecter, en gérant ou en intervenant

- **Pour qui** : intervenant, gérant
- **Ce que ça permet** : chacun se connecte avec son compte. Deux rôles : admin (les gérants) et intervenant. L'admin invite les intervenants : personne ne peut s'inscrire seul.
- **Les droits** :

  | Ce qu'on fait | Admin | Intervenant |
  |---|---|---|
  | Voir les clients sur la carte | oui | oui |
  | Ajouter ou modifier un client | oui | non |
  | Valider un passage | oui | les siens |
  | Inviter un intervenant | oui | non |

- **C'est terminé quand** :
  - [ ] je ne suis pas connecté : je vois l'écran de connexion, et rien d'autre
  - [ ] je me trompe de mot de passe : un message clair s'affiche
  - [ ] je suis connecté comme intervenant : je ne vois pas les outils de l'admin, et la base refuse si j'essaie quand même

#### F10 · Attribuer les clients à un intervenant pour un jour

- **Pour qui** : gérant
- **Ce que ça permet** : pour un jour donné, par exemple « mardi pour Lucas, avec ses 10 clients », choisir ses clients dans la liste des clients, dans l'ordre de passage.
- **C'est terminé quand** :
  - [ ] le gérant crée une tournée pour un intervenant et un jour, à partir de la liste des clients
  - [ ] la tournée garde l'ordre de passage choisi par le gérant
  - [ ] la tournée apparaît sur le téléphone de l'intervenant concerné, et seulement le sien

#### F01 · Ma tournée du jour

- **Pour qui** : intervenant (le gérant suit les passages)
- **Ce que ça permet** : chaque matin, l'intervenant ouvre l'appli et voit ses clients du jour, dans l'ordre choisi par le gérant. Chez chaque client, il touche « Je suis arrivé », puis « Passage terminé » : les heures s'enregistrent toutes seules et le client passe au vert. Le gérant voit qui est passé chez qui, à quelle heure, et les passages qui manquent.
- **C'est terminé quand** :
  - [ ] j'ouvre l'appli : je vois mes clients du jour, dans l'ordre choisi par le gérant
  - [ ] je touche « Je suis arrivé » : l'heure d'arrivée s'enregistre, sans rien saisir
  - [ ] je touche « Passage terminé » : l'heure de départ s'enregistre et le client passe au vert
  - [ ] je me suis trompé de client : je peux annuler, le jour même
  - [ ] le gérant ouvre la tournée d'un intervenant : il voit qui est passé chez qui, à quelle heure, et les clients qui manquent
- **Remarques** : l'ordre du trajet le plus court viendra avec F11.

#### F05 · Les notes et les photos d'un passage

- **Pour qui** : intervenant (le gérant les retrouve)
- **Ce que ça permet** : pendant ou après le passage, noter un problème (lames, roues) ou une tâche pour la prochaine fois (ramasser, nettoyer le robot), et prendre une photo (la maison, un talus, une particularité). Tout est rattaché au client.
- **C'est terminé quand** :
  - [ ] j'ajoute une photo pendant un passage : elle s'affiche dans la fiche du client
  - [ ] j'écris « lames à changer » : je retrouve la note au passage suivant
  - [ ] je ne suis pas connecté : je ne peux pas ouvrir une photo, même avec son adresse
- **Remarques** : les photos sont rangées dans un espace privé, et réduites avant l'envoi.

#### F23 · Gérer les clients depuis l'appli

- **Pour qui** : gérant
- **Ce que ça permet** : un formulaire pour ajouter un client, modifier ses informations ou le retirer, sans passer par Claude.
- **C'est terminé quand** :
  - [ ] le gérant ajoute un client : il apparaît sur la carte
  - [ ] le gérant change une adresse : le point se déplace sur la carte
  - [ ] le gérant retire un client, après confirmation : il disparaît de la carte
  - [ ] une adresse est introuvable : un message le dit, et le client n'est pas placé au hasard
  - [ ] un intervenant ouvre l'appli : il ne voit pas le formulaire
- **Remarques** : retirer un client, c'est le supprimer pour de bon ou le garder avec l'historique de ses passages ? Voir les questions ouvertes.

#### F08 · Marquer un passage « pas fait »

- **Pour qui** : intervenant
- **Ce que ça permet** : si le client est absent ou l'accès impossible (portail fermé, robot rentré), on marque « pas fait » avec la raison, et une photo si besoin.
- **C'est terminé quand** :
  - [ ] on peut choisir une raison et ajouter une photo
  - [ ] le passage apparaît comme « pas fait » sur la liste du jour

#### F15 · Voir les passages « pas fait »

- **Pour qui** : gérant
- **Ce que ça permet** : voir les passages « pas fait », avec la raison, pour les replanifier.
- **C'est terminé quand** :
  - [ ] un passage « pas fait » apparaît dans une autre couleur que le vert, avec sa raison
  - [ ] il reste à replanifier tant qu'il n'a pas été refait

#### F11 · Calculer le trajet le plus court

- **Pour qui** : gérant (et résultat pour l'intervenant)
- **Ce que ça permet** : l'appli calcule l'ordre des clients, du départ jusqu'au retour, en trajet le plus court.
- **C'est terminé quand** :
  - [ ] pour une tournée de 10 clients, l'ordre proposé est affiché avec un point de départ et de retour
  - [ ] l'ordre est recalculé si un client est ajouté ou retiré

#### F17 · Retrouver les remarques, tâches et photos

- **Pour qui** : gérant
- **Ce que ça permet** : retrouver, pour un client ou une visite, les remarques, tâches et photos des intervenants.
- **C'est terminé quand** :
  - [ ] pour un client, on voit toutes ses remarques, tâches et photos, par date
  - [ ] une photo ou une remarque ajoutée par un intervenant est visible au bureau

#### F03 · Fiche de chaque maison

- **Pour qui** : intervenant
- **Ce que ça permet** : en arrivant, l'intervenant retrouve la photo de la maison, les particularités du terrain et les tâches laissées la dernière fois.
- **C'est terminé quand** :
  - [ ] la fiche d'un client affiche sa photo, sa particularité et ses tâches en attente
  - [ ] une tâche ajoutée sur une visite apparaît sur la fiche de la visite suivante

#### F12 · Modifier le planning au fil des semaines

- **Pour qui** : gérant
- **Ce que ça permet** : ajouter, retirer ou déplacer un client d'une tournée.
- **C'est terminé quand** :
  - [ ] un client retiré d'une tournée n'apparaît plus sur le téléphone de l'intervenant
  - [ ] un client ajouté apparaît au bon endroit dans l'ordre

#### F09 · Travailler sans réseau

- **Pour qui** : intervenant
- **Ce que ça permet** : la tournée est chargée le matin ; valider, noter et photographier fonctionnent sans réseau, et tout est envoyé au retour du réseau.
- **C'est terminé quand** :
  - [ ] avec le réseau coupé, la tournée reste visible et une validation est enregistrée
  - [ ] au retour du réseau, les données arrivent sur le bureau sans rien perdre
- **Remarques** : pas encore sûr que les zones sans réseau soient fréquentes chez les clients. Fonctionnalité la plus délicate.

#### F16 · Corriger une heure, avec historique

- **Pour qui** : gérant
- **Ce que ça permet** : corriger une heure depuis le bureau. Chaque correction garde qui l'a faite et quand.
- **C'est terminé quand** :
  - [ ] un gérant peut corriger une heure, un intervenant ne le peut pas
  - [ ] la correction apparaît dans l'historique avec le nom et la date

#### F13 · Voir les clients dont le passage est dû

- **Pour qui** : gérant
- **Ce que ça permet** : repérer les clients qui n'ont pas été vus depuis plus de 15 jours.
- **C'est terminé quand** :
  - [ ] la liste affiche les clients dont le dernier passage date de plus de 15 jours
  - [ ] un passage validé fait disparaître le client de la liste

#### F19 · Vérification nocturne des robots (Plus tard)

- Idée de la phase 2 : vérifier chaque soir vers 21h l'état des comptes Kress Fleet, et alerter le lendemain matin si un robot est en défaut ou non alimenté. À voir pendant la formation automatisation, puisque cela dépend de Kress Fleet.

#### F20 · Message au client (Plus tard)

- Idée : le client reçoit un message quand son robot a été entretenu. Bonne idée, pas prioritaire.

## 6. Les données

Les « choses » dont l'appli doit se souvenir (à valider en phase 4) :

| Chose | Les informations | Liée à |
|---|---|---|
| Client | nom, adresse, téléphone, photo de la maison, particularités du terrain | ses passages, ses tâches, ses photos |
| Intervenant | nom | ses tournées |
| Tournée | intervenant, jour, liste ordonnée de clients | les clients à visiter |
| Passage | client, date, intervenant, heure d'arrivée, heure de départ, statut (à faire / fait / pas fait), raison si pas fait, remarques | le client, l'intervenant, les photos |
| Tâche | client, texte, faite ou non | le client, le passage où elle a été laissée |
| Photo | image, date | le client, éventuellement le passage |
| Correction | passage, ancienne valeur, nouvelle valeur, qui, quand | le passage |

## 7. Les écrans

À valider en phase 4 :

| Écran | Pour qui | Ce qu'on y fait | Fonctionnalités |
|---|---|---|---|
| Ma tournée du jour | Intervenant | voir l'ordre des clients, les ouvrir | F01, F09 |
| Fiche d'une maison | Intervenant | voir la fiche, arriver, noter, photographier, valider ou marquer pas fait | F01, F03, F05, F08 |
| Planning | Gérant | créer et modifier les tournées, voir les clients dus | F10, F11, F12, F13 |
| Suivi du soir | Gérant | voir les passages faits, manquants, pas faits, corriger une heure | F01, F15, F16, F17 |
| Carte des clients | Intervenant, gérant | voir où sont les clients, toucher un point pour ouvrir sa fiche | F18 |

## 8. Le style

- **Ambiance** : sobre et professionnelle. On tient à ce que l'appli ait notre identité, pas l'allure d'une appli générique.
- **Couleurs** : vert anis `#A9BF2E` (couleur du logo LRT), bleu nuit très foncé `#0F1223`, jaune `#E4BB44`, fond crème `#FDF9F1`.
- **Logo** : oui, celui de notre site location-robot-tondeuse.fr (logo LRT). Le fichier du logo est à fournir.
- **Références appréciées** : pas d'appli précise en tête. Ce qu'on aime : les écrans où il n'y a qu'un seul bouton à toucher, sans réfléchir.
- **Contraintes d'usage** : utilisable dehors sous la pluie, avec un écran mouillé ; peu de gestes ; l'essentiel en un seul bouton ; gros boutons ; lisible en plein soleil.

## 9. Règles et contraintes

- **Qui voit et modifie quoi** : l'intervenant voit sa tournée, valide et note ses passages, et ne peut pas modifier les heures. Les gérants créent les plannings et corrigent les heures.
- **Chaque correction** reste visible (qui, quand).
- **Pas de QR code chez le client** : l'intervenant valide lui-même sur son téléphone.
- **Données personnelles** : nos clients sont des particuliers. Les noms, adresses, téléphones et photos des maisons sont des données personnelles. Elles ne doivent être visibles que par les gérants et les intervenants.
- **Sans réseau** : à confirmer (F09, selon la fréquence des zones sans réseau).
- **Autres** : l'interface est en français.

## 10. Idées pour plus tard

Les idées qui ne sont pas dans la liste des fonctionnalités, gardées pour un jour.

- Message au client quand son robot a été entretenu (F20) : bonne idée, pas prioritaire.
- Vérification nocturne des robots et alerte du matin (F19) : à voir avec la formation automatisation, selon ce que permet Kress Fleet.

## 11. Questions ouvertes

- [ ] Les gérants utilisent-ils l'appli sur ordinateur, sur téléphone, ou les deux ? (à demander à : les gérants)
- [ ] Le réseau est-il bon chez les clients, ou les zones sans réseau sont-elles fréquentes ? (à demander à : les gérants, pour F09)
- [ ] Kress Fleet permet-elle une vérification automatique des robots ? (à vérifier, pour F19)
- [ ] Combien de temps garde-t-on les données et les photos d'un client qui ne fait plus entretenir son robot ? (à demander à : les gérants)
- [ ] Le fichier du logo LRT est à fournir pour l'appli. (à demander à : les gérants)
- [ ] Retirer un client (F23) : on le supprime pour de bon, ou on le garde avec l'historique de ses passages ? (à demander à : les gérants)

## 12. Journal des séances

| Date | Ce qui a été fait |
|---|---|
| 30/11/2026 | Brainstorming de 13:32 à 14:34 (durée : 1 h 02). Phase 1 (cadrage) ; phase 2 (journée type, pire jour, et si) ; phase 3 (tri : 20 fonctionnalités, trois changements validés) ; phase 4 (données et écrans validés) ; phase 5 (ambiance, contraintes terrain, couleurs et logo) ; phase 6 (données personnelles, ordre de construction sans lots). Environ 23 idées brutes. |

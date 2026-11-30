---
name: arreter
description: Arrête l'application lancée sur l'ordinateur avec /demarrer (le serveur de http://localhost:3000). À utiliser quand la personne veut arrêter l'appli, a fini de travailler, ou quand le port 3000 est déjà occupé.
---

# Arrêter l'application

Parle en français, vouvoie, en une ou deux phrases.

1. Si l'appli a été lancée en arrière-plan dans cette conversation (`npm run dev`), arrête
   cette tâche.
2. Sinon, retrouve le programme qui occupe le port 3000 et arrête-le, **uniquement s'il s'agit
   de node ou de vite** (jamais un autre programme) :
   - Mac et Linux : `lsof -nP -iTCP:3000 -sTCP:LISTEN` pour voir le programme, puis
     `kill NUMERO` avec le numéro de la colonne PID.
   - Windows (PowerShell) : `Get-NetTCPConnection -LocalPort 3000 -State Listen | Select-Object OwningProcess`,
     puis `Get-Process -Id NUMERO` pour vérifier que c'est node, et `Stop-Process -Id NUMERO`.
3. Rien n'occupe le port 3000 : dis « L'application n'était pas lancée. »
4. Sinon, confirme : « L'application est arrêtée. Pour la relancer : `/pixel-vibe:demarrer`. »

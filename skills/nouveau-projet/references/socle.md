# Le socle technique

Toujours le même, pour tous les projets de la formation.

| Brique | Rôle |
|---|---|
| Vite | Fait tourner l'appli pendant le développement et prépare la version en ligne |
| React + TypeScript | L'interface. TypeScript permet de repérer les erreurs avant de lancer l'appli |
| React Router | Le passage d'un écran à l'autre |
| Tailwind CSS (v4) | Le style |
| vite-plugin-pwa | Rend l'appli installable sur le téléphone (PWA) |
| Supabase | Base de données et comptes : **ajouté plus tard**, pas à la création |
| Vercel | Mise en ligne : **plus tard**. `vercel.json` est prêt dès maintenant |

## 1. Les fichiers à créer

Remplace `NOM` (nom technique), `TITRE` (nom affiché), `DESCRIPTION` (idée en une phrase),
`COULEUR` (couleur principale du style, en hexadécimal) et `FOND` (couleur de fond).

### package.json

```json
{
  "name": "NOM",
  "private": true,
  "version": "0.1.0",
  "type": "module",
  "scripts": {
    "dev": "vite --host --port 3000",
    "build": "tsc --noEmit && vite build",
    "preview": "vite preview --host --port 3000"
  }
}
```

`--port 3000` : l'appli s'ouvre sur `http://localhost:3000`. `--host` permet de l'ouvrir aussi sur un
téléphone connecté au même wifi.

### .gitignore

```
node_modules
dist
dev-dist
.env
.env.*
!.env.example
.vercel
.DS_Store
*.log
donnees/
```

`donnees/` accueille les fichiers de vraies données de la personne (la liste de ses clients
en CSV, par exemple) : ils restent sur l'ordinateur et ne partent jamais sur GitHub.

### .env.example

```
# Copiez ce fichier en .env et remplissez les valeurs.
# Le fichier .env n'est jamais enregistré sur GitHub.
# (Les clés Supabase seront ajoutées ici plus tard.)
```

### tsconfig.json

```json
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["ES2022", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "moduleResolution": "bundler",
    "jsx": "react-jsx",
    "strict": true,
    "noEmit": true,
    "skipLibCheck": true,
    "isolatedModules": true,
    "types": ["vite/client", "vite-plugin-pwa/client"]
  },
  "include": ["src"]
}
```

### vite.config.ts

```ts
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'
import { VitePWA } from 'vite-plugin-pwa'

export default defineConfig({
  plugins: [
    react(),
    tailwindcss(),
    VitePWA({
      registerType: 'autoUpdate',
      includeAssets: ['favicon.ico', 'apple-touch-icon-180x180.png'],
      manifest: {
        name: 'TITRE',
        short_name: 'TITRE',
        description: 'DESCRIPTION',
        lang: 'fr',
        theme_color: 'COULEUR',
        background_color: 'FOND',
        display: 'standalone',
        start_url: '/',
        icons: [
          { src: 'pwa-192x192.png', sizes: '192x192', type: 'image/png' },
          { src: 'pwa-512x512.png', sizes: '512x512', type: 'image/png' },
          { src: 'maskable-icon-512x512.png', sizes: '512x512', type: 'image/png', purpose: 'maskable' }
        ]
      }
    })
  ]
})
```

`short_name` : 12 caractères maximum (c'est le nom sous l'icône du téléphone). Raccourcis si besoin.

### vercel.json

```json
{ "rewrites": [{ "source": "/(.*)", "destination": "/" }] }
```

Sans ce fichier, recharger une page autre que l'accueil donnerait une erreur une fois en ligne.

### index.html

```html
<!doctype html>
<html lang="fr">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
    <meta name="theme-color" content="COULEUR" />
    <meta name="description" content="DESCRIPTION" />
    <link rel="icon" href="/favicon.ico" />
    <link rel="apple-touch-icon" href="/apple-touch-icon-180x180.png" />
    <title>TITRE</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
```

### src/index.css

```css
@import "tailwindcss";

@theme {
  --color-principale: COULEUR;
  --color-fond: FOND;
}

body {
  @apply bg-fond text-gray-900 antialiased;
}
```

Ajoute dans `@theme` les autres couleurs du style si `PROJET.md` en donne
(`--color-accent`, `--color-alerte`…). On les utilise ensuite comme `bg-principale`, `text-accent`.

### src/main.tsx

```tsx
import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router'
import App from './App'
import './index.css'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <BrowserRouter>
      <App />
    </BrowserRouter>
  </StrictMode>
)
```

### src/App.tsx

```tsx
import { Routes, Route } from 'react-router'
import Accueil from './pages/Accueil'

export default function App() {
  return (
    <Routes>
      <Route path="/" element={<Accueil />} />
    </Routes>
  )
}
```

### src/pages/Accueil.tsx

Une page de départ vide : seulement le nom de l'appli, centré, sur la couleur de fond.
Rien d'autre : les écrans viendront avec les fonctionnalités.

### Les dossiers vides à prévoir

`src/components/` (morceaux d'écran réutilisables), `src/lib/` (connexion à Supabase plus tard),
`src/types/` (la description des données). Mets un fichier `.gitkeep` dans chacun.

## 2. Installer les dépendances

Sous Windows en PowerShell, écris `npm.cmd` au lieu de `npm`.

```
npm install react react-dom react-router
```

```
npm install -D vite @vitejs/plugin-react typescript @types/react @types/react-dom tailwindcss @tailwindcss/vite vite-plugin-pwa @vite-pwa/assets-generator
```

## 3. L'icône de l'application

Elle est faite plus tard par `/pixel-vibe:maquette`. Ne la crée pas ici, et n'en parle pas.

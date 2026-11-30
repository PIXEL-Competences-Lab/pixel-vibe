#!/usr/bin/env bash
# État des lieux des outils du vibe coding (Mac et Linux).
# Ne modifie rien. Une ligne par élément : outil|statut|détail
# statut : ok, manquant ou a_faire

OS="$(uname -s)"
PATH="$PATH:/usr/local/bin:/opt/homebrew/bin:$HOME/.local/bin"

trouver() {
  # Renvoie le chemin d'une commande, en cherchant aussi dans les dossiers courants
  # où l'installation vient peut-être de la poser.
  local nom="$1" p
  p="$(command -v "$nom" 2>/dev/null)" && { echo "$p"; return 0; }
  for d in /usr/local/bin /opt/homebrew/bin "$HOME/.local/bin"; do
    [ -x "$d/$nom" ] && { echo "$d/$nom"; return 0; }
  done
  return 1
}

echo "systeme|ok|$OS $(uname -m)"

# --- Git ---
GIT=""
if [ "$OS" = "Darwin" ]; then
  # Sur Mac, /usr/bin/git ouvre une fenêtre d'installation s'il manque les outils
  # de ligne de commande : on vérifie d'abord sans le lancer.
  if xcode-select -p >/dev/null 2>&1; then
    GIT="$(trouver git)"
  fi
else
  GIT="$(trouver git)"
fi
if [ -n "$GIT" ]; then
  echo "git|ok|$("$GIT" --version 2>/dev/null | awk '{print $3}')"
else
  echo "git|manquant|"
fi

# --- Node.js et npm ---
NODE="$(trouver node)"
if [ -n "$NODE" ]; then
  V="$("$NODE" --version 2>/dev/null | sed 's/^v//')"
  MAJ="${V%%.*}"
  if [ -n "$MAJ" ] && [ "$MAJ" -ge 20 ] 2>/dev/null; then
    echo "node|ok|$V"
  else
    echo "node|a_faire|version $V trop ancienne (20 minimum)"
  fi
else
  echo "node|manquant|"
fi
NPM="$(trouver npm)"
if [ -n "$NPM" ]; then
  echo "npm|ok|$("$NPM" --version 2>/dev/null)"
else
  echo "npm|manquant|"
fi

# --- CLI GitHub et connexion ---
GH="$(trouver gh)"
if [ -n "$GH" ]; then
  echo "gh|ok|$("$GH" --version 2>/dev/null | head -n1 | awk '{print $3}')"
  if "$GH" auth status --hostname github.com >/dev/null 2>&1; then
    LOGIN="$("$GH" api user --jq .login 2>/dev/null)"
    echo "gh_connexion|ok|${LOGIN:-connecté}"
  else
    echo "gh_connexion|a_faire|pas encore connecté à GitHub"
  fi
else
  echo "gh|manquant|"
  echo "gh_connexion|a_faire|installer gh d'abord"
fi

# --- VS Code ---
VSC=""
if [ "$OS" = "Darwin" ]; then
  for a in "/Applications/Visual Studio Code.app" "$HOME/Applications/Visual Studio Code.app"; do
    [ -d "$a" ] && VSC="$a"
  done
else
  VSC="$(trouver code)"
  [ -z "$VSC" ] && [ -x /usr/share/code/code ] && VSC="/usr/share/code/code"
fi
if [ -n "$VSC" ]; then
  echo "vscode|ok|$VSC"
else
  echo "vscode|manquant|"
fi

# --- Identité Git ---
if [ -n "$GIT" ]; then
  NOM="$("$GIT" config --global user.name 2>/dev/null)"
  MAIL="$("$GIT" config --global user.email 2>/dev/null)"
  if [ -n "$NOM" ] && [ -n "$MAIL" ]; then
    echo "git_identite|ok|$NOM"
  else
    echo "git_identite|a_faire|nom ou e-mail non réglé"
  fi
else
  echo "git_identite|a_faire|installer Git d'abord"
fi

#!/bin/bash
# Après une nouvelle version d'Explorateur : ./update.sh 1.5
# Reprend l'empreinte du fichier publié sur GitHub, puis valide et pousse la recette.
set -euo pipefail
cd "$(dirname "$0")"
[[ "${1:-}" =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "Utilisation : ./update.sh X.Y" >&2; exit 1; }
SHA=$(gh api "repos/webselect/explorateur-mac/releases/tags/v$1" --jq '.assets[] | select(.name == "Explorateur.dmg") | .digest')
[[ "$SHA" =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "Version v$1 introuvable sur GitHub" >&2; exit 1; }
sed -i '' -E "s/^  version \".*\"/  version \"$1\"/; s/^  sha256 \".*\"/  sha256 \"${SHA#sha256:}\"/" Casks/explorateur.rb
git diff --quiet && { echo "Déjà à jour"; exit 0; }
git commit -qam "explorateur $1" && git push -q && echo "✓ explorateur $1"

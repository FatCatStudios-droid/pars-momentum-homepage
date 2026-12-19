#!/bin/sh
# Baut dist/ und veröffentlicht es auf GitHub Pages (Branch gh-pages) -> https://parsmomentum.com
set -e
cd "$(dirname "$0")"
./build.sh
echo "parsmomentum.com" > dist/CNAME
touch dist/.nojekyll
REMOTE=$(git remote get-url origin)
cd dist
rm -rf .git
git init -q -b gh-pages
git add -A
git commit -q -m "Seite veröffentlicht $(date '+%Y-%m-%d %H:%M')"
git push -q -f "$REMOTE" gh-pages
rm -rf .git
echo "Veröffentlicht. In 1-2 Minuten online."

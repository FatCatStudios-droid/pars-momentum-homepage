#!/bin/sh
# Erstellt den Upload-Ordner "dist" – nur die Dateien, die live gebraucht werden.
cd "$(dirname "$0")" && rm -rf dist && mkdir -p dist/assets/img dist/assets/audio
cp index.html impressum.html datenschutz.html dist/
cp -R assets/fonts assets/fonts.css assets/legal.css dist/assets/
cp assets/audio/*.m4a assets/audio/peaks.json dist/assets/audio/
for f in $(grep -ohE 'assets/img/[a-z0-9.-]+' index.html impressum.html datenschutz.html | sort -u); do cp "$f" dist/assets/img/; done
echo "dist erstellt: $(du -sh dist | cut -f1)"

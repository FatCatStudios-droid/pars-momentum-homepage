# PARS MOMENTUM – Homepage

Statische Website von Pars Momentum (Christof Unterberger, Cello · Christian Heidenbauer, Gitarre), live unter https://parsmomentum.com (Hosting: GitHub Pages, Branch `gh-pages`).

- `index.html` – die ganze Seite (CSS und JS inline), Englisch/Deutsch umschaltbar
- `impressum.html`, `datenschutz.html` – Rechtliches
- `assets/` – Schriften (selbst gehostet), Fotos, Hörbeispiele (`audio/*.m4a`, `peaks.json`)
- `build.sh` – baut den Ordner `dist/` (nur die benutzten Dateien)
- `deploy.sh` – baut und veröffentlicht `dist/` auf GitHub Pages (Branch `gh-pages`)
- `.claude/serve.py` – lokaler Vorschau-Server mit Range-Unterstützung (für das Spulen im Player)

Lokal ansehen: `python3 .claude/serve.py 8123 .` → http://localhost:8123

Fotos: Studio © Daniel Domig · Live © Wolfgang Wimmer. Musik und Fotos sind urheberrechtlich geschützt.

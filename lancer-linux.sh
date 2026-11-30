#!/bin/sh
# Mécanique céleste : lance un petit serveur local et ouvre la page.
# Ctrl+C pour arrêter.
cd "$(dirname "$0")" || exit 1
PORT=8000
echo "Mécanique céleste : http://localhost:$PORT (Ctrl+C pour arrêter)"
if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3 est introuvable : installez le paquet python3 puis relancez."
  exit 1
fi
(sleep 2; xdg-open "http://localhost:$PORT/" >/dev/null 2>&1) &
exec python3 -m http.server "$PORT" --bind 127.0.0.1

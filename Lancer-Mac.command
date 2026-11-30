#!/bin/bash
# Mécanique céleste : lance un petit serveur local et ouvre la page.
# Laisser cette fenêtre ouverte pendant l'utilisation. La fermer arrête le serveur.
cd "$(dirname "$0")" || exit 1
PORT=8000
echo
echo "  Mécanique céleste"
echo "  Adresse : http://localhost:$PORT"
echo "  Fermez cette fenêtre (ou Ctrl+C) pour arrêter."
echo
if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3 est introuvable. Installez-le depuis https://www.python.org puis relancez."
  read -r -p "Appuyez sur Entrée pour fermer."
  exit 1
fi
(sleep 2; open "http://localhost:$PORT/") &
python3 -m http.server "$PORT" --bind 127.0.0.1

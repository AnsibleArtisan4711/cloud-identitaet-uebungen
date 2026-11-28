#!/usr/bin/env bash
# Führt alle Modulskripte aus und schreibt die Ausgaben nach NN-name/beispiele/SKRIPT.ausgabe.txt.
# Dateien unter /tmp/ca08. Es läuft kein Entra ID, kein Microsoft 365 und kein Intune.
cd "$(dirname "$0")" || exit 1
for d in [0-9][0-9]-*/ [0-9][0-9]/; do
  [ -d "$d" ] || continue
  for s in "$d"*.sh; do
    [ -f "$s" ] || continue
    b=$(basename "$s" .sh); mkdir -p "${d}beispiele"
    bash "$s" 2>&1 | tr -d '\r' > "${d}beispiele/$b.ausgabe.txt"
    echo "$s -> $(wc -l < "${d}beispiele/$b.ausgabe.txt") Zeilen"
  done
done

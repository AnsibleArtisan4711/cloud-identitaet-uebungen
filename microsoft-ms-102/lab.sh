#!/usr/bin/env bash
# Gemeinsame Hilfen der Übungsreihe Microsoft 365 Administrator (Linux-Modelle). Nur im Testlabor ausführen.
# Alle Dateien liegen unter /tmp/ms12 und werden am Ende gelöscht.
# Hinweis: Es läuft KEIN Entra ID, KEIN Microsoft 365, KEIN Intune, KEIN Exchange Online und KEIN PowerShell. Die Skripte rechnen mit Python 3 an erfundenen Daten;
# Entra-, Graph- und PowerShell-Aussagen stehen nur in den Aufgaben als Fachwissen und sind nicht ausgeführt.
W=/tmp/ms12
step() { echo; echo "## $*"; }
cmd() { echo "\$ $*"; "$@" 2>&1; return $?; }
run() { echo "\$ $1"; bash -c "$1" 2>&1; return $?; }
lab_down() { rm -rf "$W"; }
lab_up() { lab_down >/dev/null 2>&1; mkdir -p "$W"; chmod 777 "$W"; cd "$W" || exit 1; }
trap 'lab_down >/dev/null 2>&1' EXIT

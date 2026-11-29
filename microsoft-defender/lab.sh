#!/usr/bin/env bash
# Gemeinsame Hilfen der Übungsreihe Microsoft Defender (Linux-Modelle). Nur im Testlabor ausführen.
# Alle Dateien liegen unter /tmp/df11 und werden am Ende gelöscht.
# Hinweis: Es läuft KEIN Microsoft Defender, KEIN Entra ID, KEIN Sentinel und KEIN KQL-Dienst. Die Skripte rechnen mit Python 3 (teils pandas) an erfundenen Tabellen;
# Defender-, KQL-, Graph- und PowerShell-Aussagen stehen nur in den Aufgaben als Fachwissen und sind nicht ausgeführt.
W=/tmp/df11
step() { echo; echo "## $*"; }
cmd() { echo "\$ $*"; "$@" 2>&1; return $?; }
run() { echo "\$ $1"; bash -c "$1" 2>&1; return $?; }
lab_down() { rm -rf "$W"; }
lab_up() { lab_down >/dev/null 2>&1; mkdir -p "$W"; chmod 777 "$W"; cd "$W" || exit 1; }
trap 'lab_down >/dev/null 2>&1' EXIT

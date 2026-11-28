#!/usr/bin/env bash
# Modul 7: Microsoft Teams Administration. Modelle mit Python 3 und erfundenen Daten: Struktur, Richtlinienzuweisung, Besprechungen, Nachrichten, Gäste, Apps, Telefonie, Gesprächsqualität. Es läuft kein Teams; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Teams-Architektur: Team, Kanal, Gruppe und Dateien (Zuordnung)"
python3 - <<'PY'
for a, b in [('Team', 'Microsoft-365-Gruppe als Grundlage'), ('Standardkanal', 'Ordner in der Dateiablage der Team-Website'), ('Chat', 'Nachrichten im Postfach der Beteiligten'), ('Privater Kanal', 'eigene Berechtigungen, eigene Website')]: print('%-15s -> %s' % (a, b))
PY
echo "Die Zuordnung ist Fachwissen und nicht gegen die aktuelle Dokumentation geprüft."
step "2. Richtlinien: Zuweisung an Benutzer und Vorrang (Modell: direkte Zuweisung vor Gruppe vor Standard)"
python3 - <<'PY'
def wirksam(b): return b.get('direkt') or b.get('gruppe') or 'Global (Standard)'
for n, b in [('anna', {'direkt': 'Besprechung-Streng'}), ('ben', {'gruppe': 'Besprechung-Vertrieb'}), ('cem', {})]: print('%-5s -> %s' % (n, wirksam(b)))
PY
echo "Vorrang und Zuweisungsarten echter Richtlinien wurden nicht geprüft; im Beispiel ist es eine Annahme."
step "3. Besprechungsrichtlinien: Lobby, Aufzeichnung und Freigabe (Prüfung gegen Soll)"
python3 - <<'PY'
soll = dict(lobby='extern', aufzeichnung=False, transkription=True); ist = dict(lobby='alle', aufzeichnung=False, transkription=True)
for k in soll: print('%-14s soll %-8s ist %-8s %s' % (k, soll[k], ist[k], 'ok' if soll[k] == ist[k] else 'ABWEICHUNG'))
PY
step "4. Nachrichtenrichtlinien: Wirkung auf Chat und externe Kommunikation (Tabelle)"
python3 - <<'PY'
for n, c, e in [('Standard', True, True), ('Praktikanten', True, False), ('Kiosk', False, False)]: print('%-13s Chat %-5s Externe %-5s' % (n, c, e))
PY
step "5. Gäste und externer Zugriff: Unterschied (Modell)"
python3 - <<'PY'
for a, b in [('Gastzugriff', 'Person wird Gast im Verzeichnis, sieht Teams und Dateien'), ('Externer Zugriff (Verbund)', 'Chat und Besprechung mit einer anderen Organisation, ohne Konto im eigenen Verzeichnis')]: print('%-27s %s' % (a, b))
PY
step "6. Apps: Berechtigungs- und Setup-Richtlinien (Entscheidungsmodell)"
python3 - <<'PY'
apps = [('Kalender-Plugin', 'Hersteller', True), ('Unbekannte App', 'unbekannt', False), ('Eigene Abteilungs-App', 'intern', True)]
for n, h, g in apps: print('%-22s Herkunft %-10s geprüft %-5s -> %s' % (n, h, g, 'zulassen' if g else 'sperren, bis geprüft'))
PY
step "7. Telefonie: Anschlussarten gegen Anforderungen (Auswahlmodell)"
python3 - <<'PY'
for n, bed in [('Kleine Außenstelle ohne eigene Telefonanlage', 'Anschluss vom Anbieter'), ('Bestehende Telefonanlage soll bleiben', 'Anbindung eigener Anlage'), ('Anbieter bietet Anbindung direkt an', 'Anbindung über den Anbieter')]: print('%-48s -> %s' % (n, bed))
print('Die Namen der Anschlussarten (Calling Plan, Direct Routing, Operator Connect) und ihre Voraussetzungen sind Fachwissen und nicht geprüft.')
PY
step "8. Gesprächsqualität: Messwerte bewerten (erfundene Messungen und Schwellen)"
python3 - <<'PY'
m = [('Büro', 20, 5, 1), ('Heimarbeit', 90, 35, 4)]
for n, lat, jit, verl in m: print('%-11s Verzögerung %3d ms, Jitter %2d ms, Verlust %d %% -> %s' % (n, lat, jit, verl, 'gut' if lat < 100 and jit < 30 and verl < 2 else 'prüfen'))
print('Die Schwellen sind Beispielwerte, nicht die Herstellerangaben.')
PY

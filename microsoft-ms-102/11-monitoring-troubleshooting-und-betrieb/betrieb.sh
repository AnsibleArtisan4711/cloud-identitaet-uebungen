#!/usr/bin/env bash
# Modul 11: Monitoring, Troubleshooting und Betrieb. Modelle mit Python 3 und erfundenen Daten: Dienststörungen, Berichte, Überwachungsprotokolle, Anmeldeprotokolle, Nachrichtenverfolgung, Besprechungsqualität, Dateisynchronisation, Betriebsabläufe. Es läuft kein Microsoft 365; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Dienstzustand und Mitteilungen: Auswirkung bewerten (erfundene Meldungen)"
python3 - <<'PY'
for n, art, betr in [('Mail verzögert', 'Störung', 'ja'), ('Neue Teams-Funktion', 'Änderung', 'nein'), ('Anmeldung langsam', 'Störung', 'nein')]: print('%-22s %-9s betrifft uns: %-4s -> %s' % (n, art, betr, 'Vorfall anlegen' if art == 'Störung' and betr == 'ja' else ('Änderung planen' if art == 'Änderung' else 'beobachten')))
PY
step "2. Nutzungsberichte: Aktivität und Annahme (Rechnung, erfundene Zahlen)"
python3 - <<'PY'
l = 1200; a = {'Mail': 1100, 'Teams': 900, 'OneDrive': 600}
for k, v in a.items(): print('%-9s aktiv %4d von %d (%.0f %%)' % (k, v, l, 100 * v / l))
PY
step "3. Überwachungsprotokoll: Administratoraktionen nachvollziehen (erfundene Einträge)"
python3 - <<'PY'
e = [('08:00', 'admin1', 'Postfachregel gesetzt', 'ben'), ('08:10', 'admin2', 'Rolle zugewiesen', 'cem'), ('08:12', 'admin2', 'Rolle zugewiesen', 'cem')]
for z in e: print(z)
import collections
for k, n in collections.Counter((u, a, z) for _, u, a, z in e).items():
    if n > 1: print('Doppelt ausgeführt:', k, 'x%d' % n)
PY
step "4. Anmeldeprotokoll: Fehlercodes systematisch lesen (erfundene Zeilen)"
python3 - <<'PY'
import collections
z = [('anna', 'ok'), ('ben', '50126'), ('ben', '50126'), ('cem', '53003')]
h = {'50126': 'Kennwort falsch (Beispielzuordnung)', '53003': 'durch Richtlinie blockiert (Beispielzuordnung)'}
for c, n in collections.Counter(c for _, c in z if c != 'ok').items(): print('%s x%d -> %s' % (c, n, h.get(c)))
PY
echo "Die Codes und ihre Bedeutung sind im Beispiel erfunden oder nicht geprüft; die Bedeutung echter Codes steht in der Dokumentation."
step "5. Nachrichtenverfolgung: Zustellstatus auswerten (erfundene Datei)"
cat > verfolgung.csv <<'C'
zeit,von,an,status
08:00,x@fremd.example,anna@lab.example,zugestellt
08:05,x@fremd.example,ben@lab.example,verzögert
08:10,y@lab.example,z@fremd.example,fehlgeschlagen
C
python3 - <<'PY'
import csv, collections
print(dict(collections.Counter(r['status'] for r in csv.DictReader(open('verfolgung.csv')))))
PY
step "6. Besprechungs- und Anrufqualität: Anteil schlechter Gespräche (erfundene Zahlen)"
python3 - <<'PY'
g = {'Büro': (1000, 20), 'Heimarbeit': (400, 60)}
for k, (a, s) in g.items(): print('%-11s %4d Gespräche, %3d schlecht (%.1f %%)' % (k, a, s, 100 * s / a))
PY
step "7. Dateisynchronisation und Freigaben: Fehlerbilder (Zuordnung)"
python3 - <<'PY'
for s, p in [('Datei lässt sich nicht synchronisieren', 'Name, Pfadlänge, Sperre durch Programm, Speicher'), ('Kein Zugriff nach Freigabe', 'Rechte der Bibliothek, eindeutige Berechtigung, Gastzugang'), ('Link funktioniert extern nicht', 'Freigabeebene der Website, Richtlinie, Linkart')]: print('%-38s -> %s' % (s, p))
PY
step "8. Betriebshandbuch: Vorlage für einen Standardablauf prüfen (Pflichtfelder)"
python3 - <<'PY'
r = dict(titel='Postfach wiederherstellen', ausloeser='Benutzer meldet Verlust', schritte=['Prüfen', 'Wiederherstellen'], pruefung='', eskalation='Mail-Team')
print('Fehlend:', [k for k, v in r.items() if not v] or 'nichts')
PY

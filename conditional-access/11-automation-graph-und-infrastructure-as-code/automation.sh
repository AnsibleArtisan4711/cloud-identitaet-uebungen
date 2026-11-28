#!/usr/bin/env bash
# Modul 11: Automation, Graph und Infrastructure as Code. Modelle mit Python 3 und erfundenen JSON-Daten: Richtlinien als Daten, Export und Sicherung, Prüfung gegen ein Schema, Vergleich von Soll und Ist, Änderungsprüfung auf Aussperrung, Rechte für Automatisierung, Zurückrollen. Es läuft kein Entra ID, kein Graph und kein PowerShell; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Graph-Modell: eine Richtlinie als JSON-Dokument (erfundene, vereinfachte Struktur)"
cat > policy.json <<'J'
{"name": "CA001-Alle-MFA", "zustand": "an", "benutzer": {"einschliessen": ["alle"], "ausschliessen": ["bg-1", "bg-2"]}, "apps": {"einschliessen": ["alle"]}, "gewaehren": ["mfa"]}
J
python3 -c "import json; p = json.load(open('policy.json')); print(sorted(p)); print('Ausgeschlossen:', p['benutzer']['ausschliessen'])"
echo "Die echte Graph-Struktur für Richtlinien unterscheidet sich (andere Feldnamen); sie wurde nicht gelesen. Das Modell zeigt nur, dass Richtlinien als Daten behandelbar sind."
step "2. Export und Sicherung: alle Richtlinien als Dateien mit Prüfsumme (Modell)"
python3 - <<'PY'
import json, hashlib, os
os.makedirs('export', exist_ok=True)
pol = {'CA001': {'zustand': 'an'}, 'CA070': {'zustand': 'an'}}
for k, v in pol.items(): open('export/%s.json' % k, 'w').write(json.dumps(v, sort_keys=True))
for f in sorted(os.listdir('export')): print(f, hashlib.sha256(open('export/' + f, 'rb').read()).hexdigest()[:12])
PY
step "3. Policy-as-Code: Datei gegen Regeln prüfen (Schema-Prüfung, erfundene Regeln)"
python3 - <<'PY'
import json, re
p = json.load(open('policy.json')); f = []
if not re.fullmatch(r'CA\d{3}-.+', p['name']): f.append('Name entspricht nicht dem Schema')
if p['zustand'] not in ('aus', 'bericht', 'an'): f.append('Zustand unbekannt')
if len(p['benutzer'].get('ausschliessen', [])) < 2: f.append('Notfallkonten fehlen')
print('Befunde:', f or 'keine')
PY
step "4. Soll gegen Ist: Abweichung (Drift) zwischen Datei und Tenant erkennen (Modell)"
python3 - <<'PY'
soll = {'CA001': 'an', 'CA070': 'an', 'CA090': 'an'}; ist = {'CA001': 'an', 'CA070': 'bericht', 'CA099': 'an'}
for k in sorted(set(soll) | set(ist)):
    s, i = soll.get(k), ist.get(k)
    print('%-6s soll %-8s ist %-8s %s' % (k, s, i, 'ok' if s == i else ('fehlt im Tenant' if i is None else ('nicht in der Datei' if s is None else 'ABWEICHUNG'))))
PY
step "5. Infrastructure as Code (Konzept): geplante Änderungen anzeigen, bevor sie angewendet werden (Plan-Modell)"
python3 - <<'PY'
soll = {'CA001': 'an', 'CA070': 'an'}; ist = {'CA001': 'an', 'CA070': 'bericht'}
for k in soll:
    if soll[k] != ist[k]: print('~ ändern: %s %s -> %s' % (k, ist[k], soll[k]))
print('Terraform und die zugehörigen Anbieter waren nicht installiert und wurden nicht ausgeführt.')
PY
step "6. Änderungsprüfung: sperrt die neue Richtlinie alle aus? (Test mit Beispielanmeldungen)"
python3 - <<'PY'
from ca_model import *
neu = [dict(name='CA110-Block-Alle', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren='block')]
proben = [dict(benutzer='bg-1', gruppen=[], app='Azure Portal'), dict(benutzer='anna', gruppen=['vertrieb'], app='Teams')]
for s in proben:
    s.update(plattform='windows', client='browser', ip='203.0.113.50'); print('%-6s -> %s' % (s['benutzer'], auswerten(neu, s)[0]))
print('Wenn das Notfallkonto blockiert wird, darf die Änderung nicht eingespielt werden.')
PY
step "7. Geheimnisse und Berechtigungen für die Automatisierung: Prüfliste (Modell)"
python3 - <<'PY'
r = {'Zugriff über Zertifikat oder verwaltete Identität statt Geheimnis': True, 'Berechtigung nur für Richtlinien lesen und schreiben': False, 'Geheimnisse im Tresor, nicht in Skripten': True, 'Aktionen werden protokolliert': True}
for k, v in r.items(): print('%-64s %s' % (k, 'ok' if v else 'PRÜFEN'))
PY
step "8. Zurückrollen: Zustand aus dem Export wiederherstellen und vergleichen (Modell)"
python3 - <<'PY'
import json
aktuell = {'CA070': 'bericht'}; export = json.loads('{"CA070": "an"}')
print('Aktuell:', aktuell, '-> Wiederherstellung aus Export:', export, '; Unterschied:', {k: (aktuell[k], export[k]) for k in export if aktuell.get(k) != export[k]})
PY

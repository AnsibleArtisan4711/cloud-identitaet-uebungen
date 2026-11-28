#!/usr/bin/env bash
# Modul 2: Identität, Benutzergruppen und privilegierter Zugriff. Modelle mit Python 3 (ca_model.py) und erfundenen Daten: Auswahl von Benutzern und Gruppen, Rollen, dynamische Gruppen, Gäste, befristete Rollen, Ausnahmen, Workload-Identitäten, Wirkung von Gruppenänderungen. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Benutzer- und Gruppen-Scope: einschließen und ausschließen (Ausschluss gewinnt)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA002-Vertrieb-MFA', zustand='an', benutzer=dict(einschliessen=['vertrieb'], ausschliessen=['bg-1']), apps=dict(einschliessen=['alle']), gewaehren=['mfa'])]
for b, g in [('anna', ['vertrieb']), ('bg-1', ['vertrieb']), ('ben', ['einkauf'])]:
    s = dict(benutzer=b, gruppen=g, app='Teams', plattform='windows', client='browser', ip='203.0.113.9'); print('%-6s -> %s' % (b, auswerten(p, s)[0]))
PY
step "2. Verzeichnisrollen: Richtlinie für privilegierte Rollen (Rollen als Bedingung, erfundene Rollenliste)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA010-Admins-PhishingResistent', zustand='an', benutzer=dict(einschliessen=['Globaler Administrator', 'Exchange-Administrator']), apps=dict(einschliessen=['alle']), gewaehren=['phishingresistent'])]
s = dict(benutzer='dora', gruppen=[], rollen=['Exchange-Administrator'], app='Azure Portal', plattform='windows', client='browser', ip='203.0.113.9', mfa_staerke='mfa')
print('Admin mit normaler MFA:', auswerten(p, s)[0]); s['mfa_staerke'] = 'phishingresistent'; print('mit phishingresistenter Methode:', auswerten(p, s)[0])
PY
echo "Welche Rollen als „privilegiert“ gelten, ist eine Entscheidung (Fachwissen); die Liste hier ist ein Beispiel."
step "3. Dynamische Gruppen: Regel gegen Benutzerattribute auswerten (kleines Regelmodell)"
python3 - <<'PY'
u = [dict(n='anna', abteilung='Vertrieb', typ='Mitglied'), dict(n='ben', abteilung='Einkauf', typ='Mitglied'), dict(n='gast1', abteilung='Vertrieb', typ='Gast')]
regel = lambda x: x['abteilung'] == 'Vertrieb' and x['typ'] == 'Mitglied'
print('Mitglieder der Gruppe (Abteilung = Vertrieb UND Typ = Mitglied):', [x['n'] for x in u if regel(x)])
PY
echo "Dynamische Gruppen werden zeitverzögert aktualisiert (Fachwissen); eine Richtlinie sieht Änderungen erst danach."
step "4. Gäste und B2B: Gästearten und passende Richtlinie (Zuordnungsmodell)"
python3 - <<'PY'
g = [('Partner-Mitarbeiter', 'B2B-Gast', 'MFA im Heimatverzeichnis oder bei uns (je nach Vereinbarung)'), ('Berater', 'B2B-Gast', 'MFA bei uns, Zugriff nur auf zwei Apps'), ('Interner Mitarbeiter', 'Mitglied', 'Standardrichtlinien')]
for r in g: print('%-22s %-10s %s' % r)
PY
step "5. Privileged Identity Management: befristete Rollenzuweisung und Wirkung auf die Richtlinie (Zeitmodell)"
python3 - <<'PY'
import datetime as d
akt = [('cem', 'Globaler Administrator', d.datetime(2026, 11, 28, 9, 0), d.datetime(2026, 11, 28, 17, 0))]
jetzt = d.datetime(2026, 11, 28, 18, 30)
for n, r, a, b in akt: print(n, r, 'aktiv' if a <= jetzt <= b else 'nicht mehr aktiv (Richtlinie für Rollen greift nicht mehr)')
PY
step "6. Ausnahmen sicher betreiben: Ausschlüsse mit Begründung und Ablauf prüfen (Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
heute = d.date(2026, 11, 28)
aus = [('CA001', 'svc-scanner', 'Altgerät ohne MFA', d.date(2027, 3, 1)), ('CA001', 'ben', '', None), ('CA002', 'tom', 'Projektende', d.date(2026, 10, 1))]
for p, w, grund, bis in aus:
    f = []
    if not grund: f.append('keine Begründung')
    if bis is None: f.append('kein Ablaufdatum')
    elif bis < heute: f.append('Ausnahme abgelaufen')
    print('%-6s %-12s %s' % (p, w, '; '.join(f) or 'ok'))
PY
step "7. Workload-Identitäten: Dienstprinzipale und Standortbindung (Prüfliste als Modell)"
python3 - <<'PY'
s = [('app-backup', 'Firmennetz', True), ('app-report', 'beliebig', False)]
for n, ort, zert in s: print('%-12s Standort %-10s Zertifikat statt Geheimnis: %-5s %s' % (n, ort, zert, 'ok' if ort != 'beliebig' and zert else 'PRÜFEN'))
PY
echo "Ob und wie Conditional Access auf Workload-Identitäten wirkt, ist Fachwissen und hier nicht nachgebaut; das Modell zeigt nur Prüfgedanken."
step "8. Fehler durch Gruppenänderungen und Tokens: Zeitlinie (Modell)"
python3 - <<'PY'
for t, e in [('09:00', 'Benutzer wird aus der Gruppe der Ausnahme entfernt'), ('09:01', 'Richtlinie gilt im nächsten Anmeldevorgang'), ('09:30', 'bestehendes Token noch gültig, bis es erneuert wird')]: print(t, e)
PY

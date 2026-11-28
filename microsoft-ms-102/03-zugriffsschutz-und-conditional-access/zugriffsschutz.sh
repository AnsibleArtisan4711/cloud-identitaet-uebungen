#!/usr/bin/env bash
# Modul 3: Zugriffsschutz und Conditional Access. Lernmodell ca_model.py (stark vereinfacht) mit erfundenen Richtlinien: Architektur, MFA-Strategie, Sicherheitsstandardeinstellungen gegen Richtlinien, Orte und Gerätestatus, Notfallkonten, Sitzungssteuerung, Test und Fehlersuche. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Architektur: Signale, Bedingungen und Controls in einer Richtlinie (Lernmodell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA001-Alle-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['mfa'])]
for m in (False, True):
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip='8.8.8.8', mfa_staerke='mfa' if m else 'kennwort'); print('MFA erbracht %-5s -> %s' % (m, auswerten(p, s)[0]))
PY
step "2. MFA-Strategie: risikobasiert statt immer (Rechnung der Aufforderungen, erfundene Zahlen)"
python3 - <<'PY'
n = 1200; tage = 20
print('Immer MFA: %d Aufforderungen im Monat' % (n * tage)); print('Nur bei Risiko oder außerhalb des Firmennetzes (15 %%): %d' % (n * tage * 0.15))
PY
echo "Eine Aufforderung bei jeder Anmeldung ist der Grenzfall; echte Häufigkeiten hängen von Sitzungsdauer und Richtlinien ab."
step "3. Sicherheitsstandardeinstellungen gegen Richtlinien: Wahl nach Merkmalen (Regelmodell)"
python3 - <<'PY'
for n, eig in [('Kleiner Tenant ohne Lizenz für Richtlinien', dict(lizenz=False, sonder=False)), ('Tenant mit Lizenz und Sonderregeln', dict(lizenz=True, sonder=True))]:
    print('%-44s -> %s' % (n, 'Richtlinien' if eig['lizenz'] and eig['sonder'] else 'Sicherheitsstandardeinstellungen'))
print('Beides gleichzeitig ist nicht vorgesehen (Fachwissen, nicht geprüft).')
PY
step "4. Benannte Orte und Gerätestatus: Zuordnung und Auswirkung (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA020-Extern-Compliant', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(orte_ausser=['Firmennetz']), gewaehren=['compliant'])]
for ip_, c in [('203.0.113.50', False), ('8.8.8.8', False), ('8.8.8.8', True)]:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip=ip_, geraet_compliant=c); print('%-14s konform %-5s -> %s' % (ip_, c, auswerten(p, s)[0]))
PY
step "5. Notfallkonten: Ausnahme in jeder Richtlinie prüfen (Prüfung, erfundene Richtlinien)"
python3 - <<'PY'
pol = {'CA001': ['bg-1', 'bg-2'], 'CA020': ['bg-1'], 'CA030': []}
for p, a in pol.items(): print('%-6s fehlt: %s' % (p, [b for b in ('bg-1', 'bg-2') if b not in a] or 'nichts'))
PY
step "6. Sitzungssteuerung: Anmeldehäufigkeit (Rechnung)"
python3 - <<'PY'
for t in (1, 7, 30, 90): print('Intervall %2d Tage -> %3d Aufforderungen je Benutzer und Jahr' % (t, 365 // t))
PY
step "7. Richtlinientest: Bericht-Modus gegen Durchsetzung (Modell)"
python3 - <<'PY'
from ca_model import *
for z in ('bericht', 'an'):
    p = [dict(name='CA050-Block-Legacy', zustand=z, benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(client=['legacy']), gewaehren='block')]
    s = dict(benutzer='ben', gruppen=[], app='Exchange', plattform='windows', client='legacy', ip='8.8.8.8'); print('%-8s -> %s' % (z, auswerten(p, s)))
PY
step "8. Fehlersuche: blockierte Anmeldung im Protokoll nachvollziehen (erfundene Zeilen)"
python3 - <<'PY'
z = [('ben', 'Exchange', 'IMAP', 'CA050-Block-Legacy', 'blockiert'), ('anna', 'Teams', 'Browser', 'CA001-Alle-MFA', 'MFA verlangt')]
for u, a, c, r, e in z: print('%-5s %-9s %-8s Richtlinie %-20s -> %s' % (u, a, c, r, e))
print('Ursache und Abhilfe: Richtlinie und Clientart im Protokoll lesen; Abhilfe laut Richtlinie, nicht durch Ausschluss auf Verdacht.')
PY

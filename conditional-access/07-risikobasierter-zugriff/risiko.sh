#!/usr/bin/env bash
# Modul 7: Risiko, Identity Protection und adaptive Richtlinien. Modelle mit Python 3 (ca_model.py) und erfundenen Daten: Benutzerrisiko gegen Anmelderisiko, Risikostufen, risikobasierte MFA, Kennwortänderung, Warnungen, Gäste, Ausnahmen. Es läuft kein Entra ID und keine Risikoerkennung; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Benutzerrisiko gegen Anmelderisiko: Unterschied und Anforderung (Gegenüberstellung)"
python3 - <<'PY'
for a, w, c in [('Anmelderisiko', 'diese Anmeldung wirkt verdächtig (z. B. ungewöhnlicher Ort)', 'MFA verlangen'), ('Benutzerrisiko', 'das Konto gilt als möglicherweise kompromittiert', 'Kennwortänderung verlangen oder sperren')]: print('%-14s %-62s -> %s' % (a, w, c))
PY
step "2. Risikostufen: Richtlinie ab einer Stufe (Modell mit niedrig, mittel, hoch)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA080-Anmelderisiko-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(anmelderisiko=['mittel', 'hoch']), gewaehren=['mfa'])]
for r in ['keins', 'niedrig', 'mittel', 'hoch']:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip='203.0.113.50', anmelderisiko=r); print('%-8s -> %s' % (r, auswerten(p, s)[0]))
PY
step "3. Risikobasierte MFA: normal ohne MFA im Firmennetz, bei Risiko mit MFA (Kombination, Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA060-MFA-ausserhalb', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(orte_ausser=['Firmennetz']), gewaehren=['mfa']),
     dict(name='CA080-Anmelderisiko-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(anmelderisiko=['mittel', 'hoch']), gewaehren=['mfa'])]
for a, r in [('203.0.113.50', 'keins'), ('203.0.113.50', 'hoch'), ('8.8.8.8', 'keins')]:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip=a, anmelderisiko=r); print('%-14s Risiko %-6s -> %s' % (a, r, auswerten(p, s)[0]))
PY
step "4. Kennwortänderung bei hohem Benutzerrisiko (Selbstbehebung, Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA081-Benutzerrisiko-Kennwort', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(benutzerrisiko=['hoch']), gewaehren=['mfa', 'kennwortaenderung'], modus='alle')]
s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip='203.0.113.50', benutzerrisiko='hoch', mfa_staerke='mfa')
print(auswerten(p, s)[0]); s['kennwort_geaendert'] = True; print(auswerten(p, s)[0])
PY
echo "Die Selbstbehebung setzt voraus, dass Selbstbedienung für Kennwörter eingerichtet ist (Fachwissen); sonst bleibt nur Blockieren und Helpdesk."
step "5. Warnungen aus Identity Protection: sortieren nach Risiko und Alter (erfundene Meldungen)"
python3 - <<'PY'
w = [('anna', 'hoch', 2), ('ben', 'niedrig', 30), ('cem', 'mittel', 5)]
rang = {'hoch': 0, 'mittel': 1, 'niedrig': 2}
for n, r, t in sorted(w, key=lambda x: (rang[x[1]], x[2])): print('%-6s Risiko %-8s offen seit %2d Tagen' % (n, r, t))
PY
step "6. Gäste und externe Risiken: Regeln für Gäste getrennt (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA090-Gaeste-Risiko-Block', zustand='an', benutzer=dict(einschliessen=['gaeste']), apps=dict(einschliessen=['alle']), bedingungen=dict(anmelderisiko=['hoch']), gewaehren='block')]
for g, r in [(['gaeste'], 'hoch'), (['gaeste'], 'niedrig'), (['vertrieb'], 'hoch')]:
    s = dict(benutzer='x', gruppen=g, app='Teams', plattform='windows', client='browser', ip='8.8.8.8', anmelderisiko=r); print('%-12s Risiko %-7s -> %s' % (g[0], r, auswerten(p, s)[0]))
PY
step "7. Risikobasierte Ausnahmen: befristet und begründet (Prüfung, Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
heute = d.date(2026, 11, 28)
for n, bis, grund in [('svc-scan', d.date(2027, 1, 31), 'Altgerät'), ('tom', d.date(2026, 9, 1), 'Reise')]: print('%-9s %s' % (n, 'abgelaufen seit %d Tagen' % (heute - bis).days if bis < heute else 'gültig, Grund: ' + grund))
PY
step "8. Fehlersuche Risiko: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Benutzer wird ständig zur MFA gezwungen', 'Risikodetail im Protokoll, Adresse, Gerät, Risiko zurücksetzen nach Prüfung'), ('Richtlinie greift nie', 'Lizenz, Risikostufen, Bericht-Modus, Benutzerumfang'), ('Konto zu Unrecht gesperrt', 'Ursache prüfen, Risiko bestätigen oder verwerfen, Kennwort ändern')]: print('%-42s -> %s' % (s, p))
PY

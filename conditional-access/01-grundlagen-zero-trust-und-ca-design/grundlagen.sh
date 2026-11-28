#!/usr/bin/env bash
# Modul 1: Grundlagen, Zero-Trust-Architektur und CA-Design. Modelle mit Python 3 und erfundenen Daten (ca_model.py): Signale, Bedingungen und Controls, Lebenszyklus, Namensschema, Break-Glass-Prüfung, Konflikte, Baseline. Es läuft kein Entra ID und kein Microsoft 365; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Signale, Bedingungen und Controls: Anmeldung gegen eine Richtlinie auswerten (Lernmodell)"
python3 - <<'PY'
from ca_model import *
pol = [dict(name='CA001-Alle-MFA', zustand='an', benutzer=dict(einschliessen=['alle'], ausschliessen=['bg-1']), apps=dict(einschliessen=['alle']), gewaehren=['mfa'])]
s = dict(benutzer='anna', gruppen=['vertrieb'], app='Exchange', plattform='windows', client='browser', ip='203.0.113.9')
print('ohne MFA :', auswerten(pol, s)[0]); s['mfa_staerke'] = 'mfa'; print('mit MFA  :', auswerten(pol, s)[0])
PY
echo "Eine Richtlinie wirkt erst nach der ersten Anmeldung (Kennwort); sie wertet Signale aus (wer, was, woher, welches Gerät) und verlangt Anforderungen oder blockiert. Das Modell vereinfacht stark."
step "2. Lizenzierung und Voraussetzungen: Checkliste (Fachwissen, nicht geprüft)"
python3 - <<'PY'
v = {'Entra-ID-Lizenz mit Conditional Access für die betroffenen Benutzer': True, 'Sicherheitsstandardeinstellungen abgeschaltet (sonst Konflikt)': True, 'Zwei Notfallkonten vorhanden': False, 'Bericht-Modus für den Start geplant': True}
for k, a in v.items(): print('%-72s %s' % (k, 'ok' if a else 'FEHLT'))
PY
echo "Welche Lizenz welche Funktion freischaltet, wurde nicht geprüft; die Lizenzbedingungen stehen bei Microsoft."
step "3. Lebenszyklus einer Richtlinie: Aus, Nur Bericht, An (Auswirkung auf dieselbe Anmeldung)"
python3 - <<'PY'
from ca_model import *
s = dict(benutzer='ben', gruppen=[], app='SharePoint', plattform='ios', client='browser', ip='192.0.2.5')
for z in ['aus', 'bericht', 'an']:
    p = [dict(name='CA010-Block-Sperrland', zustand=z, benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(orte=['Sperrland']), gewaehren='block')]
    print('%-8s -> %s %s' % (z, auswerten(p, s)[0], auswerten(p, s)[1]))
PY
step "4. Namensschema: Richtlinien nach Muster prüfen (CAnnn-Ziel-Bedingung-Control)"
python3 - <<'PY'
import re
n = ['CA001-Alle-Apps-MFA', 'CA010-Admins-PhishingResistent', 'neue richtlinie 2', 'CA011-Gaeste-MFA', 'Test_Max']
for x in n: print('%-34s %s' % (x, 'ok' if re.fullmatch(r'CA\d{3}-[A-Za-z0-9]+(-[A-Za-z0-9]+)+', x) else 'entspricht nicht dem Schema'))
PY
echo "Das Schema ist ein Beispiel; wichtig ist ein einheitliches, dokumentiertes Muster mit Nummer und Zweck."
step "5. Notfallkonten (Break-Glass): sind sie von allen Richtlinien ausgenommen? (Prüfung, erfundene Richtlinien)"
python3 - <<'PY'
pol = [('CA001', ['bg-1', 'bg-2']), ('CA002', ['bg-1']), ('CA003', [])]
for n, ex in pol: print('%-6s fehlt: %s' % (n, [b for b in ['bg-1', 'bg-2'] if b not in ex] or 'nichts'))
PY
echo "Notfallkonten werden aus (fast) allen Richtlinien ausgenommen und eng überwacht; die genaue Praxis (ein Konto ohne MFA oder mit phishingresistenter Methode) ist Fachwissen und nicht geprüft."
step "6. Richtlinienkonflikte: mehrere Richtlinien treffen zu (alle Anforderungen gelten, Block gewinnt)"
python3 - <<'PY'
from ca_model import *
pol = [dict(name='CA001-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['mfa']),
       dict(name='CA020-Compliant-Admins', zustand='an', benutzer=dict(einschliessen=['admins']), apps=dict(einschliessen=['alle']), gewaehren=['compliant']),
       dict(name='CA030-Block-Alt', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(client=['legacy']), gewaehren='block')]
s = dict(benutzer='cem', gruppen=['admins'], app='Azure Portal', plattform='windows', client='browser', ip='203.0.113.9', mfa_staerke='mfa')
print(auswerten(pol, s)); s['geraet_compliant'] = True; print(auswerten(pol, s)[0]); s['client'] = 'legacy'; print(auswerten(pol, s)[0])
PY
echo "Die Regel „alle zutreffenden Richtlinien müssen erfüllt werden, Block gewinnt“ ist Fachwissen und im Modell nachgebaut."
step "7. Erstes Zielbild: Baseline-Richtlinien und Abdeckung der Benutzergruppen (Rechnung)"
python3 - <<'PY'
b = {'MFA für alle': 'alle', 'Admins phishingresistent': 'admins', 'Alt-Authentifizierung blockieren': 'alle', 'Gäste MFA': 'gaeste'}
grp = {'alle': 1200, 'admins': 15, 'gaeste': 80}
for n, g in b.items(): print('%-34s Zielgruppe %-7s %4d Konten' % (n, g, grp[g]))
PY
step "8. Entwurf als Tabelle: Signal, Bedingung, Control je Richtlinie (zum Ausfüllen)"
python3 - <<'PY'
print('%-12s %-26s %-30s %s' % ('Nr.', 'Zielgruppe/Apps', 'Bedingung', 'Control'))
for r in [('CA001', 'Alle / alle Apps', 'immer', 'MFA'), ('CA010', 'Admins / Portale', 'immer', 'phishingresistente MFA'), ('CA030', 'Alle / alle Apps', 'Client = Legacy', 'Block')]: print('%-12s %-26s %-30s %s' % r)
PY

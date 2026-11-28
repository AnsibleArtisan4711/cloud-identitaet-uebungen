#!/usr/bin/env bash
# Modul 9: Betrieb, Monitoring, Protokolle und Fehlersuche. Modelle mit Python 3 (ca_model.py) und einem erfundenen Anmeldeprotokoll: Protokoll lesen, Bericht-Modus auswerten, What-If, Kennzahlen, Änderungsverfolgung, Gruppieren wie in KQL, Helpdesk-Fälle. Es läuft kein Entra ID und kein Log Analytics; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
cat > anmeldungen.csv <<'C'
zeit,benutzer,app,client,ip,ergebnis,richtlinie,fehler
08:01,anna,Teams,Browser,203.0.113.50,Erfolg,CA001,
08:05,ben,Exchange,IMAP,8.8.8.8,Fehler,CA070,53003
08:07,cem,Azure Portal,Browser,8.8.8.8,Fehler,CA012,53000
08:09,anna,SharePoint,Browser,203.0.113.50,Erfolg,CA001,
08:15,ben,Exchange,IMAP,8.8.8.8,Fehler,CA070,53003
08:30,dora,Teams,Mobile App,8.8.8.8,Erfolg,CA001,
08:41,cem,Azure Portal,Browser,8.8.8.8,Erfolg,CA012,
08:50,tom,Teams,Browser,192.0.2.9,Fehler,CA061,53003
C
step "1. Anmeldeprotokoll lesen: Fehler nach Richtlinie zählen (erfundene Zeilen, gruppiert wie in einer Abfrage)"
python3 - <<'PY'
import csv, collections
z = list(csv.DictReader(open('anmeldungen.csv')))
c = collections.Counter(r['richtlinie'] for r in z if r['ergebnis'] == 'Fehler'); print('Fehler je Richtlinie:', dict(c))
print('Betroffene Benutzer:', sorted({r['benutzer'] for r in z if r['ergebnis'] == 'Fehler'}))
PY
echo "Die Fehlernummern im Beispiel sind erfunden und nicht gegen die Microsoft-Fehlerliste geprüft."
step "2. Bericht-Modus auswerten: wer wäre blockiert worden, wenn die Richtlinie an wäre? (Modell)"
python3 - <<'PY'
from ca_model import *
benutzer = [('anna', '203.0.113.50', 'browser', True), ('ben', '8.8.8.8', 'legacy', False), ('cem', '8.8.8.8', 'browser', False)]
p = [dict(name='CA100-Compliant-Pflicht', zustand='bericht', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['compliant'])]
for b, a, c, comp in benutzer:
    s = dict(benutzer=b, gruppen=[], app='Teams', plattform='windows', client=c, ip=a, geraet_compliant=comp); print('%-5s %s' % (b, auswerten(p, s)[1] or 'keine Auswirkung'))
PY
step "3. What-If: Anmeldung durchspielen und wirksame Richtlinien anzeigen (Modell)"
python3 - <<'PY'
from ca_model import *
pol = [dict(name='CA001-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['mfa']),
       dict(name='CA070-Block-Legacy', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(client=['legacy']), gewaehren='block')]
s = dict(benutzer='ben', gruppen=[], app='Exchange', plattform='windows', client='legacy', ip='8.8.8.8')
print('Treffende Richtlinien:', [p['name'] for p in pol if trifft_zu(p, s)]); print('Ergebnis:', auswerten(pol, s))
PY
echo "Das Werkzeug „What If“ im Portal rechnet ähnlich, mit echten Richtlinien; hier ist nur das Prinzip nachgebaut."
step "4. Auswertung wie in einer Übersicht: Erfolg und Fehler je App und Anteil (Rechnung)"
python3 - <<'PY'
import csv, collections
z = list(csv.DictReader(open('anmeldungen.csv'))); a = collections.defaultdict(lambda: [0, 0])
for r in z: a[r['app']][r['ergebnis'] == 'Fehler'] += 1
for app, (ok, f) in a.items(): print('%-14s Erfolg %d Fehler %d Fehleranteil %.0f %%' % (app, ok, f, 100 * f / (ok + f)))
PY
step "5. Änderungsverfolgung: zwei Stände der Richtlinien vergleichen (Diff, erfundene Daten)"
python3 - <<'PY'
vorher = {'CA001': dict(zustand='an', ausschluss=['bg-1', 'bg-2']), 'CA070': dict(zustand='bericht', ausschluss=['bg-1'])}
nachher = {'CA001': dict(zustand='an', ausschluss=['bg-1', 'bg-2', 'tom']), 'CA070': dict(zustand='an', ausschluss=['bg-1'])}
for k in vorher:
    for f in vorher[k]:
        if vorher[k][f] != nachher[k][f]: print('%s: %s %s -> %s' % (k, f, vorher[k][f], nachher[k][f]))
PY
echo "Änderungen an Richtlinien stehen im Überwachungsprotokoll mit Benutzer und Zeitpunkt (Fachwissen); der Diff zeigt, was sich inhaltlich änderte."
step "6. KQL-Grundlagen als Modell: where, summarize, order (dieselbe Logik in Python)"
python3 - <<'PY'
import csv, collections
z = [r for r in csv.DictReader(open('anmeldungen.csv')) if r['ergebnis'] == 'Fehler']
c = collections.Counter(r['ip'] for r in z)
for ip_, n in c.most_common(): print('%-14s %d Fehler' % (ip_, n))
print('Entsprechung (Fachwissen, nicht ausgeführt): Tabelle | where Ergebnis == "Fehler" | summarize count() by IP | order by count desc')
PY
step "7. Helpdesk-Fälle: Symptom zu Prüfschritt und Eskalation"
python3 - <<'PY'
for s, p, e in [('Benutzer blockiert', 'Anmeldeprotokoll: Richtlinie und Fehlercode', 'Richtlinienverantwortlicher'), ('MFA schlägt fehl', 'Methode, Registrierung', 'Identitätsteam'), ('Nur eine App betroffen', 'App-ID, Richtlinie für diese App', 'App-Verantwortlicher')]: print('%-22s -> %-44s -> %s' % (s, p, e))
PY
step "8. Betriebskennzahlen: Abdeckung, Ausnahmen, Fehlerquote (Rechnung)"
python3 - <<'PY'
print('Abdeckung MFA: %.0f %% (1150 von 1200 Konten)' % (100 * 1150 / 1200)); print('Ausnahmen mit Ablauf: 6 von 9 = %.0f %%' % (100 * 6 / 9)); print('Fehlerquote Anmeldungen laut Beispielprotokoll: %.0f %%' % (100 * 4 / 8))
PY

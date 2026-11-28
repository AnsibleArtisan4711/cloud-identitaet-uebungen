#!/usr/bin/env bash
# Modul 5: Gerätezustand, Plattformen und Intune-Compliance. Modelle mit Python 3 (ca_model.py) und erfundenen Daten: Geräteidentität, Compliance-Regeln, Anforderung konform, hybrid eingebunden, Gerätefilter, Plattformbedingungen, App-Schutz, Fehlersuche. Es läuft kein Entra ID und kein Intune; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Geräteidentität: Registrierungsarten und Vertrauen (Zuordnung, Fachwissen)"
python3 - <<'PY'
for a, v in [('Registriert (privates Gerät)', 'niedrig'), ('Entra-eingebunden (Firmengerät, nur Cloud)', 'hoch'), ('Hybrid eingebunden (Firmengerät, lokales AD und Cloud)', 'hoch')]: print('%-58s Vertrauen %s' % (a, v))
PY
step "2. Compliance-Richtlinie: Gerätezustand gegen Regeln prüfen (erfundene Regeln und Geräte)"
python3 - <<'PY'
regeln = dict(min_os=10, festplatte_verschluesselt=True, schutz_aktiv=True)
g = [('pc-01', 11, True, True), ('pc-02', 9, True, True), ('mac-03', 14, False, True)]
for n, os_, enc, sch in g:
    f = []
    if os_ < regeln['min_os']: f.append('Betriebssystem zu alt')
    if not enc: f.append('Festplatte nicht verschlüsselt')
    if not sch: f.append('Schutz aus')
    print('%-7s %s' % (n, 'konform' if not f else 'NICHT KONFORM: ' + ', '.join(f)))
PY
step "3. Anforderung „konformes Gerät“: Zugriff je Gerät (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA040-Konformes-Geraet', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['SharePoint']), gewaehren=['compliant'])]
for n, c in [('pc-01', True), ('pc-02', False)]:
    s = dict(benutzer='anna', gruppen=[], app='SharePoint', plattform='windows', client='browser', ip='203.0.113.9', geraet_compliant=c); print('%-6s -> %s' % (n, auswerten(p, s)[0]))
PY
step "4. „Konform ODER hybrid eingebunden“: Auswahl mit ODER-Logik (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA041-Konform-oder-Hybrid', zustand='an', modus='eine', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['compliant', 'hybrid'])]
for c, h in [(True, False), (False, True), (False, False)]:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip='203.0.113.9', geraet_compliant=c, geraet_hybrid=h); print('konform %-5s hybrid %-5s -> %s' % (c, h, auswerten(p, s)[0]))
PY
echo "Die Wahl „eine der Anforderungen“ oder „alle Anforderungen“ ist eine Einstellung der Richtlinie (Fachwissen)."
step "5. Gerätefilter: Richtlinie nach Geräteeigenschaft ein- oder ausschließen (Regelmodell)"
python3 - <<'PY'
geraete = [dict(n='pc-01', modell='Laptop', besitzer='Firma'), dict(n='kiosk-1', modell='Kiosk', besitzer='Firma'), dict(n='privat-9', modell='Phone', besitzer='privat')]
print('Ausgeschlossen vom Gerätezwang (Modell = Kiosk):', [g['n'] for g in geraete if g['modell'] == 'Kiosk'])
PY
step "6. Plattformbedingungen: unterstützte und unbekannte Plattformen (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA050-Block-Unbekannte-Plattform', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(plattformen=['unbekannt']), gewaehren='block')]
for pf in ['windows', 'ios', 'unbekannt']:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform=pf, client='browser', ip='203.0.113.9'); print('%-10s -> %s' % (pf, auswerten(p, s)[0]))
PY
step "7. App-Schutzrichtlinien: Daten in Apps auf privaten Geräten schützen (Prüfliste)"
python3 - <<'PY'
r = {'Kopieren in private Apps verhindern': True, 'PIN für die App': True, 'Löschen der Firmendaten bei Verlust': False}
for k, v in r.items(): print('%-42s %s' % (k, 'gesetzt' if v else 'FEHLT'))
PY
step "8. Fehlersuche Geräte: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Gerät gilt als nicht konform', 'welche Regel, Zeitpunkt der letzten Synchronisation'), ('Zugriff trotz konformem Gerät verweigert', 'Geräte-ID im Anmeldeprotokoll, Browser (Zertifikat), Plattform'), ('Gerät erscheint doppelt', 'Registrierung gegen Einbindung, alte Einträge bereinigen')]: print('%-42s -> %s' % (s, p))
PY

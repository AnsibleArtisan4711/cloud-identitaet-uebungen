#!/usr/bin/env bash
# Modul 6: Netzwerk, Standort und Legacy-Authentifizierung. Modelle mit Python 3 (ca_model.py, ipaddress) und erfundenen Daten: benannte Orte, standortbasierte MFA, Blockieren nach Land, VPN-Auswirkung, Erkennung und Blockieren alter Protokolle, IPv6 und wechselnde Adressen. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Benannte Orte: Anmelde-Adressen den Orten zuordnen (Modell mit Dokumentationsadressen)"
python3 - <<'PY'
from ca_model import *
for a in ['203.0.113.50', '198.51.100.7', '192.0.2.9', '8.8.8.8']: print('%-14s -> %s' % (a, ort(a)))
PY
step "2. Standortbasierte MFA: im Firmennetz keine MFA, sonst MFA (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA060-MFA-ausserhalb', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(orte_ausser=['Firmennetz']), gewaehren=['mfa'])]
for a in ['203.0.113.50', '8.8.8.8']:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip=a); print('%-14s -> %s' % (a, auswerten(p, s)[0]))
PY
echo "Eine Ausnahme für das Firmennetz setzt Vertrauen in die Adresse; das ist nach dem Zero-Trust-Gedanken nur eingeschränkt sinnvoll (Fachwissen)."
step "3. Blockieren nach Land: Sperrland blockiert (Modell, erfundene Länderzuordnung)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA061-Block-Sperrland', zustand='an', benutzer=dict(einschliessen=['alle'], ausschliessen=['reisende']), apps=dict(einschliessen=['alle']), bedingungen=dict(orte=['Sperrland']), gewaehren='block')]
for b, g, a in [('anna', [], '192.0.2.9'), ('ben', ['reisende'], '192.0.2.9'), ('anna', [], '203.0.113.50')]:
    s = dict(benutzer=b, gruppen=g, app='Teams', plattform='windows', client='browser', ip=a); print('%-5s %-14s -> %s' % (b, a, auswerten(p, s)[0]))
PY
echo "Die Zuordnung Adresse zu Land stammt bei Microsoft von einem Datenbestand und ist nicht fehlerfrei (Fachwissen); hier ist sie erfunden."
step "4. VPN und Zero-Trust-Zugriff: die sichtbare Adresse ändert sich (Wirkung auf Ortsbedingungen)"
python3 - <<'PY'
from ca_model import *
for weg, a in [('direkt von zu Hause', '8.8.8.8'), ('über das Firmen-VPN', '203.0.113.50')]: print('%-24s sichtbare Adresse %-14s -> Ort %s' % (weg, a, ort(a)))
PY
step "5. Legacy-Authentifizierung erkennen: Anmeldeprotokoll nach Clientart auswerten (erfundene Zeilen)"
cat > anmeldungen.csv <<'C'
benutzer,client,erfolg
anna,Browser,ja
ben,IMAP,ja
ben,IMAP,ja
cem,Browser,ja
scanner,SMTP-Auth,ja
dora,Mobile App,ja
C
python3 - <<'PY'
import csv, collections
alt = {'IMAP', 'POP', 'SMTP-Auth', 'Exchange ActiveSync (alt)'}
c = collections.Counter(z['benutzer'] for z in csv.DictReader(open('anmeldungen.csv')) if z['client'] in alt); print('Anmeldungen mit alten Protokollen je Benutzer:', dict(c))
PY
step "6. Legacy-Authentifizierung blockieren: Wirkung zuerst im Bericht-Modus (Modell)"
python3 - <<'PY'
from ca_model import *
for z in ['bericht', 'an']:
    p = [dict(name='CA070-Block-Legacy', zustand=z, benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), bedingungen=dict(client=['legacy']), gewaehren='block')]
    s = dict(benutzer='ben', gruppen=[], app='Exchange', plattform='windows', client='legacy', ip='203.0.113.50'); print('%-8s -> %s' % (z, auswerten(p, s)))
PY
step "7. IPv6 und wechselnde Adressen: Netzbereiche statt Einzeladressen (Rechnung)"
python3 - <<'PY'
import ipaddress as ip
n = ip.ip_network('2001:db8:10::/48'); print('IPv6-Bereich', n, 'enthält', n.num_addresses, 'Adressen; Beispiel 2001:db8:10:5::1 im Bereich:', ip.ip_address('2001:db8:10:5::1') in n)
print('Wechselnde Adressen (Mobilfunk, Heimarbeit) lassen sich nicht sinnvoll als Einzelliste pflegen.')
PY
step "8. Fehlersuche Standort: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Benutzer im Büro wird nach MFA gefragt', 'sichtbare Adresse im Protokoll, Eintrag der benannten Orte, IPv6'), ('Reisender wird blockiert', 'Ausnahmegruppe, Ort laut Protokoll, befristete Freigabe'), ('Dienst mit altem Protokoll fällt aus', 'Anmeldeprotokoll Clientart, Ablösung planen, Ausnahme befristen')]: print('%-42s -> %s' % (s, p))
PY

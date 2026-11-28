#!/usr/bin/env bash
# Modul 4: Microsoft 365 Apps und Clientbereitstellung. Modelle mit Python 3 und erfundenen Daten; die Konfigurationsdatei wird als echte XML-Datei erzeugt und gelesen, aber nicht mit dem Bereitstellungswerkzeug ausgeführt. Es läuft kein Microsoft 365; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Apps-Architektur: Desktop-, Web- und mobile Apps (Zuordnung, Fachwissen)"
python3 - <<'PY'
for n, e in [('Desktop-Apps', 'volle Funktion, lokale Installation, Updates nötig'), ('Web-Apps', 'ohne Installation, Funktionsumfang kleiner'), ('Mobile Apps', 'Schutz über App-Richtlinien, begrenzter Umfang')]: print('%-14s %s' % (n, e))
PY
step "2. Konfigurationsdatei für die Bereitstellung erzeugen und prüfen (echte XML-Datei, nicht ausgeführt)"
python3 - <<'PY'
import xml.etree.ElementTree as ET
c = ET.Element('Configuration'); a = ET.SubElement(c, 'Add', Channel='MonthlyEnterprise', OfficeClientEdition='64')
p = ET.SubElement(a, 'Product', ID='O365ProPlusRetail'); ET.SubElement(p, 'Language', ID='de-de'); ET.SubElement(p, 'ExcludeApp', ID='Publisher')
ET.SubElement(c, 'Display', Level='None', AcceptEULA='TRUE')
ET.ElementTree(c).write('konfiguration.xml', encoding='utf-8', xml_declaration=True)
r = ET.parse('konfiguration.xml').getroot(); print('Kanal:', r.find('Add').get('Channel'), '| Sprache:', r.find('.//Language').get('ID'), '| ausgeschlossen:', [e.get('ID') for e in r.iter('ExcludeApp')])
PY
echo "Die Namen der Elemente und Werte folgen dem Fachwissen und wurden nicht gegen das echte Werkzeug oder dessen Schema geprüft."
step "3. Update-Kanäle: Rhythmus gegen Stabilität (Rechnung, erfundene Werte)"
python3 - <<'PY'
for n, t in [('Aktuell', 30), ('Monatlich Enterprise', 30), ('Halbjährlich', 180)]: print('%-22s Funktionsupdates etwa alle %3d Tage' % (n, t))
print('Pilotring zuerst, dann breiter Ring (Fachwissen).')
PY
step "4. Zentrale Office-Richtlinien: Einstellung gegen Sicherheit abgleichen (Prüfung)"
python3 - <<'PY'
s = {'Makros aus dem Internet blockieren': True, 'Add-ins nur genehmigte': False, 'Automatische Updates': True}
for k, v in s.items(): print('%-40s %s' % (k, 'gesetzt' if v else 'FEHLT'))
PY
step "5. Add-ins und Makros: Inventar bewerten (erfundene Add-ins)"
python3 - <<'PY'
for n, sig, herk in [('Berichts-Add-in', True, 'Hersteller'), ('Altes Makro-Tool', False, 'unbekannt'), ('CRM-Add-in', True, 'Hersteller')]: print('%-18s signiert %-5s Herkunft %-10s -> %s' % (n, sig, herk, 'zulassen' if sig and herk == 'Hersteller' else 'prüfen'))
PY
step "6. App-Zuweisung per Verwaltung: Installationsstatus je Gerät (erfundene Zahlen)"
python3 - <<'PY'
s = {'installiert': 940, 'ausstehend': 40, 'fehlgeschlagen': 20}; g = sum(s.values())
for k, v in s.items(): print('%-15s %4d (%.1f %%)' % (k, v, 100 * v / g))
PY
step "7. Aktivierung auf gemeinsam genutzten Geräten: Szenario zu Verfahren (Regelmodell)"
python3 - <<'PY'
for n, g in [('Persönlicher Laptop', False), ('Virtueller Desktop mit vielen Benutzern', True)]: print('%-42s -> %s' % (n, 'Aktivierung für gemeinsam genutzte Geräte' if g else 'normale Benutzeraktivierung'))
PY
step "8. Client-Fehlersuche: Fehlerbild zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Installation bricht ab', 'Installationsprotokoll, Platz, Proxy, Konfigurationsdatei'), ('App meldet nicht lizenziert', 'Lizenz des Benutzers, Aktivierungsstatus, Anzahl Geräte'), ('Update schlägt fehl', 'Kanal, Netzwerkzugang zum Updatedienst, Neustart ausstehend')]: print('%-30s -> %s' % (s, p))
PY

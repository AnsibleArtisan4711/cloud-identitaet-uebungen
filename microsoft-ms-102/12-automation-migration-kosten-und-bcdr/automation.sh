#!/usr/bin/env bash
# Modul 12: Automation, Migration, Kosten und BCDR sowie Abschlussprojekt. Modelle mit Python 3 und erfundenen Daten: Skriptmuster mit Protokoll, API-Abfragen als JSON, Wiederholbarkeit, Konfiguration als Datei, Migrationsplan, Lizenzoptimierung, Wiederherstellung, Abschlusskonzept. Es läuft kein Microsoft 365, kein Graph und kein PowerShell; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Skripte für Microsoft 365: Module und Zugang (Konzept, nicht ausgeführt)"
python3 - <<'PY'
for a, b in [('Exchange Online', 'eigenes Modul, Anmeldung mit Administratorkonto oder Zertifikat'), ('Teams', 'eigenes Modul'), ('Graph', 'Modul oder direkte Abfragen über die Schnittstelle')]: print('%-16s %s' % (a, b))
print('PowerShell war nicht installiert; die Namen der Module und Befehle sind Fachwissen und nicht geprüft.')
PY
step "2. Graph-Grundlagen: Antwort einer Abfrage als JSON lesen (erfundene Antwort)"
python3 - <<'PY'
import json
a = json.loads('{"value": [{"displayName": "Anna Muster", "accountEnabled": true}, {"displayName": "Ben Beispiel", "accountEnabled": false}]}')
for u in a['value']: print('%-14s aktiv: %s' % (u['displayName'], u['accountEnabled']))
print('Berechtigungen für Abfragen: so wenige wie möglich (Fachwissen). Die Struktur der echten Antworten wurde nicht geprüft.')
PY
step "3. Muster für wiederholbare Aufgaben: Skript mit Probelauf und Protokoll (echtes Protokoll im Modell)"
python3 - <<'PY'
import datetime as d
konten = [('anna', True), ('ben', False), ('cem', True)]
log = []
for n, aktiv in konten:
    if aktiv: log.append('%s %s Lizenz geprüft: ok' % ('2026-11-28', n))
    else: log.append('%s %s übersprungen: Konto gesperrt' % ('2026-11-28', n))
print('\n'.join(log))
print('Probelauf: es wurde nichts geändert, nur protokolliert.')
PY
step "4. Konfiguration als Datei: Soll gegen Ist vergleichen (Modell)"
python3 - <<'PY'
soll = {'MFA': 'an', 'Gastfreigabe': 'bestehende Gäste', 'Aufbewahrung': '7 Jahre'}; ist = {'MFA': 'an', 'Gastfreigabe': 'jeder', 'Aufbewahrung': '7 Jahre'}
for k in soll: print('%-14s soll %-18s ist %-18s %s' % (k, soll[k], ist[k], 'ok' if soll[k] == ist[k] else 'ABWEICHUNG'))
PY
step "5. Migrationsplanung: Reihenfolge nach Abhängigkeiten (echte Sortierung)"
python3 - <<'PY'
import graphlib
abh = {'Identität': set(), 'Mail': {'Identität'}, 'Dateien': {'Identität'}, 'Teams': {'Identität', 'Dateien'}, 'Geräte': {'Identität'}}
print(list(graphlib.TopologicalSorter(abh).static_order()))
PY
step "6. Kosten und Lizenzen: ungenutzte Lizenzen (Rechnung, erfundene Zahlen und Preise)"
python3 - <<'PY'
gek = 1300; aktiv = 1200; preis = 20.0
print('Gekauft %d, aktiv %d, ungenutzt %d -> %.0f EUR im Monat, %.0f EUR im Jahr' % (gek, aktiv, gek - aktiv, (gek - aktiv) * preis, (gek - aktiv) * preis * 12))
PY
echo "Preise sind erfunden; echte Preise und Bedingungen stehen bei Microsoft und im Vertrag (nicht geprüft)."
step "7. Sicherung und Wiederherstellung: Fristen gegenüber Anforderungen (Vergleich)"
python3 - <<'PY'
for d, anf, ist in [('Postfächer', 30, 30), ('Dateien', 90, 93), ('Teams-Nachrichten', 30, 14)]: print('%-18s gefordert %3d Tage, vorhanden %3d Tage -> %s' % (d, anf, ist, 'ok' if ist >= anf else 'LÜCKE'))
print('Welche Wiederherstellung der Dienst selbst bietet und welche Fristen gelten, wurde nicht geprüft.')
PY
step "8. Abschlussprojekt: Gliederung eines Betriebs- und Sicherheitskonzepts (Vorlage mit Prüfung)"
python3 - <<'PY'
k = {'Architektur': True, 'Identität und Zugriff': True, 'Dienste': True, 'Geräte': True, 'Sicherheit': True, 'Compliance': False, 'Betrieb': True, 'Migration und Kosten': False, 'Wiederanlauf': False}
print('Fertig: %d von %d Kapiteln' % (sum(k.values()), len(k))); print('Offen:', [n for n, v in k.items() if not v])
PY

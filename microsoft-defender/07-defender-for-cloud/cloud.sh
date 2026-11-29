#!/usr/bin/env bash
# Modul 7: Defender for Cloud. Echt: Auswertung erfundener Ressourcenlisten (JSON) und Policy-Zuordnungen; es läuft kein Azure.
. "$(dirname "$0")/../lab.sh"
lab_up
cat > ressourcen.json <<'J'
[{"name":"vm-web-01","typ":"VM","plan":true,"agent":true},{"name":"vm-db-01","typ":"VM","plan":true,"agent":false},{"name":"stor-backup","typ":"Storage","plan":false,"agent":null},{"name":"kv-geheim","typ":"KeyVault","plan":true,"agent":null}]
J
step "1. CSPM und CWPP: Haltung (Konfiguration) und Workload-Schutz (Laufzeit) unterscheiden (Zuordnung)"
python3 - <<'PY'
for a, k in [('Speicher öffentlich zugänglich', 'CSPM (Konfiguration)'), ('Schadcode auf VM', 'CWPP (Laufzeit)'), ('Fehlende Verschlüsselung', 'CSPM (Konfiguration)'), ('Verdächtiger Prozess im Container', 'CWPP (Laufzeit)')]: print('%-36s -> %s' % (a, k))
PY
step "2. Onboarding: Abdeckung je Ressource aus der Liste berechnen (echte Auswertung)"
python3 - <<'PY'
import json
r = json.load(open('ressourcen.json')); mit = [x for x in r if x['plan']]
print('Ressourcen %d, mit Schutzplan %d (%.0f %%)' % (len(r), len(mit), 100 * len(mit) / len(r)))
print('Ohne Plan:', [x['name'] for x in r if not x['plan']])
PY
step "3. Secure Score und Empfehlungen: Rangfolge nach Punktgewinn je Aufwand (Rechnung)"
python3 - <<'PY'
e = [('Speicher nicht öffentlich', 6, 1), ('MFA für Besitzer', 10, 2), ('Agent auf allen VMs', 4, 3)]
for n, p, a in sorted(e, key=lambda x: -x[1] / x[2]): print('%-28s +%2d Punkte Aufwand %d -> %.1f je Aufwand' % (n, p, a, p / a))
PY
step "4. Defender-Pläne: Plan nach Ressourcentyp und Risiko wählen (Regelmodell)"
python3 - <<'PY'
for t, krit in [('Server', 'hoch'), ('Speicher', 'mittel'), ('Datenbank', 'hoch'), ('KeyVault', 'hoch')]: print('%-10s Kritikalität %-7s -> Plan %s' % (t, krit, 'aktivieren' if krit == 'hoch' else 'aktivieren, wenn Daten sensibel'))
PY
step "5. Agenten und Datenquellen: Lücken in der Telemetrie finden (echte Auswertung)"
python3 - <<'PY'
import json
for x in json.load(open('ressourcen.json')):
    if x['typ'] == 'VM': print('%-10s Agent: %s' % (x['name'], 'ok' if x['agent'] else 'FEHLT -> keine Server-Telemetrie'))
PY
step "6. Cloud-Alarme: Alarm mit XDR-Vorfall verknüpfen (Modell)"
python3 - <<'PY'
cl = [('vm-web-01', 'Verdächtiger Prozess'), ('vm-web-01', 'Zugriff von bösartiger IP')]
print('%d Alarme betreffen dieselbe Ressource -> in einen Vorfall gruppieren: %s' % (len(cl), cl[0][0]))
PY
step "7. DevSecOps: Risiken in Infrastruktur-Vorlagen früh finden (echte Mustersuche)"
cat > main.tf <<'T'
resource "storage" "b" { public_access = true }
resource "vm" "w" { admin_password = "Winter2026!" }
T
grep -nE "public_access = true|admin_password" main.tf | sed 's/= "[^"]*"/= "***"/'
step "8. Fehlersuche: Connector, Agent-Gesundheit und Richtlinienzuweisung (Prüfreihenfolge)"
python3 - <<'PY'
for n, conn, agent, pol in [('Abo A', True, True, True), ('Abo B', False, True, True), ('Abo C', True, True, False)]: print('%-6s -> %s' % (n, 'keine Ursache' if conn and agent and pol else ('Connector fehlt' if not conn else 'Richtlinie nicht zugewiesen')))
PY

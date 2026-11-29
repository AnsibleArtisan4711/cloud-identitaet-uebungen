#!/usr/bin/env bash
# Modul 2: Defender for Endpoint. Modelle mit erfundenen Geräten und Ereignissen (pandas/Python); Prozessbaum wird echt aus Daten aufgebaut. Es läuft kein Defender.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Architektur: Sensor, Cloud-Dienst und Portal - Datenweg als Kette (Modell)"
echo "Gerät (Sensor) -> Telemetrie -> Cloud-Dienst (Analyse) -> Portal (Alarme, Maßnahmen) -> Maßnahme zurück zum Gerät"
python3 - <<'PY'
for p, u in [('Windows 11', 'ja'), ('Windows Server 2022', 'ja'), ('macOS', 'Plattformabhängig'), ('Linux', 'Plattformabhängig')]: print('%-20s Sensorunterstützung im Modell: %s (nicht geprüft)' % (p, u))
PY
step "2. Onboarding: Methoden nach Gerätebestand wählen und Pilot planen (Regelmodell)"
python3 - <<'PY'
for n, g, v in [('Büro-PCs', 800, 'Intune'), ('Server', 60, 'Skript/GPO'), ('Fertigungs-PCs', 40, 'manuell/Skript')]: print('%-16s %4d Geräte -> %s, Pilot mit %d Geräten' % (n, g, v, max(5, g // 20)))
PY
step "3. Next-Generation Protection: Einstellungsprüfung gegen Soll (erfundene Geräteeinstellungen)"
python3 - <<'PY'
soll = {'Cloudschutz': True, 'Echtzeitschutz': True, 'Manipulationsschutz': True}
for g, ist in [('PC-01', dict(Cloudschutz=True, Echtzeitschutz=True, Manipulationsschutz=True)), ('PC-02', dict(Cloudschutz=False, Echtzeitschutz=True, Manipulationsschutz=False))]:
    print('%-6s Abweichungen: %s' % (g, [k for k in soll if ist[k] != soll[k]] or 'keine'))
PY
step "4. Attack Surface Reduction: Audit- gegen Blockmodus - Wirkung auf erfundene Ereignisse"
python3 - <<'PY'
ereignisse = [('Office startet Skript', 'Regel 1'), ('Office startet Skript', 'Regel 1'), ('Installer startet Prozess', 'Regel 2'), ('Office startet Skript', 'Regel 1')]
import collections
c = collections.Counter(r for _, r in ereignisse)
for r, n in c.items(): print('%-8s %d Ereignisse im Audit -> bei Block: %d Benutzer betroffen -> %s' % (r, n, n, 'erst Ausnahmen klären' if n >= 3 else 'kann geblockt werden'))
PY
step "5. EDR und Alerts: Prozessbaum aus Ereignissen aufbauen (echte Auswertung erfundener Daten)"
python3 - <<'PY'
ev = [(100, 1, 'explorer.exe'), (200, 100, 'winword.exe'), (300, 200, 'powershell.exe -enc ...'), (400, 300, 'rclone.exe copy ... 203.0.113.9')]
by = {p: (pp, n) for p, pp, n in ev}
def zeige(pid, tiefe=0):
    print('  ' * tiefe + by[pid][1])
    for p, (pp, n) in by.items():
        if pp == pid: zeige(p, tiefe + 1)
zeige(100)
print('Auffällig: Office startet PowerShell mit kodiertem Befehl, danach Kopierwerkzeug zu externer Adresse.')
PY
step "6. Automated Investigation: Ergebnisse bewerten und Freigabemodell wählen (Regelmodell)"
python3 - <<'PY'
for n, urteil, auto in [('Datei A', 'bösartig', 'automatisch bereinigen'), ('Datei B', 'verdächtig', 'Freigabe durch Analyst'), ('Datei C', 'sauber', 'keine Aktion')]: print('%-8s %-11s -> %s' % (n, urteil, auto))
PY
step "7. Isolation und Live Response: Maßnahme, Wirkung und Audit-Eintrag (Modell)"
python3 - <<'PY'
import datetime
print('Gerät isolieren: keine Netzverbindungen außer zum Dienst; Nutzer verliert Arbeitsfähigkeit -> nur nach Abwägung.')
print('Audit-Eintrag (Modell):', {'zeit': str(datetime.datetime(2026, 11, 29, 10, 15)), 'analyst': 'anna', 'aktion': 'isolieren', 'gerät': 'PC-01', 'grund': 'Verdacht Exfiltration'})
PY
step "8. Fehlersuche: Onboarding-Status, Sensor-Gesundheit und Netzwerk prüfen (Prüfreihenfolge)"
python3 - <<'PY'
def pruefe(g):
    for n, ok in [('Richtlinie angekommen', g['pol']), ('Dienst läuft', g['dienst']), ('Dienst-URL erreichbar', g['netz']), ('Zeit stimmt', g['zeit'])]:
        if not ok: return 'Ursache: ' + n + ' nicht erfüllt'
    return 'keine Ursache gefunden'
for g in [dict(pol=True, dienst=True, netz=False, zeit=True), dict(pol=False, dienst=True, netz=True, zeit=True)]: print(g, '->', pruefe(g))
PY

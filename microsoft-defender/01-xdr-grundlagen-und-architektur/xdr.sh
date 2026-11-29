#!/usr/bin/env bash
# Modul 1: Defender-XDR-Grundlagen. Python-Modelle mit erfundenen Daten; es läuft kein Microsoft Defender.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. XDR-Überblick: Signale aus fünf Bereichen zu einem Vorfall korrelieren (Modell, erfundene Alarme)"
python3 - <<'PY'
al = [('Endpunkt', 'Verdächtiger Prozess auf PC-01', 'anna'), ('E-Mail', 'Phishing-Mail zugestellt an anna', 'anna'), ('Identität', 'Ungewöhnliche Anmeldung anna', 'anna'), ('Apps', 'OAuth-App mit Mailzugriff', 'ben'), ('Cloud', 'Speicherkonto öffentlich', '-')]
by = {}
for b, t, u in al: by.setdefault(u, []).append((b, t))
for u, l in by.items(): print('%-5s %d Alarm(e) -> %s' % (u, len(l), 'EIN Vorfall (Korrelation über das Konto)' if len(l) > 1 else 'einzelner Alarm'))
PY
step "2. Einheitliches Portal: Arbeitsbereiche den Aufgaben zuordnen (Zuordnung)"
python3 - <<'PY'
for a, w in [('Vorfall bearbeiten', 'Incidents und Alerts'), ('Verhalten suchen', 'Advanced Hunting'), ('Schwachstellen ansehen', 'Exposure Management / Schwachstellenverwaltung'), ('Regel für Erkennung', 'Custom Detection')]: print('%-24s -> %s' % (a, w))
PY
step "3. Pre-Breach und Post-Breach: Maßnahmen der Phase zuordnen (Regelmodell)"
python3 - <<'PY'
for m, p in [('Schwachstelle patchen', 'Pre-Breach'), ('Härtungsempfehlung umsetzen', 'Pre-Breach'), ('Alarm untersuchen', 'Post-Breach'), ('Gerät isolieren', 'Post-Breach')]: print('%-28s %s' % (m, p))
PY
step "4. Lizenzierung und Komponenten: Funktionsumfang je Paket (erfundene Pakete, keine echten Lizenzen)"
python3 - <<'PY'
pk = {'Paket Basis': {'Endpoint'}, 'Paket Plus': {'Endpoint', 'Office365', 'Identity'}, 'Paket Voll': {'Endpoint', 'Office365', 'Identity', 'CloudApps', 'Cloud'}}
bed = {'Endpoint', 'Office365', 'Identity', 'CloudApps'}
for n, f in pk.items(): print('%-12s deckt %d von %d Anforderungen ab; fehlt: %s' % (n, len(f & bed), len(bed), sorted(bed - f) or '-'))
PY
step "5. Tenant- und Rollenmodell: Aufgaben mit minimalen Rechten zuordnen (Modell)"
python3 - <<'PY'
rollen = {'SOC Tier 1': ['Alarme ansehen'], 'SOC Tier 2': ['Alarme ansehen', 'Geräte isolieren'], 'Sicherheitsadmin': ['Richtlinien ändern'], 'Globaler Admin': ['alles']}
for a in ['Alarme ansehen', 'Geräte isolieren', 'Richtlinien ändern']:
    print('%-20s kleinste Rolle: %s' % (a, [r for r, f in rollen.items() if a in f or 'alles' in f][0]))
PY
step "6. Datenfluss und Signale: Signalqualität aus Vollständigkeit und Aktualität berechnen (Rechnung)"
python3 - <<'PY'
for q, voll, alter_min in [('Endpunkt-Sensor', 0.98, 5), ('E-Mail-Telemetrie', 0.95, 15), ('Identität (DC-Sensor)', 0.60, 240)]:
    print('%-24s Vollständigkeit %3.0f %%  Alter %3d Min -> %s' % (q, voll * 100, alter_min, 'gut' if voll >= 0.9 and alter_min <= 30 else 'Signalqualität prüfen'))
PY
step "7. Rolloutstrategie: Wellen mit Pilotgruppe planen und Auswirkung schätzen (Rechnung)"
python3 - <<'PY'
wellen = [('Pilot IT', 20), ('Welle 1 Verwaltung', 180), ('Welle 2 Vertrieb', 400), ('Welle 3 Rest', 900)]
s = 0
for n, g in wellen: s += g; print('%-20s +%4d Geräte, gesamt %4d (%4.1f %%)' % (n, g, s, 100 * s / 1500))
PY
step "8. Zielarchitektur: Baseline für Hybrid und Cloud als Prüfliste (Modell)"
python3 - <<'PY'
soll = ['Endpunkte onboarded', 'Mail-Schutz aktiv', 'DC-Sensoren installiert', 'Cloud-Apps verbunden', 'Cloud-Abonnements verbunden', 'Rollen getrennt', 'Berichte geplant']
ist = {'Endpunkte onboarded', 'Mail-Schutz aktiv', 'Rollen getrennt'}
for s_ in soll: print('[%s] %s' % ('x' if s_ in ist else ' ', s_))
print('Erfüllt: %d von %d' % (len(ist), len(soll)))
PY

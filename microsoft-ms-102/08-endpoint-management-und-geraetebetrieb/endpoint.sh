#!/usr/bin/env bash
# Modul 8: Endpoint Management und Gerätebetrieb. Modelle mit Python 3 und erfundenen Daten: Verwaltungsarten, Enrollment, Compliance, Einstellungen, Baselines, Updateringe, App-Schutz, Fehlersuche. Es läuft kein Intune und keine Autopilot-Bereitstellung; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Verwaltungsarten: Gerät verwalten oder nur Apps schützen? (Regelmodell)"
python3 - <<'PY'
for n, firma in [('Firmenlaptop', True), ('Privates Handy', False)]: print('%-15s -> %s' % (n, 'Geräteverwaltung (MDM)' if firma else 'App-Schutz (MAM)'))
PY
step "2. Enrollment: Verfahren nach Szenario (Entscheidungstabelle)"
python3 - <<'PY'
for s, v in [('Neues Firmengerät direkt vom Händler', 'automatische Bereitstellung'), ('Vorhandenes Gerät, Benutzer meldet selbst an', 'Selbstanmeldung über das Firmenportal'), ('Viele Geräte gleichzeitig in der Zentrale', 'Massenanmeldung')]: print('%-48s -> %s' % (s, v))
PY
echo "Die genauen Verfahren und Voraussetzungen wurden nicht geprüft."
step "3. Compliance-Richtlinie: Gerätezustand gegen Regeln (erfundene Geräte)"
python3 - <<'PY'
regel = dict(min_os=10, verschluesselt=True, pin=True)
for n, os_, v, p in [('pc-01', 11, True, True), ('pc-02', 8, True, True), ('mac-03', 14, False, True)]:
    f = []
    if os_ < regel['min_os']: f.append('Betriebssystem zu alt')
    if regel['verschluesselt'] and not v: f.append('nicht verschlüsselt')
    print('%-7s %s' % (n, 'konform' if not f else 'NICHT KONFORM: ' + ', '.join(f)))
PY
step "4. Konfigurationsprofile: Einstellung je Gruppe, Konflikte erkennen (Modell)"
python3 - <<'PY'
p = [('Profil A', 'Bildschirmsperre', 5), ('Profil B', 'Bildschirmsperre', 15), ('Profil B', 'USB-Sperre', 'an')]
w = {}
for n, k, v in p: w.setdefault(k, []).append((n, v))
for k, v in w.items(): print('%-17s %s' % (k, v if len(v) == 1 else 'KONFLIKT %s' % v))
PY
step "5. Sicherheitsbaselines: Abweichung von der Vorlage (Prüfung, erfundene Einstellungen)"
python3 - <<'PY'
vorlage = {'Firewall': 'an', 'Autoplay': 'aus', 'Anmeldung ohne Kennwort': 'aus'}; ist = {'Firewall': 'an', 'Autoplay': 'an', 'Anmeldung ohne Kennwort': 'aus'}
for k in vorlage: print('%-26s %s' % (k, 'ok' if vorlage[k] == ist[k] else 'Abweichung: Vorlage %s, Gerät %s' % (vorlage[k], ist[k])))
PY
step "6. Windows-Updates: Ringe mit Zeitplan (Rechnung)"
python3 - <<'PY'
for n, k, tage in [('Pilot', 50, 0), ('Breit', 800, 7), ('Rest', 350, 14)]: print('%-6s %4d Geräte Start nach %2d Tagen' % (n, k, tage))
print('Summe:', 50 + 800 + 350)
PY
step "7. App-Schutz auf mobilen Geräten: Prüfliste"
python3 - <<'PY'
for k, v in {'Kopieren in private Apps verhindern': True, 'PIN verlangen': True, 'Firmendaten bei Verlust löschen': False}.items(): print('%-40s %s' % (k, 'gesetzt' if v else 'FEHLT'))
PY
step "8. Fehlersuche Geräte: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Gerät meldet sich nicht', 'letzte Synchronisation, Netzwerk, Registrierung'), ('Compliance schwankt', 'Zeitpunkt der Prüfung, Regel, Neustart'), ('Profil wird nicht angewendet', 'Zuweisung, Filter, Konflikte, Gerätestatus')]: print('%-30s -> %s' % (s, p))
PY

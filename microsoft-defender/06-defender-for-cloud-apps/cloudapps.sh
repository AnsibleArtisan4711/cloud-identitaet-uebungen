#!/usr/bin/env bash
# Modul 6: Defender for Cloud Apps. Echt: Auswertung erfundener Proxy-Protokolle und OAuth-Einwilligungen mit Python; es läuft kein CASB.
. "$(dirname "$0")/../lab.sh"
lab_up
cat > proxy.log <<'L'
anna filesharing-x.invalid 480
ben filesharing-x.invalid 1200
cem notizen-y.invalid 90
anna crm.lab.example 300
L
step "1. CASB-Grundlagen: Discovery, Sanctioning und Session Control den Zielen zuordnen"
python3 - <<'PY'
for f, z in [('Discovery', 'sichtbar machen, welche Apps genutzt werden'), ('Sanktionieren', 'Apps freigeben oder sperren'), ('Session Control', 'Handlungen in der App steuern')]: print('%-14s %s' % (f, z))
PY
step "2. Cloud Discovery: Proxy-Protokoll auswerten und Schatten-IT aufdecken (echte Auswertung)"
python3 - <<'PY'
import collections
v = collections.defaultdict(lambda: [set(), 0])
for z in open('proxy.log'):
    u, d, mb = z.split(); v[d][0].add(u); v[d][1] += int(mb)
for d, (u, mb) in v.items(): print('%-22s %d Benutzer %5d MB %s' % (d, len(u), mb, '-> nicht freigegeben, prüfen' if d.endswith('.invalid') else '-> freigegeben'))
PY
step "3. App Governance: OAuth-Einwilligungen nach Berechtigungsumfang bewerten (Modell)"
python3 - <<'PY'
risk = {'Mail.Read': 2, 'Mail.ReadWrite': 4, 'Files.ReadWrite.All': 5, 'User.Read': 1}
for app, rechte in [('Kalender-Helfer (erfunden)', ['User.Read']), ('Mail-Tool (erfunden)', ['Mail.ReadWrite', 'Files.ReadWrite.All'])]: print('%-28s Risiko %d -> %s' % (app, sum(risk[r] for r in rechte), 'Zustimmung prüfen' if sum(risk[r] for r in rechte) > 5 else 'ok'))
PY
step "4. Session Controls: Download in nicht verwalteten Sitzungen sperren (Regelmodell)"
python3 - <<'PY'
for g, aktion in [('verwaltet', 'Download'), ('privat', 'Download'), ('privat', 'Ansicht')]: print('%-10s %-9s -> %s' % (g, aktion, 'blockiert' if g == 'privat' and aktion == 'Download' else 'erlaubt'))
PY
step "5. Conditional-Access-Integration: riskante Sitzungen in die Proxy-Steuerung leiten (Modell)"
python3 - <<'PY'
for n, r in [('Anmeldung vertrauenswürdig', 'niedrig'), ('Anmeldung aus neuem Land', 'mittel'), ('Anmeldung mit Leak-Hinweis', 'hoch')]: print('%-28s Risiko %-8s -> %s' % (n, r, {'niedrig': 'direkt', 'mittel': 'über Sitzungssteuerung', 'hoch': 'blockieren'}[r]))
PY
step "6. Richtlinien und Alarme: Schwellen und Alarmqualität (Rechnung)"
python3 - <<'PY'
for r, a, f in [('Massen-Download > 100 Dateien', 20, 15), ('Aktivität aus Anonymisierer', 6, 1)]: print('%-32s Alarme %2d, davon Fehlalarme %2d -> Fehlalarmquote %.0f %%' % (r, a, f, 100 * f / a))
PY
step "7. SaaS Incident Response: kompromittierte App und Datenabfluss untersuchen (Zeitlinie, echte Sortierung)"
python3 - <<'PY'
z = [('09:10', 'Zustimmung für Mail-Tool durch anna'), ('09:12', 'Massenabruf von Postfach'), ('09:30', 'Zugriff widerrufen, Konto zurückgesetzt')]
for t, e in z: print(t, e)
print('Maßnahmen: App sperren, Token widerrufen, Postfachregeln prüfen, Benutzer informieren.')
PY
step "8. Fehlersuche: Proxy-Fluss, Zertifikate und Datenqualität prüfen (Prüfreihenfolge)"
python3 - <<'PY'
for f, ok in [('App-Kompatibilität mit Proxy', False), ('Zertifikat vertraut', True), ('Protokollformat erkannt', True)]: print('%-30s %s' % (f, 'ok' if ok else 'PRÜFEN'))
PY

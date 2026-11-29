#!/usr/bin/env bash
# Modul 11: Automation, APIs, Sentinel und SOAR. Echt: lokaler HTTP-Testserver auf 127.0.0.1 antwortet mit erfundenen JSON-Daten; Aufrufe mit Python (urllib). Es werden keine echten Defender-, Graph- oder Sentinel-Dienste angesprochen.
. "$(dirname "$0")/../lab.sh"
lab_up
cat > server.py <<'PY'
import http.server, json
D = {'/api/incidents': [{'id': 1, 'status': 'active', 'severity': 'high'}, {'id': 2, 'status': 'resolved', 'severity': 'low'}], '/api/machines': [{'name': 'PC-01', 'health': 'Active'}, {'name': 'PC-02', 'health': 'Inactive'}]}
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s):
        if s.headers.get('Authorization') != 'Bearer testtoken': s.send_response(401); s.end_headers(); return
        p = D.get(s.path)
        s.send_response(200 if p else 404); s.send_header('Content-Type', 'application/json'); s.end_headers(); s.wfile.write(json.dumps(p or {}).encode())
    def log_message(s, *a): pass
http.server.HTTPServer(('127.0.0.1', 18111), H).serve_forever()
PY
python3 server.py & SRV=$!; sleep 1
step "1. APIs: Vorfälle abfragen, Token und Berechtigung (lokaler Testserver, nicht Defender)"
python3 - <<'PY'
import urllib.request, json
def get(p, tok='testtoken'):
    r = urllib.request.Request('http://127.0.0.1:18111' + p, headers={'Authorization': 'Bearer ' + tok})
    try: return json.load(urllib.request.urlopen(r))
    except urllib.error.HTTPError as e: return 'HTTP %d' % e.code
print('mit Token   :', get('/api/incidents')); print('ohne Token  :', get('/api/incidents', 'falsch')); print('unbekannter Pfad:', get('/api/xyz'))
PY
step "2. PowerShell und CLI: wiederkehrende Statusabfrage als Skript (Python-Ersatz, PowerShell nicht ausgeführt)"
python3 - <<'PY'
import urllib.request, json
m = json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:18111/api/machines', headers={'Authorization': 'Bearer testtoken'})))
for g in m: print('%-6s %s' % (g['name'], g['health']))
print('Inaktive Geräte:', [g['name'] for g in m if g['health'] != 'Active'])
PY
step "3. Sentinel-Integration: Zuständigkeiten von SIEM und XDR trennen (Zuordnung)"
python3 - <<'PY'
for a, w in [('Endpunkt- und Identitätserkennung', 'XDR'), ('Korrelation mit Firewall- und Fremdlogs', 'SIEM'), ('Langzeit-Aufbewahrung', 'SIEM'), ('Gerät isolieren', 'XDR')]: print('%-40s %s' % (a, w))
PY
step "4. SOAR-Playbooks: Genehmigung vor Remediation (Ablaufmodell)"
python3 - <<'PY'
def run(schwere, genehmigt):
    s = ['Ticket anlegen', 'Team benachrichtigen']
    if schwere == 'hoch': s.append('Gerät isolieren' if genehmigt else 'Auf Genehmigung warten')
    return s
print('hoch, ohne Genehmigung:', run('hoch', False)); print('hoch, genehmigt      :', run('hoch', True)); print('niedrig              :', run('niedrig', False))
PY
step "5. Custom Detections: Aktion und Entitätszuordnung als Konfiguration prüfen (echte Validierung)"
python3 - <<'PY'
import json
cfg = {'name': 'Regel A', 'frequenz': 'stündlich', 'entitäten': {}}
for k in ['name', 'frequenz', 'entitäten', 'schwere']:
    print('%-10s %s' % (k, 'ok' if cfg.get(k) else 'FEHLT oder leer'))
PY
step "6. Ticketing: Status zwischen XDR und ITSM abgleichen (echte Auswertung)"
python3 - <<'PY'
x = {'1': 'active', '2': 'resolved'}; t = {'1': 'neu', '2': 'in Arbeit'}; zuord = {'active': 'neu', 'resolved': 'gelöst'}
for k in x: print('Vorfall %s: XDR=%-9s Ticket=%-10s %s' % (k, x[k], t[k], 'synchron' if zuord[x[k]] == t[k] else 'ABWEICHUNG'))
PY
step "7. Sicherheit der Automation: Geheimnisse und Rechte prüfen (echte Mustersuche)"
printf 'client_id=abc\nclient_secret=GEHEIM123\n' > skript.cfg
grep -n "secret" skript.cfg | sed 's/=.*/=***/'; echo "Besser: Managed Identity oder Zertifikat statt Geheimnis im Skript; nur nötige Berechtigungen."
step "8. Drift und Backup: Konfiguration exportieren und gegen Soll vergleichen (echter Vergleich)"
python3 - <<'PY'
import json
soll = {'asr_regel_1': 'block', 'asr_regel_2': 'block', 'cloudschutz': 'an'}; ist = {'asr_regel_1': 'block', 'asr_regel_2': 'audit', 'cloudschutz': 'an'}
print('Export (Soll) als Version 1:', json.dumps(soll, sort_keys=True)); print('Abweichungen:', {k: (soll[k], ist[k]) for k in soll if soll[k] != ist[k]})
PY
kill $SRV 2>/dev/null

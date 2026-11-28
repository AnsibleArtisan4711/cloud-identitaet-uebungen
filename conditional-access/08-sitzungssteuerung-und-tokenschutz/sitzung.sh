#!/usr/bin/env bash
# Modul 8: Sitzungssteuerung, Defender for Cloud Apps und Token-Schutz. Modelle mit Python 3 und erfundenen Daten: Sitzungssteuerung, App-Einschränkungen, Anmeldehäufigkeit, dauerhafte Browsersitzung, fortlaufende Zugriffsauswertung, Tokenbindung, Fehlersuche. Es läuft kein Entra ID und kein Defender; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Sitzungssteuerung: Zugriff erlaubt, aber mit Einschränkungen (Modell)"
python3 - <<'PY'
for g, s in [('verwaltetes Gerät', 'voller Zugriff'), ('privates Gerät', 'nur Ansicht im Browser, kein Herunterladen')]: print('%-20s -> %s' % (g, s))
PY
echo "Sitzungssteuerungen setzen voraus, dass der Dienst sie unterstützt (Fachwissen, nicht geprüft)."
step "2. Von der App erzwungene Einschränkungen: Gerätestatus wird an die App gemeldet (Ablaufmodell)"
python3 - <<'PY'
for i, s in enumerate(['Benutzer meldet sich an', 'Richtlinie meldet „nicht verwaltetes Gerät“ an die App', 'App begrenzt Funktionen (z. B. kein Download)'], 1): print(i, s)
PY
step "3. Defender for Cloud Apps: Sitzungsrichtlinie leitet den Verkehr über einen Proxy (Modell der Entscheidung)"
python3 - <<'PY'
a = [('hochgeladene Datei mit „vertraulich“', 'blockieren'), ('normale Datei', 'erlauben'), ('Download auf unverwaltetes Gerät', 'blockieren')]
for x, e in a: print('%-40s -> %s' % (x, e))
PY
echo "Die Funktionen und Lizenzen von Defender for Cloud Apps wurden nicht geprüft; hier ist nur die Entscheidungsidee gezeigt."
step "4. Anmeldehäufigkeit: wie oft muss sich ein Benutzer neu anmelden? (Rechnung, erfundene Intervalle)"
python3 - <<'PY'
tage = 90; kurz = 1
print('Aufforderungen je Benutzer und Jahr bei %d Tagen: %d; bei %d Tag: %d' % (tage, 365 // tage, kurz, 365 // kurz))
print('Hochrisiko-Apps: kurzes Intervall; normale Apps: langes Intervall; verwaltete Geräte: oft länger.')
PY
step "5. Dauerhafte Browser-Sitzung: Wirkung auf gemeinsam genutzte Geräte (Entscheidung)"
python3 - <<'PY'
for g, d in [('persönlicher Laptop', 'dauerhaft möglich'), ('Kiosk oder gemeinsames Gerät', 'nie dauerhaft')]: print('%-30s %s' % (g, d))
PY
step "6. Fortlaufende Zugriffsauswertung: Tokenlebensdauer gegen Sperrereignis (Zeitmodell)"
python3 - <<'PY'
token = 60; sperre_min = 12
print('Ohne Echtzeit-Auswertung: Zugriff bis Minute', token, 'nach Sperre bei Minute', sperre_min, '=> weitere', token - sperre_min, 'Minuten')
print('Mit Echtzeit-Auswertung: Sperre wirkt nach wenigen Minuten (Dienst muss das unterstützen, Fachwissen).')
PY
step "7. Tokenschutz: an das Gerät gebundene Tokens (Modell: gestohlenes Token an anderem Gerät)"
python3 - <<'PY'
import hmac, hashlib
schluessel_geraet_a = b'geheim-a'; token = 'sitzung-123'
sig = hmac.new(schluessel_geraet_a, token.encode(), hashlib.sha256).hexdigest()
for g, k in [('Gerät A', schluessel_geraet_a), ('anderes Gerät', b'geheim-b')]: print('%-15s Bindung gültig: %s' % (g, hmac.compare_digest(sig, hmac.new(k, token.encode(), hashlib.sha256).hexdigest())))
PY
echo "Das Modell zeigt nur die Idee der Bindung eines Tokens an einen Schlüssel; die tatsächliche Umsetzung und die unterstützten Apps und Plattformen wurden nicht geprüft."
step "8. Fehlersuche Sitzung: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Benutzer muss sich zu oft anmelden', 'Anmeldehäufigkeit, dauerhafte Sitzung, Gerätezustand'), ('Download trotz Richtlinie möglich', 'Dienst unterstützt die Steuerung, Richtlinienumfang, Gerätestatus'), ('Zugriff nach Sperre noch möglich', 'Tokenlebensdauer, Echtzeit-Auswertung unterstützt?')]: print('%-38s -> %s' % (s, p))
PY

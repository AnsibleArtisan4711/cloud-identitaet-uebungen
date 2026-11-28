#!/usr/bin/env bash
# Modul 9: Security Operations und Defender XDR. Modelle mit Python 3 und erfundenen Daten: Sicherheitsbewertung, Linkprüfung, Endpunktstatus, Identitätsangriffe, Cloud-App-Inventar, Vorfallbearbeitung, Abfragen, Härtung. Es läuft kein Defender und kein Microsoft 365; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Sicherheitsbewertung: Maßnahmen nach Nutzen und Aufwand ordnen (Rechnung, erfundene Zahlen)"
python3 - <<'PY'
m = [('MFA für Administratoren', 9, 2), ('Legacy-Protokolle sperren', 7, 3), ('Postfachüberwachung', 3, 1), ('Alle Geräte verschlüsseln', 8, 8)]
for n, nutzen, aufwand in sorted(m, key=lambda x: -x[1] / x[2]): print('%-28s Nutzen %d Aufwand %d Verhältnis %.1f' % (n, nutzen, aufwand, nutzen / aufwand))
PY
echo "Die Bewertung des echten Dienstes und seine Punkte wurden nicht geprüft."
step "2. Linkprüfung: Adressen gegen Muster und Liste prüfen (echte Zeichenprüfung, erfundene Adressen)"
python3 - <<'PY'
import re
bekannt = {'lab.example', 'partner.example'}
for u in ['https://lab.example/plan', 'https://lab-example.login.fremd.example/anmelden', 'http://203.0.113.9/rechnung']:
    host = re.match(r'https?://([^/]+)', u).group(1); f = []
    if re.fullmatch(r'[0-9.]+', host): f.append('reine IP-Adresse')
    if host not in bekannt and 'lab' in host: f.append('ähnlicher Name, fremder Host')
    if u.startswith('http:'): f.append('unverschlüsselt')
    print('%-48s %s' % (u, '; '.join(f) or 'unauffällig'))
PY
step "3. Endpunktschutz: Geräte nach Anbindung und Status (Zahlen erfunden)"
python3 - <<'PY'
g = {'angebunden und gesund': 880, 'angebunden mit Warnung': 60, 'nicht angebunden': 60}; s = sum(g.values())
for k, v in g.items(): print('%-24s %4d (%.1f %%)' % (k, v, 100 * v / s))
PY
step "4. Identitätsangriffe erkennen: viele Fehlversuche, dann Erfolg (Regel auf erfundenem Protokoll)"
python3 - <<'PY'
z = [('anna', 'fehler')] * 8 + [('anna', 'erfolg'), ('ben', 'erfolg'), ('ben', 'fehler')]
for n in sorted({u for u, _ in z}):
    f = 0; alarm = False
    for u, e in z:
        if u != n: continue
        if e == 'fehler': f += 1
        elif f >= 5: alarm = True
    print('%-5s %s' % (n, 'ALARM: Erfolg nach %d Fehlversuchen' % f if alarm else 'unauffällig'))
PY
step "5. Cloud-Apps und Schatten-IT: Inventar bewerten (erfundene Apps)"
python3 - <<'PY'
for n, nutzer, risiko in [('Dateitausch-X', 140, 'hoch'), ('Notiz-Y', 12, 'niedrig'), ('KI-Z', 300, 'mittel')]: print('%-14s %4d Nutzer Risiko %-8s -> %s' % (n, nutzer, risiko, 'prüfen oder sperren' if risiko == 'hoch' else 'beobachten'))
PY
step "6. Vorfälle: Meldungen zu einem Vorfall zusammenfassen (Korrelation nach Benutzer und Zeit, erfundene Meldungen)"
python3 - <<'PY'
m = [('08:01', 'anna', 'Phishing-Link geklickt'), ('08:03', 'anna', 'Anmeldung aus fremdem Land'), ('08:10', 'anna', 'Weiterleitungsregel angelegt'), ('09:00', 'ben', 'Virenmeldung')]
v = {}
for t, u, a in m: v.setdefault(u, []).append((t, a))
for u, a in v.items(): print('Vorfall %-5s %d Meldungen, Priorität %s' % (u, len(a), 'hoch' if len(a) >= 3 else 'normal'))
PY
step "7. Abfragen: Gruppieren und Zählen wie in einer Abfragesprache (dieselbe Logik in Python)"
python3 - <<'PY'
import collections
e = [('anna', 'Anmeldung'), ('anna', 'Anmeldung'), ('ben', 'Dateizugriff'), ('anna', 'Dateizugriff')]
for k, n in collections.Counter(a for _, a in e).most_common(): print('%-14s %d' % (k, n))
print('Entsprechung (Fachwissen, nicht ausgeführt): Tabelle | summarize count() by Aktion | order by count_ desc')
PY
step "8. Härtungspläne: Standardmaßnahmen je Bereich (Checkliste)"
python3 - <<'PY'
for b, m in {'Administratoren': ['getrennte Konten', 'phishingresistente MFA'], 'Mail': ['Linkprüfung', 'Anhangsprüfung'], 'Geräte': ['Verschlüsselung', 'Baseline']}.items(): print('%-16s %s' % (b, ', '.join(m)))
PY

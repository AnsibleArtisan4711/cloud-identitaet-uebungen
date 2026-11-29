#!/usr/bin/env bash
# Modul 8: Incident Management und automatisierte Reaktion. Echt: Alarmgruppierung, Graph und Zeitlinie mit Python an erfundenen Alarmen.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Incident-Queue: Schwere, Status und Owner sortieren (echte Sortierung)"
python3 - <<'PY'
q = [('INC-1', 'mittel', 'neu', None), ('INC-2', 'hoch', 'in Arbeit', 'anna'), ('INC-3', 'hoch', 'neu', None)]
o = {'hoch': 0, 'mittel': 1, 'niedrig': 2}
for i, s, st, ow in sorted(q, key=lambda x: (o[x[1]], x[3] is not None)): print('%-6s %-7s %-10s Owner=%-5s %s' % (i, s, st, ow, '-> zuweisen' if ow is None else ''))
PY
step "2. Alarm-Korrelation: Alarme über gemeinsame Entitäten gruppieren (echter Union-Find)"
python3 - <<'PY'
al = {'A1': {'anna', 'PC-01'}, 'A2': {'PC-01', 'SRV-01'}, 'A3': {'ben'}, 'A4': {'SRV-01', 'IP-9'}}
gruppen = []
for a, ents in al.items():
    treffer = [g for g in gruppen if g['e'] & ents]
    neu = {'a': {a}, 'e': set(ents)}
    for g in treffer: neu['a'] |= g['a']; neu['e'] |= g['e']; gruppen.remove(g)
    gruppen.append(neu)
for g in gruppen: print('Vorfall mit Alarmen', sorted(g['a']), 'und Entitäten', sorted(g['e']))
PY
step "3. Untersuchungsgraph: Wurzelursache aus der Zeitlinie ableiten (echte Sortierung)"
python3 - <<'PY'
z = [('10:05', 'PC-01', 'Makro startet PowerShell'), ('10:00', 'anna', 'öffnet Anhang'), ('10:20', 'SRV-01', 'Anmeldung mit Konto von anna')]
for t, o, e in sorted(z): print('%s %-7s %s' % (t, o, e))
print('Wurzelursache (Modell): geöffneter Anhang um 10:00.')
PY
step "4. Eindämmung: Maßnahmen, Wirkung und Dokumentation (Modell)"
python3 - <<'PY'
for m, w in [('Gerät isolieren', 'Benutzer arbeitsunfähig'), ('Konto sperren', 'Anmeldungen scheitern'), ('Mail entfernen', 'Nachricht aus allen Postfächern')]: print('%-18s Wirkung: %-30s Eintrag im Vorfall: ja' % (m, w))
PY
step "5. Automatisierte Untersuchung: Automatisierungsgrad und Genehmigung entscheiden (Regelmodell)"
python3 - <<'PY'
for ges, krit in [('Standardgerät', False), ('Server', True), ('Führungskraft', True)]: print('%-14s -> %s' % (ges, 'automatisch beheben' if not krit else 'nur nach Genehmigung'))
PY
step "6. Attack Disruption: Voraussetzungen und Grenzen (Prüfliste, Modell)"
python3 - <<'PY'
for v, ok in [('Mehrere Signalquellen verbunden', True), ('Hohe Sicherheit der Erkennung', True), ('Betroffenes Konto ist ein Notfallkonto', False)]: print('%-42s %s' % (v, 'ja' if ok else 'nein: wird nicht automatisch gesperrt'))
PY
step "7. Nachbereitung: Verbesserungen aus der Zeitlinie ableiten (Liste)"
python3 - <<'PY'
for i, (m, w) in enumerate([('Makros aus dem Internet blockieren', 'ASR-Regel'), ('Meldeweg für Phishing bewerben', 'Awareness'), ('Alarm für kodierte PowerShell', 'Erkennung')], 1): print('%d. %-36s (%s)' % (i, m, w))
PY
step "8. Runbooks: Phishing, Malware, Konto-Kompromittierung, Cloud (Gliederung mit Eskalation)"
python3 - <<'PY'
for r, e in [('Phishing', 'ab 3 Empfängern: Vorfall anlegen'), ('Malware', 'bei Domänenkonto: Stufe 2'), ('Konto-Kompromittierung', 'sofort Stufe 2'), ('Cloud-Vorfall', 'Cloud-Team hinzuziehen')]: print('%-24s Eskalation: %s' % (r, e))
PY

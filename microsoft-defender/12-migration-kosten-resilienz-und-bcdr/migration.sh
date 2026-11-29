#!/usr/bin/env bash
# Modul 12: Migration, Kosten, Resilienz und BCDR. Rechnungen mit erfundenen Zahlen (Python); keine echten Preise.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Ist-Analyse: Werkzeuge, Lizenzen und Überschneidungen erfassen (echte Auswertung)"
python3 - <<'PY'
t = {'AV-Produkt A': ['Endpunkt'], 'Mail-Gateway B': ['E-Mail'], 'EDR C': ['Endpunkt'], 'Proxy D': ['Web']}
import collections
c = collections.defaultdict(list)
for n, f in t.items():
    for x in f: c[x].append(n)
for f, n in c.items(): print('%-9s %s %s' % (f, n, '-> Überschneidung' if len(n) > 1 else ''))
PY
step "2. Migrationsstrategie: Koexistenz, Pilot und Ablösung in Reihenfolge (Ablauf)"
python3 - <<'PY'
for i, s in enumerate(['Pilot mit 20 Geräten, altes Produkt aktiv (Koexistenz)', 'Ausschlüsse und Passiv-Modus klären', 'Welle 1 migrieren, Meldungen vergleichen', 'Altes Produkt deinstallieren', 'Restliche Wellen'], 1): print('%d. %s' % (i, s))
PY
step "3. Kostenmodell: Lizenz, Betrieb und Einsparung (Rechnung mit erfundenen Preisen)"
python3 - <<'PY'
n = 1500; lizenz = 5.0; alt = 4.0 + 1.5; betr = 30000
neu = n * lizenz * 12 + betr; vorher = n * alt * 12 + betr * 1.4
print('Neu: %.0f EUR/Jahr, vorher: %.0f EUR/Jahr, Unterschied %.0f EUR' % (neu, vorher, vorher - neu))
PY
step "4. Adoption und Training: Schulungsplan je Rolle (Zuordnung und Rechnung)"
python3 - <<'PY'
for r, n, h in [('SOC-Analysten', 8, 16), ('IT-Betrieb', 25, 4), ('Helpdesk', 12, 2)]: print('%-14s %2d Personen x %2d h = %3d h' % (r, n, h, n * h))
PY
step "5. Resilienz: Abhängigkeiten des SecOps-Betriebs dokumentieren (Tabelle)"
python3 - <<'PY'
for d, f in [('Defender-Portal', 'Notfallzugang über zweites Konto, Telefonliste'), ('Log-Speicher', 'Export der letzten 30 Tage'), ('Identitätsdienst', 'Notfallkonten außerhalb von Richtlinien')]: print('%-18s Fallback: %s' % (d, f))
PY
step "6. BCDR für SecOps: Frist je Prozess und Lücken (Rechnung)"
python3 - <<'PY'
for p, rto, ist in [('Alarmierung', 1, 0.5), ('Gerät isolieren', 1, 4), ('Berichte', 24, 12)]: print('%-16s Soll %4.1f h Ist %4.1f h %s' % (p, rto, ist, '' if ist <= rto else '-> LÜCKE'))
PY
step "7. Kontinuierliche Optimierung: Tuning-Ergebnisse auswerten (Rechnung)"
python3 - <<'PY'
v = [('Regel A', 120, 40), ('Regel B', 30, 28)]
for n, vor, nach in v: print('%-8s Alarme/Woche %3d -> %3d (%+.0f %%)' % (n, vor, nach, 100 * (nach - vor) / vor))
PY
step "8. 30-60-90-Tage-Roadmap: Maßnahmen nach Zeitfenster ordnen (echte Sortierung)"
python3 - <<'PY'
m = [(60, 'Alarme in Sentinel einbinden'), (30, 'MFA-Pflicht für Administratoren, ASR im Audit'), (90, 'Playbooks und Reporting'), (30, 'Notfallkonten prüfen')]
for t, x in sorted(m): print('Tag %2d: %s' % (t, x))
PY

#!/usr/bin/env bash
# Modul 10: Governance, RBAC und Betriebsmodell. Echt: Auswertung erfundener Rollen-, Ausnahme- und Kennzahlentabellen mit Python.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. SecOps-Betriebsmodell: RACI für Erkennung, Reaktion und Behebung (Tabelle)"
python3 - <<'PY'
print('%-14s %-8s %-8s %-8s %-8s' % ('Aufgabe', 'SOC', 'IT', 'IAM', 'Cloud'))
for z in [('Erkennung', 'R/A', 'C', 'C', 'C'), ('Reaktion', 'R/A', 'C', 'R', 'R'), ('Behebung', 'C', 'R/A', 'R', 'R')]: print('%-14s %-8s %-8s %-8s %-8s' % z)
PY
step "2. RBAC: Rechte je Rolle gegen Least Privilege prüfen (echte Mengenprüfung)"
python3 - <<'PY'
nötig = {'Analyst': {'Alarme lesen', 'Vorfälle bearbeiten'}, 'Admin': {'Richtlinien ändern'}}; vergeben = {'Analyst': {'Alarme lesen', 'Vorfälle bearbeiten', 'Richtlinien ändern'}, 'Admin': {'Richtlinien ändern'}}
for r in nötig: print('%-8s zu viel: %s' % (r, sorted(vergeben[r] - nötig[r]) or '-'))
PY
step "3. Policy-Standards: Baseline je Bereich gegen Ist-Stand vergleichen (Auswertung)"
python3 - <<'PY'
b = [('Endpunkt', 12, 12), ('E-Mail', 10, 8), ('Identität', 8, 8), ('Apps', 6, 3), ('Cloud', 9, 9)]
for n, soll, ist in b: print('%-10s %2d von %2d Einstellungen (%3.0f %%) %s' % (n, ist, soll, 100 * ist / soll, '' if ist == soll else '-> Abweichung'))
PY
step "4. Ausnahmen: befristet, mit Owner und Risiko (echte Datumsprüfung)"
python3 - <<'PY'
import datetime
heute = datetime.date(2026, 11, 29)
for n, bis, owner in [('ASR-Regel 2 für Altsoftware', datetime.date(2027, 1, 31), 'it-clients'), ('Safe-Links-Ausnahme Partnerportal', datetime.date(2026, 8, 31), None)]: print('%-34s bis %s Owner=%-10s -> %s' % (n, bis, owner, 'gültig' if bis >= heute and owner else 'neu bewerten'))
PY
step "5. Compliance-Nachweise: Vorfälle, Empfehlungen und Reviews als Belege (Zuordnung)"
python3 - <<'PY'
for f, b in [('Wie wurden Vorfälle bearbeitet?', 'Vorfallsliste mit Status und Zeiten'), ('Wie werden Schwachstellen behoben?', 'Empfehlungen mit Frist'), ('Wer überprüft die Rechte?', 'Review-Protokoll')]: print('%-36s -> %s' % (f, b))
PY
step "6. Change Management: Richtlinienänderung testen, freigeben, versionieren (Ablauf)"
python3 - <<'PY'
for i, s in enumerate(['Änderung beschreiben', 'Im Pilot testen (Audit-Modus)', 'Freigabe durch Owner', 'Ausrollen mit Kommunikationsplan', 'Version dokumentieren, Rollback bereit'], 1): print('%d. %s' % (i, s))
PY
step "7. Management-Reporting: Kennzahlen mit Ziel auswerten (Rechnung)"
python3 - <<'PY'
for n, ist, ziel in [('MTTR (Stunden)', 6.5, 8), ('Anteil Fehlalarme (%)', 28, 20), ('Secure Score (%)', 71, 70)]: print('%-24s Ist %5.1f Ziel %5.1f' % (n, ist, ziel))
PY
step "8. Betriebshandbuch: Pflichtabschnitte prüfen (echte Prüfung einer Gliederung)"
python3 - <<'PY'
pf = ['Zweck', 'Rollen', 'Eskalation', 'Runbooks', 'Review-Rhythmus']; vorh = ['Zweck', 'Rollen', 'Runbooks']
print('Fehlt:', [p for p in pf if p not in vorh])
PY

#!/usr/bin/env bash
# Modul 10: Compliance, Information Protection und Governance. Modelle mit Python 3 und erfundenen Daten; die Mustererkennung für Datenabfluss nutzt echte reguläre Ausdrücke auf erfundenen Texten. Es läuft kein Purview und kein Microsoft 365; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Überblick über Compliance-Lösungen: Anforderung zu Lösung (Zuordnung, Fachwissen)"
python3 - <<'PY'
for a, l in [('Dokumente klassifizieren', 'Vertraulichkeitsbezeichnungen'), ('Datenabfluss verhindern', 'Richtlinien gegen Datenverlust'), ('Daten aufbewahren oder löschen', 'Aufbewahrungsbezeichnungen und -richtlinien'), ('Daten für Untersuchungen sichern', 'eDiscovery')]: print('%-34s -> %s' % (a, l))
PY
step "2. Vertraulichkeitsbezeichnungen: Wirkung nach Stufe (Tabelle, erfundene Stufen)"
python3 - <<'PY'
for n, v, f in [('Öffentlich', False, False), ('Intern', False, False), ('Vertraulich', True, False), ('Streng vertraulich', True, True)]: print('%-20s Kennzeichnung %-5s Verschlüsselung %-5s' % (n, v, f))
PY
step "3. Datenverlust verhindern: Muster in erfundenen Texten erkennen (echte reguläre Ausdrücke)"
python3 - <<'PY'
import re
muster = {'IBAN-ähnlich': r'\b[A-Z]{2}\d{2}(?: ?\d{4}){4}\b', 'Kartennummer-ähnlich': r'\b(?:\d{4}[ -]?){3}\d{4}\b'}
for t in ['Bitte überweisen an DE00 0000 0000 0000 0000', 'Karte 0000 0000 0000 0000', 'Ohne Daten']:
    print('%-46s %s' % (t, [k for k, r in muster.items() if re.search(r, t)] or 'kein Treffer'))
PY
echo "Die Muster und Werte sind erfunden (Nullen); echte Prüfungen nutzen weitere Regeln, Prüfsummen und Kontext."
step "4. Aufbewahrung: Frist und Löschzeitpunkt berechnen (Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
for n, e, j in [('Rechnung', d.date(2019, 12, 31), 10), ('Chat', d.date(2025, 1, 1), 2)]:
    ende = e.replace(year=e.year + j); print('%-9s Ende %s -> %s' % (n, ende, 'Frist abgelaufen' if ende < d.date(2026, 11, 28) else 'aufbewahren'))
PY
echo "Gesetzliche Fristen sind nicht geprüft; die Jahre sind Annahmen."
step "5. eDiscovery: Ablauf eines Falls (Reihenfolge)"
python3 - <<'PY'
for i, s in enumerate(['Fall anlegen und berechtigen', 'Sperre (Hold) für die Quellen setzen', 'Suche definieren und prüfen', 'Ergebnisse prüfen', 'Export mit Protokoll'], 1): print(i, s)
PY
step "6. Überwachungsprotokoll: Aktivitäten filtern (erfundene Einträge)"
python3 - <<'PY'
e = [('08:00', 'anna', 'Datei geöffnet'), ('08:05', 'ben', 'Freigabe extern erstellt'), ('08:06', 'ben', 'Datei geladen')]
print([x for x in e if 'extern' in x[2] or 'geladen' in x[2]])
PY
step "7. Risiken durch Insider: Datenschutzgrenzen (Prüfliste)"
python3 - <<'PY'
for k, v in {'Betriebsrat und Datenschutz einbezogen': False, 'Zweck und Umfang dokumentiert': True, 'Zugriff auf Ergebnisse minimal': True}.items(): print('%-42s %s' % (k, 'ja' if v else 'FEHLT'))
PY
echo "Rechtliche Anforderungen (Mitbestimmung, Datenschutz) sind nicht geprüft; hier gilt ein Hinweis, keine Rechtsauskunft."
step "8. Governance: Ausnahmen mit Nachweis und Ablauf (Register, Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
h = d.date(2026, 11, 28)
for i, w, bis, n in [('A-1', 'Vertrieb', d.date(2027, 1, 31), True), ('A-2', 'Personal', d.date(2026, 9, 30), True), ('A-3', 'IT', d.date(2027, 3, 1), False)]:
    f = [] + (['abgelaufen'] if bis < h else []) + ([] if n else ['kein Nachweis']); print('%-4s %-9s %s' % (i, w, '; '.join(f) or 'ok'))
PY

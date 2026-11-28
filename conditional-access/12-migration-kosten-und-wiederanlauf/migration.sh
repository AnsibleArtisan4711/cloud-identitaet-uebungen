#!/usr/bin/env bash
# Modul 12: Migration, Kosten, Resilienz und Wiederanlauf. Modelle mit Python 3 und erfundenen Daten: Bestand, Kosten, Ablösung pro Benutzer erzwungener MFA, Einführungswellen, Notfallkonto-Test, Sicherungs-Prüfung, Verbesserungskennzahlen, Zielarchitektur. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Ist-Analyse und Migrationspfad: alte Konfigurationen erfassen (erfundener Bestand)"
python3 - <<'PY'
b = [('Pro-Benutzer-MFA aktiviert', 340), ('Richtlinie mit Standortausnahme ohne Ablauf', 4), ('Legacy-Client im Einsatz', 22), ('Sicherheitsstandardeinstellungen aktiv', 0)]
for n, z in b: print('%-48s %4d' % (n, z))
PY
step "2. Lizenz- und Kostenbetrachtung: Kosten je Szenario (erfundene Preise und Zahlen)"
python3 - <<'PY'
n = 1200; preis = 5.0; monate = 12
print('Zusatzlizenz für %d Benutzer zu %.2f EUR je Monat: %.0f EUR im Jahr' % (n, preis, n * preis * monate))
print('Nur für 150 Benutzer mit hohem Risiko: %.0f EUR im Jahr' % (150 * preis * monate))
PY
echo "Preise sind erfunden; Lizenzen und Preise stehen bei Microsoft (hier nicht geprüft)."
step "3. Ablösung alter MFA-Modelle: pro Benutzer aktivierte MFA in Richtlinien überführen (Plan)"
python3 - <<'PY'
for i, s in enumerate(['Bestand je Benutzer erfassen', 'Richtlinie „MFA für alle“ im Bericht-Modus', 'Ergebnis auswerten, Ausnahmen klären', 'Richtlinie aktivieren', 'Alte Einzelaktivierung zurücknehmen'], 1): print(i, s)
PY
step "4. Einführung in Wellen: Gruppen, Termine und Kommunikation (erfundene Planung)"
python3 - <<'PY'
w = [('Welle 0 IT', 30, 'Tag 0'), ('Welle 1 Pilot', 120, 'Tag 14'), ('Welle 2 Standorte', 500, 'Tag 35'), ('Welle 3 Rest', 550, 'Tag 56')]
for n, k, t in w: print('%-18s %4d Konten  %s  Ankündigung 10 Tage vorher' % (n, k, t))
print('Summe:', sum(k for _, k, _ in w), 'Konten')
PY
step "5. Resilienz: Notfallkonto-Test mit Protokoll (Ablaufmodell, Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
letzter = d.date(2026, 5, 20); heute = d.date(2026, 11, 28); tage = (heute - letzter).days
print('Letzter Test des Notfallkontos vor', tage, 'Tagen ->', 'Test überfällig (Vorgabe: alle 90 Tage)' if tage > 90 else 'ok')
PY
step "6. Wiederanlauf der Konfiguration: Export prüfen und Wiederherstellungsübung (Modell)"
python3 - <<'PY'
import json, hashlib
export = json.dumps({'CA001': 'an'}, sort_keys=True); h = hashlib.sha256(export.encode()).hexdigest()
print('Export-Prüfsumme', h[:12]); print('Wiederherstellung geübt: nein -> Übung planen (Test-Tenant)')
PY
step "7. Kontinuierliche Verbesserung: Kennzahlen im Zeitverlauf (erfundene Werte)"
python3 - <<'PY'
m = [('Q1', 78), ('Q2', 88), ('Q3', 94), ('Q4', 96)]
for q, v in m: print('%s MFA-Abdeckung %d %% %s' % (q, v, '#' * (v // 4)))
PY
step "8. Abschlussarchitektur und Fahrplan: Zielzustand als Tabelle"
python3 - <<'PY'
for r in [('Baseline', 'MFA, Admins phishingresistent, Legacy blockiert', 'Q1'), ('Geräte', 'Compliance-Pflicht für Verwaltung', 'Q2'), ('Risiko', 'Risikobasierte Richtlinien', 'Q3'), ('Betrieb', 'Richtlinien als Code, Review quartalsweise', 'Q4')]: print('%-9s %-52s %s' % r)
PY

#!/usr/bin/env bash
# Modul 10: Governance, Compliance und Richtlinien-Standards. Modelle mit Python 3 und erfundenen Daten: Governance-Modell, Standardkatalog, Ausnahmeverwaltung, Compliance-Zuordnung, Änderungsprozess, Reviews, minimale Administratorrechte, Managementbericht. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Governance-Modell: Rollen und Zuständigkeiten (RACI-Tabelle als Beispiel)"
python3 - <<'PY'
print('%-26s %-10s %-10s %-10s' % ('Aufgabe', 'Betrieb', 'Sicherheit', 'Fachbereich'))
for r in [('Richtlinie entwerfen', 'C', 'A/R', 'C'), ('Richtlinie aktivieren', 'R', 'A', 'I'), ('Ausnahme genehmigen', 'C', 'R', 'A'), ('Review durchführen', 'R', 'A', 'C')]: print('%-26s %-10s %-10s %-10s' % r)
print('R = durchführend, A = verantwortlich, C = konsultiert, I = informiert')
PY
step "2. Standardkatalog: Soll-Richtlinien gegen vorhandene vergleichen (Lückenanalyse)"
python3 - <<'PY'
katalog = {'MFA für alle', 'Admins phishingresistent', 'Legacy blockieren', 'Gäste MFA', 'Risiko-MFA', 'Geräte-Compliance für Verwaltung'}
vorhanden = {'MFA für alle', 'Legacy blockieren', 'Gäste MFA'}
print('Fehlt im Tenant:', sorted(katalog - vorhanden)); print('Abdeckung des Katalogs: %.0f %%' % (100 * len(katalog & vorhanden) / len(katalog)))
PY
step "3. Ausnahmeverwaltung: Register mit Ablaufdatum und Besitzer (Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
heute = d.date(2026, 11, 28)
reg = [('E-001', 'svc-scanner', 'it-betrieb', d.date(2027, 3, 1)), ('E-002', 'tom', 'vertrieb', d.date(2026, 10, 15)), ('E-003', 'ben', '', d.date(2027, 1, 1))]
for i, w, b, bis in reg:
    f = []
    if not b: f.append('kein Besitzer')
    if bis < heute: f.append('abgelaufen')
    elif (bis - heute).days < 30: f.append('läuft bald ab')
    print('%-6s %-12s %s' % (i, w, '; '.join(f) or 'ok'))
PY
step "4. Compliance-Zuordnung: Anforderung zu Richtlinie (Beispielkatalog, keine echte Norm)"
python3 - <<'PY'
z = {'ANF-01 Starke Authentifizierung für alle': ['CA001'], 'ANF-02 Schutz privilegierter Konten': ['CA010'], 'ANF-03 Keine veralteten Protokolle': ['CA070'], 'ANF-04 Zugriff nur von verwalteten Geräten': []}
for a, r in z.items(): print('%-46s %s' % (a, ', '.join(r) or 'LÜCKE'))
PY
echo "Der Katalog ist erfunden; die Zuordnung zu Normen (z. B. ISO 27001, BSI) wurde nicht geprüft."
step "5. Änderungsmanagement: Pflichtangaben im Änderungsantrag prüfen (formal)"
python3 - <<'PY'
a = dict(titel='CA070 aktivieren', begruendung='Alt-Protokolle ablösen', test='Bericht-Modus 14 Tage', rueckfall='Zustand auf Bericht setzen', genehmiger='', ausfuehrender='anna')
fehlt = [k for k, v in a.items() if not v]; print('Fehlende Angaben:', fehlt or 'keine')
print('Vier-Augen-Prinzip: Genehmiger muss von Ausführendem verschieden sein')
PY
step "6. Richtlinien-Review: Richtlinien ohne Treffer in 90 Tagen (Kandidaten zur Prüfung, erfundene Zahlen)"
python3 - <<'PY'
t = {'CA001': 12000, 'CA010': 85, 'CA070': 0, 'CA090': 3}
for p, n in sorted(t.items(), key=lambda x: x[1]): print('%-6s Treffer in 90 Tagen: %6d %s' % (p, n, '-> prüfen (obsolet oder zu eng?)' if n == 0 else ''))
PY
step "7. Minimale Rechte für die Verwaltung: wer darf Richtlinien ändern? (Rollenprüfung)"
python3 - <<'PY'
z = [('anna', 'Conditional-Access-Administrator'), ('ben', 'Globaler Administrator'), ('cem', 'Sicherheitsleser')]
for n, r in z: print('%-5s %-34s %s' % (n, r, 'prüfen: sehr hohe Rolle' if r == 'Globaler Administrator' else 'ok'))
PY
echo "Welche Rolle welche Aktion erlaubt, steht in der Microsoft-Dokumentation (hier nicht geprüft)."
step "8. Bericht für das Management: Kennzahlen als Text (Beispielwerte)"
python3 - <<'PY'
k = dict(abdeckung_mfa=96, ausnahmen_offen=3, richtlinien_aktiv=14, review_ueberfaellig=1)
print('Zusammenfassung: MFA-Abdeckung %d %%, %d offene Ausnahmen, %d aktive Richtlinien, %d überfälliges Review.' % tuple(k.values()))
PY

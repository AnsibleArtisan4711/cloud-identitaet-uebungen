#!/usr/bin/env bash
# Modul 2: Identität mit Entra ID. Modelle mit Python 3 und erfundenen Daten: Benutzer-Import mit Prüfung, Rollen und PIM, Synchronisationsmethoden, Kennwort-Zurücksetzen, MFA-Registrierung, Risiko, Joiner-Mover-Leaver, Synchronisationsfehler. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Benutzer- und Gruppenverwaltung: Massenimport aus CSV prüfen, bevor er läuft (erfundene Daten)"
cat > benutzer.csv <<'C'
upn,name,abteilung
anna@lab.example,Anna Muster,Vertrieb
ben@lab.example,Ben Beispiel,
cem@fremd.example,Cem Test,IT
anna@lab.example,Anna Doppel,IT
C
python3 - <<'PY'
import csv
dom = {'lab.example'}; gesehen = set(); ok = 0
for z in csv.DictReader(open('benutzer.csv')):
    f = []
    if z['upn'].split('@')[1] not in dom: f.append('Domäne nicht im Tenant')
    if z['upn'] in gesehen: f.append('doppelt')
    if not z['abteilung']: f.append('Abteilung leer')
    gesehen.add(z['upn']); ok += not f; print('%-20s %s' % (z['upn'], '; '.join(f) or 'ok'))
print('Importierbar:', ok, 'von 4')
PY
step "2. Rollen und befristete Rollen (PIM-Gedanke): wer ist gerade privilegiert? (Zeitmodell, Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
heute = d.date(2026, 11, 28)
for n, r, bis in [('anna', 'Benutzerverwaltung', None), ('ben', 'Globaler Administrator', d.date(2026, 11, 30)), ('cem', 'Globaler Administrator', d.date(2026, 11, 1))]:
    print('%-5s %-24s %s' % (n, r, 'dauerhaft' if bis is None else ('aktiv bis %s' % bis if bis >= heute else 'abgelaufen')))
PY
echo "Funktionsumfang und Lizenzbedarf von Privileged Identity Management wurden nicht geprüft."
step "3. Authentifizierungsmethoden der Synchronisation vergleichen: Kennwort-Hash, Durchleitung, Verbund (Entscheidungstabelle)"
python3 - <<'PY'
t = [('Kennwort-Hash-Sync', 'Hash wird synchronisiert', 'Cloud prüft', 'unabhängig vom lokalen AD bei Ausfall'), ('Durchleitung', 'kein Hash in der Cloud', 'lokaler Agent prüft', 'lokaler Agent nötig'), ('Verbund', 'lokaler Verbundserver', 'lokal prüft', 'größter Betriebsaufwand')]
for r in t: print('%-20s %-26s %-22s %s' % r)
PY
echo "Die Einordnung ist Fachwissen und nicht gegen die aktuelle Dokumentation geprüft."
step "4. Kennwort-Zurücksetzen durch den Benutzer: Voraussetzungen prüfen (Checkliste, Modell)"
python3 - <<'PY'
for b, m in [('anna', 2), ('ben', 1), ('cem', 0)]: print('%-5s registrierte Methoden %d -> %s' % (b, m, 'Selbstbedienung möglich' if m >= 2 else 'nicht möglich (zwei Methoden verlangt im Beispiel)'))
PY
echo "Wie viele Methoden ein echter Tenant verlangt, ist eine Einstellung (hier nur als Beispiel angenommen)."
step "5. MFA-Registrierungskampagne: Zeitplan und Quote (Rechnung, erfundene Zahlen)"
python3 - <<'PY'
tage = [(0, 120), (7, 480), (14, 900), (21, 1100), (28, 1150)]
for t, n in tage: print('Tag %2d: %4d von 1200 registriert (%.0f %%)' % (t, n, 100 * n / 1200))
PY
step "6. Risiko-Meldungen sortieren (Identity Protection als Modell, erfundene Meldungen)"
python3 - <<'PY'
m = [('anna', 'hoch', 2), ('cem', 'mittel', 5), ('ben', 'niedrig', 30)]
stufe = {'hoch': 3, 'mittel': 2, 'niedrig': 1}
for n, r, a in sorted(m, key=lambda x: (-stufe[x[1]], -x[2])): print('%-5s %-8s offen seit %2d Tagen' % (n, r, a))
PY
step "7. Joiner, Mover, Leaver: Aufgaben je Ereignis (Ablauftabelle)"
python3 - <<'PY'
a = {'Eintritt': ['Konto anlegen', 'Lizenz zuweisen', 'Gruppen nach Abteilung'], 'Wechsel': ['Gruppen anpassen', 'Rollen prüfen'], 'Austritt': ['Anmeldung sperren', 'Sitzungen widerrufen', 'Postfach sichern', 'Lizenz entziehen']}
for k, v in a.items(): print('%-9s %s' % (k, ' -> '.join(v)))
PY
step "8. Synchronisationsfehler einordnen: Fehlerbild zu Ursache (Protokollzeilen erfunden)"
python3 - <<'PY'
z = ['2026-11-28 08:00 objekt anna Attribut doppelt (proxyAddresses)', '2026-11-28 08:05 objekt ben UPN-Suffix nicht im Tenant', '2026-11-28 08:10 objekt cem OK']
u = {'doppelt': 'Duplikat bereinigen', 'UPN-Suffix': 'Domäne hinzufügen oder UPN ändern', 'OK': 'keine'}
for l in z: print('%-60s -> %s' % (l, next(v for k, v in u.items() if k in l)))
PY

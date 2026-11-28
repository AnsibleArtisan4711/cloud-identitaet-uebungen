#!/usr/bin/env bash
# Modul 1: Architektur und Rollen von Microsoft 365. Modelle mit Python 3 und erfundenen Daten: Aufgabenlandkarte, Tenant-Grundlagen, Lizenzen und Servicepläne, Admin-Center, Rollen und minimale Rechte, Hybrid-Architektur, Domänen und DNS, Governance-Baseline. Es läuft kein Microsoft 365 und kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Aufgabenlandkarte eines Microsoft-365-Administrators (eigene Zuordnung, ohne Prüfungsgewichte)"
python3 - <<'PY'
b = [('Identität und Zugriff', 'Modul 2, 3'), ('Dienste (Mail, Dateien, Teams)', 'Modul 5, 6, 7'), ('Geräte und Apps', 'Modul 4, 8'), ('Sicherheit', 'Modul 9'), ('Compliance', 'Modul 10'), ('Betrieb und Automatisierung', 'Modul 11, 12')]
for n, m in b: print('%-34s %s' % (n, m))
PY
echo "Die Landkarte ist eine eigene Ordnung; offizielle Prüfungsbereiche und Gewichte wurden nicht gelesen."
step "2. Tenant-Grundlagen: ein Verzeichnis, viele Dienste (Modell eines Tenants, erfundene Daten)"
python3 - <<'PY'
t = dict(name='lab.example', region='Europa', dienste=['Entra ID', 'Exchange Online', 'SharePoint Online', 'Teams'], benutzer=1200)
print('Tenant %(name)s in Region %(region)s mit %(benutzer)d Benutzern' % t); print('Dienste:', ', '.join(t['dienste']))
PY
echo "Datenstandort und Dienstumfang eines echten Tenants hängen vom Vertrag ab (Fachwissen, nicht geprüft)."
step "3. Lizenzen und Servicepläne: Pläne vergleichen, Servicepläne gezielt abschalten (erfundene Pläne)"
python3 - <<'PY'
plaene = {'Basis': {'Exchange', 'Teams', 'SharePoint'}, 'Standard': {'Exchange', 'Teams', 'SharePoint', 'Office-Apps'}, 'Sicherheit': {'Exchange', 'Teams', 'SharePoint', 'Office-Apps', 'Defender', 'Purview'}}
for n, s in plaene.items(): print('%-11s %d Servicepläne' % (n, len(s)))
print('Standard ohne Teams:', sorted(plaene['Standard'] - {'Teams'}))
print('Zusatz von Sicherheit gegenüber Standard:', sorted(plaene['Sicherheit'] - plaene['Standard']))
PY
echo "Die echten Lizenzpläne und ihre Servicepläne wurden nicht geprüft; hier sind sie erfunden."
step "4. Admin-Center unterscheiden: Aufgabe zu Portal (Zuordnung, Fachwissen)"
python3 - <<'PY'
z = [('Benutzer und Lizenzen', 'Microsoft-365-Admin-Center'), ('Anmeldeschutz', 'Entra-Admin-Center'), ('Postfächer und Mailflow', 'Exchange-Admin-Center'), ('Richtlinien für Besprechungen', 'Teams-Admin-Center'), ('Aufbewahrung und DLP', 'Purview-Portal')]
for a, p in z: print('%-30s -> %s' % (a, p))
PY
step "5. Rollen und minimale Rechte: Aufgabe zu kleinster passender Rolle (Zuordnung, erfundene Rangfolge)"
python3 - <<'PY'
rollen = [('Leser', 0), ('Helpdesk', 1), ('Benutzerverwaltung', 2), ('Exchange-Verwaltung', 3), ('Globaler Administrator', 9)]
aufgaben = [('Kennwort zurücksetzen', 1), ('Benutzer anlegen', 2), ('Postfachregel ändern', 3), ('Rollen vergeben', 9)]
for a, n in aufgaben: print('%-24s -> %s' % (a, next(r for r, s in rollen if s >= n)))
print('Globale Administratoren (Anzahl) im Beispiel: 2 -> wenige und überwacht')
PY
echo "Welche echte Rolle welche Aufgabe erlaubt, steht in der Microsoft-Dokumentation und wurde nicht geprüft."
step "6. Cloud-only, Hybrid und Koexistenz: Entscheidung nach Merkmalen (Regelmodell)"
python3 - <<'PY'
for n, lokal, plan in [('Neugründung', False, False), ('Konzern mit lokalem AD', True, False), ('Migration von lokalem Exchange', True, True)]:
    print('%-32s -> %s' % (n, 'Hybrid mit Koexistenz' if lokal and plan else ('Hybrid Identity' if lokal else 'Cloud-only')))
PY
step "7. Domänen und DNS: Pflichteinträge je Domäne prüfen (erfundene Zonendatei)"
cat > zone.txt <<'Z'
lab.example MX 10 mail.protection.example
lab.example TXT v=spf1 include:spf.example -all
lab.example TXT verify=abc123
Z
python3 - <<'PY'
z = [l.split(None, 2) for l in open('zone.txt')]
typen = {(n, t) for n, t, _ in z}
print('MX vorhanden:', ('lab.example', 'MX') in typen); print('SPF vorhanden:', any(w.startswith('v=spf1') for _, t, w in z if t == 'TXT')); print('Verifizierung vorhanden:', any(w.startswith('verify=') for _, t, w in z))
print('Fehlt: autodiscover (CNAME)' if ('autodiscover.lab.example', 'CNAME') not in typen else 'autodiscover ok')
PY
echo "Welche Einträge ein echter Tenant verlangt, nennt das Admin-Center; die Namen im Beispiel sind erfunden."
step "8. Governance-Baseline: Benennungsmuster prüfen (Regelprüfung)"
python3 - <<'PY'
import re
for n in ['GRP-Vertrieb-Team', 'grp vertrieb', 'GRP-IT-Projekt-Alpha', 'test']: print('%-24s %s' % (n, 'ok' if re.fullmatch(r'GRP-[A-Za-z]+(-[A-Za-z]+)*', n) else 'entspricht nicht dem Schema'))
PY

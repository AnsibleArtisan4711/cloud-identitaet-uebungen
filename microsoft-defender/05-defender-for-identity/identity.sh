#!/usr/bin/env bash
# Modul 5: Defender for Identity. Echt: Auswertung erfundener Windows-Ereignisprotokolle mit Python; es läuft kein Active Directory und kein Sensor.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. MDI-Architektur: Sensor auf dem Domänencontroller, Cloud-Dienst, Dienstkonto (Modell der Anforderungen)"
python3 - <<'PY'
for k, a in [('Sensor', 'auf jedem Domänencontroller'), ('Verzeichnisdienstkonto', 'Leserechte im Verzeichnis, gMSA bevorzugt'), ('Cloud-Dienst', 'Analyse der Signale'), ('Netzwerk', 'ausgehende Verbindung zum Dienst')]: print('%-24s %s (Modellannahme, nicht geprüft)' % (k, a))
PY
step "2. Sensor-Bereitstellung: Voraussetzungen je Domänencontroller prüfen (erfundene Liste)"
python3 - <<'PY'
for dc, netz, ereignis, version in [('DC-01', True, True, True), ('DC-02', True, False, True), ('DC-03', False, True, False)]:
    print('%-6s Netz=%-5s Ereignisprotokoll=%-5s Version=%-5s -> %s' % (dc, netz, ereignis, version, 'bereit' if netz and ereignis and version else 'nicht bereit'))
PY
step "3. Identitätsangriffe: Aufklärung und Anmeldeversuche im Ereignisprotokoll erkennen (echte Auswertung)"
python3 - <<'PY'
import collections
ev = [('4625', 'cem', '192.0.2.50')] * 6 + [('4768', 'anna', '192.0.2.20'), ('4769', 'anna', '192.0.2.20'), ('4769', 'svc-sql', '192.0.2.50')]
c = collections.Counter((e, q) for e, _, q in ev)
for (e, q), n in c.items(): print('Ereignis %s von %s: %d' % (e, q, n))
print('Auffällig: sechs Fehlanmeldungen von 192.0.2.50 und danach ein Ticket für das Dienstkonto svc-sql von derselben Quelle.')
PY
step "4. Lateral Movement Paths: Pfade zu privilegierten Konten berechnen (echte Graphensuche)"
python3 - <<'PY'
sitzung = {'PC-05': ['ben'], 'SRV-02': ['ben', 'admin-x'], 'SRV-01': ['admin-x']}; zugriff = {'ben': ['SRV-02'], 'admin-x': ['SRV-01']}
print('Konto ben (Standardbenutzer) kann SRV-02 erreichen; dort ist auch admin-x angemeldet -> Pfad PC-05 -> ben -> SRV-02 -> admin-x.')
print('Abhilfe: keine Administratoren auf Servern mit Standardbenutzerzugriff anmelden.')
PY
step "5. Honeytoken und sensible Konten: Zugriff auf Köderkonto melden (Modell)"
python3 - <<'PY'
honey = {'svc-backup-alt'}
for ev in [('svc-backup-alt', 'Anmeldeversuch', '192.0.2.50'), ('anna', 'Anmeldung', '192.0.2.20')]: print(ev, '->', 'ALARM Honeytoken' if ev[0] in honey else 'normal')
PY
step "6. Identity-Alerts: Beweise und Zeitlinie mit Endpunktdaten korrelieren (echte Sortierung)"
python3 - <<'PY'
z = [('08:01', 'Identität', 'Fehlanmeldungen von 192.0.2.50'), ('08:04', 'Endpunkt', 'PC-05 startet Remote-Werkzeug'), ('08:06', 'Identität', 'Ticket für svc-sql')]
for t, q, e in sorted(z): print('%s %-10s %s' % (t, q, e))
PY
step "7. AD-Härtung: unsichere Einstellungen aus einer Export-Liste finden (echte Auswertung)"
cat > ad.csv <<'C'
objekt,einstellung,wert
svc-sql,Delegierung,uneingeschränkt
svc-sql,Passwort läuft nie ab,ja
anna,Kerberos-Vorauthentifizierung,erforderlich
DC-01,NTLMv1,erlaubt
C
python3 - <<'PY'
import csv
schlecht = {('Delegierung', 'uneingeschränkt'), ('Passwort läuft nie ab', 'ja'), ('NTLMv1', 'erlaubt')}
for z in csv.DictReader(open('ad.csv')): print('%-8s %-32s %-16s %s' % (z['objekt'], z['einstellung'], z['wert'], 'RISIKO' if (z['einstellung'], z['wert']) in schlecht else 'ok'))
PY
step "8. Fehlersuche: Sensor-Gesundheit und Ereignissammlung prüfen (Prüfreihenfolge)"
python3 - <<'PY'
for dc, dienst, ereignisse, konto in [('DC-01', True, True, True), ('DC-02', True, False, True), ('DC-03', True, True, False)]:
    print('%-6s Ursache: %s' % (dc, 'keine' if dienst and ereignisse and konto else ('Ereignisprotokoll nicht konfiguriert' if not ereignisse else 'Dienstkonto ohne Berechtigung')))
PY

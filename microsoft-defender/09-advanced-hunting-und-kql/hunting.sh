#!/usr/bin/env bash
# Modul 9: Advanced Hunting und KQL. Die KQL-Abfragen stehen als Text; sie werden NICHT ausgeführt (kein Defender). Gleichwertige Auswertungen laufen mit Python/pandas an erfundenen Tabellen.
. "$(dirname "$0")/../lab.sh"
lab_up
cat > tabellen.py <<'PY'
import pandas as pd
proz = pd.DataFrame([
 ('2026-11-29 08:00', 'PC-01', 'anna', 'winword.exe', 'powershell.exe', '-enc AAA'),
 ('2026-11-29 08:05', 'PC-01', 'anna', 'powershell.exe', 'rclone.exe', 'copy x 203.0.113.9'),
 ('2026-11-29 09:00', 'PC-02', 'ben', 'explorer.exe', 'notepad.exe', '')], columns=['Zeit', 'Gerät', 'Konto', 'Eltern', 'Prozess', 'Befehl'])
netz = pd.DataFrame([('2026-11-29 08:06', 'PC-01', '203.0.113.9', 443, 90000), ('2026-11-29 09:10', 'PC-02', '192.0.2.10', 443, 100)], columns=['Zeit', 'Gerät', 'Ziel', 'Port', 'Bytes'])
mail = pd.DataFrame([('2026-11-29 07:55', 'anna', 'ceo@lab-firma.invalid', 'Dringend: Zahlung'), ('2026-11-29 07:56', 'ben', 'ceo@lab-firma.invalid', 'Dringend: Zahlung')], columns=['Zeit', 'Empfänger', 'Absender', 'Betreff'])
anm = pd.DataFrame([('2026-11-29 08:20', 'anna', '203.0.113.7', 'Fehler'), ('2026-11-29 08:21', 'anna', '203.0.113.7', 'Erfolg')], columns=['Zeit', 'Konto', 'IP', 'Ergebnis'])
PY
step "1. Grundlagen: Hunting-Frage in eine KQL-Abfrage übersetzen (Text) und gleichwertig auswerten (pandas)"
cat <<'K'
KQL (nicht ausgeführt):
DeviceProcessEvents
| where Timestamp > ago(1d) and InitiatingProcessFileName == "winword.exe"
| project Timestamp, DeviceName, FileName, ProcessCommandLine
K
python3 - <<'PY'
from tabellen import *
print(proz[proz.Eltern == 'winword.exe'][['Zeit', 'Gerät', 'Prozess', 'Befehl']].to_string(index=False))
PY
step "2. Endpunkt-Tabellen: Prozesskette und Netzwerkverbindung verbinden (Join in pandas)"
cat <<'K'
KQL (nicht ausgeführt):
DeviceProcessEvents | where FileName == "rclone.exe"
| join kind=inner DeviceNetworkEvents on DeviceId | project Timestamp, DeviceName, RemoteIP, SentBytes
K
python3 - <<'PY'
from tabellen import *
j = proz[proz.Prozess == 'rclone.exe'].merge(netz, on='Gerät'); print(j[['Gerät', 'Prozess', 'Ziel', 'Bytes']].to_string(index=False))
PY
step "3. E-Mail- und Identitätstabellen: Kampagne und Anmeldeverlauf (Gruppierung in pandas)"
cat <<'K'
KQL (nicht ausgeführt): EmailEvents | summarize Empfänger=dcount(RecipientEmailAddress) by SenderFromAddress, Subject
K
python3 - <<'PY'
from tabellen import *
print(mail.groupby(['Absender', 'Betreff']).Empfänger.nunique().to_string()); print(anm.to_string(index=False))
PY
step "4. Cloud-App-Ereignisse: ungewöhnliche Downloads nach Schwellwert (pandas)"
python3 - <<'PY'
import pandas as pd
d = pd.DataFrame({'Konto': ['anna', 'ben', 'cem'], 'Downloads': [12, 14, 480]}); m, s = d.Downloads.mean(), d.Downloads.std()
d['auffällig'] = d.Downloads > m + 1 * s; print(d.to_string(index=False))
PY
step "5. Methodik: Hypothese, MITRE-Technik und Fehlalarme (Struktur der Jagd)"
python3 - <<'PY'
print({'Hypothese': 'Office startet PowerShell mit kodiertem Befehl', 'Technik': 'Execution (T1059, nach Fachwissen)', 'Datenquelle': 'DeviceProcessEvents', 'Ausnahme': 'bekannte Verwaltungsskripte per Hash ausschließen'})
PY
step "6. Custom Detection: Regel mit Entitätszuordnung und Frequenz festlegen (Dokument, nicht aktiviert)"
python3 - <<'PY'
import json
print(json.dumps({'name': 'Office startet kodiertes PowerShell', 'frequenz': 'stündlich', 'schwere': 'hoch', 'entitäten': {'gerät': 'Gerät', 'konto': 'Konto'}, 'aktion': 'Vorfall anlegen'}, ensure_ascii=False, indent=1))
PY
step "7. Threat Intelligence: Indikatoren mit den Netzwerkdaten abgleichen (echt)"
python3 - <<'PY'
from tabellen import *
ioc = {'203.0.113.9': 'Exfiltrationsziel (erfunden)'}
for _, z in netz.iterrows(): print(z.Gerät, z.Ziel, '->', ioc.get(z.Ziel, 'kein Treffer'))
PY
step "8. Operationalisierung: Ergebnis in Vorfall, Ticket und Verbesserung überführen (Ablauf)"
python3 - <<'PY'
for i, s in enumerate(['Treffer prüfen (wahr/falsch)', 'Wahr: Vorfall anlegen und Owner setzen', 'Ticket für Betrieb (Maßnahme)', 'Abfrage in die Bibliothek mit Beschreibung', 'Erkennungsregel ableiten'], 1): print('%d. %s' % (i, s))
PY

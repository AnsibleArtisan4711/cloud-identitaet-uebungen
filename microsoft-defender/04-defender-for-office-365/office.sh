#!/usr/bin/env bash
# Modul 4: Defender for Office 365. Echt: E-Mail-Kopfzeilen, URL- und Anhangsprüfung mit Python an erfundenen Nachrichten; keine Zustellung, kein Defender.
. "$(dirname "$0")/../lab.sh"
lab_up
cat > m1.eml <<'M'
From: "Geschäftsführung" <ceo@lab-firma.invalid>
Reply-To: zahlung@fremd.invalid
To: anna@lab.example
Subject: Dringend: Zahlung
Authentication-Results: lab.example; spf=fail; dkim=none; dmarc=fail
Content-Type: text/plain

Bitte sofort zahlen. Details: http://login.lab.example.pruefung.invalid/x
M
step "1. Bedrohungsmodell: Phishing, Malware, BEC und Spoofing an einer Nachricht erkennen (echte Kopfzeilenauswertung)"
python3 - <<'PY'
import email
m = email.message_from_file(open('m1.eml')); ar = m['Authentication-Results']
print('Antwortadresse weicht ab:', m['Reply-To'].split('@')[1] != m['From'].split('@')[1].rstrip('>')); print('SPF/DKIM/DMARC:', ar.split(';')[1:])
print('Einordnung: Spoofing + BEC-Muster (Geldforderung, Dringlichkeit)')
PY
step "2. Anti-Phishing: Impersonation-Schutz für VIPs und Domänen (Regelmodell)"
python3 - <<'PY'
vip = {'Geschäftsführung': 'ceo@lab.example'}
for anzeige, adresse in [('Geschäftsführung', 'ceo@lab-firma.invalid'), ('Geschäftsführung', 'ceo@lab.example'), ('Kollege', 'kollege@fremd.invalid')]:
    print('%-18s %-24s -> %s' % (anzeige, adresse, 'IMPERSONATION-VERDACHT' if anzeige in vip and adresse != vip[anzeige] else 'ok'))
PY
step "3. Safe Links: URL prüfen, bevor sie geöffnet wird (Modell der Zeitpunkt-des-Klicks-Prüfung)"
python3 - <<'PY'
import re
for u in ['https://docs.lab.example/plan', 'http://login.lab.example.pruefung.invalid/x']:
    h = re.match(r'https?://([^/]+)', u).group(1); ok = h.endswith('.lab.example') or h == 'lab.example'
    print('%-46s -> %s' % (u, 'erlaubt' if ok else 'BLOCKIEREN (Domäne gehört nicht zu lab.example)'))
PY
step "4. Safe Attachments: Detonation vor Zustellung gegen Dynamic Delivery (Modell mit Wartezeiten)"
python3 - <<'PY'
for n, t in [('Vertrag.pdf', 20), ('Makro.xlsm', 90)]: print('%-12s Analyse %3d s: ohne Dynamic Delivery verzögert sich die ganze Mail; mit Dynamic Delivery kommt der Text sofort, der Anhang nach Prüfung.' % (n, t))
PY
step "5. Quarantäne und Meldungen: Fehlalarme und Fehlklassifikationen zählen (Rechnung)"
python3 - <<'PY'
fp, tp, fn = 12, 88, 5
print('Fehlalarme %d, Treffer %d, übersehen %d -> Präzision %.1f %%, Trefferquote %.1f %%' % (fp, tp, fn, 100 * tp / (tp + fp), 100 * tp / (tp + fn)))
PY
step "6. Threat Explorer: Kampagne über Absender, Betreff und Empfänger bündeln (echte Auswertung)"
python3 - <<'PY'
import collections
mails = [('ceo@lab-firma.invalid', 'Dringend: Zahlung', 'anna'), ('ceo@lab-firma.invalid', 'Dringend: Zahlung', 'ben'), ('ceo@lab-firma.invalid', 'Dringend: Zahlung', 'cem'), ('news@fremd.invalid', 'Newsletter', 'anna')]
for k, n in collections.Counter((a, b) for a, b, _ in mails).items(): print('%-24s %-18s %d Empfänger' % (k[0], k[1], n), '-> Kampagne, nachträglich entfernen' if n >= 3 else '')
PY
step "7. Teams und SharePoint: gemeldete Dateien und Links über Dienste hinweg verfolgen (Modell)"
python3 - <<'PY'
fund = [('Datei x.docm', 'SharePoint', 'geteilt in 3 Teams-Kanälen'), ('Link y.invalid', 'Teams', '5 Klicks')]
for n, o, w in fund: print('%-14s gefunden in %-10s %s -> überall sperren und Empfänger informieren' % (n, o, w))
PY
step "8. Mailflow-Fehlersuche: Zustellweg und Richtlinie, die gegriffen hat (echte Auswertung der Received-Zeilen)"
cat > m2.eml <<'M'
Received: from a.fremd.invalid (203.0.113.9) by mx.lab.example; Sat, 28 Nov 2026 08:00:03 +0000
Received: from b.fremd.invalid (198.51.100.4) by a.fremd.invalid; Sat, 28 Nov 2026 08:00:01 +0000
X-Policy: Anti-Spam=hoch; Aktion=Quarantaene
Subject: Rechnung
M
python3 - <<'PY'
import email
m = email.message_from_file(open('m2.eml'))
for i, r in enumerate(reversed(m.get_all('Received')), 1): print('Hop %d: %s' % (i, r.split(';')[0]))
print('Richtlinie:', m['X-Policy'])
PY

#!/usr/bin/env bash
# Modul 5: Exchange Online. Modelle mit Python 3 und erfundenen Daten; Kopfzeilen werden mit dem Python-Modul email wirklich ausgewertet. Es läuft kein Exchange Online; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Empfängerverwaltung: Empfängerarten und Adressen prüfen (erfundene Empfänger)"
python3 - <<'PY'
e = [('anna@lab.example', 'Postfach'), ('vertrieb@lab.example', 'Gruppe'), ('partner@fremd.example', 'Kontakt'), ('anna@lab.example', 'Alias')]
g = {}
for a, t in e: g.setdefault(a, []).append(t)
for a, t in g.items(): print('%-24s %s' % (a, t if len(t) == 1 else 'KONFLIKT: Adresse doppelt vergeben %s' % t))
PY
step "2. Postfachtypen: Benutzer, freigegeben, Raum, Gerät (Zuordnung nach Merkmalen)"
python3 - <<'PY'
for n, anm, pers in [('Vertriebs-Sammelpostfach', False, False), ('Besprechungsraum A', True, False), ('Anna Muster', False, True)]:
    print('%-26s -> %s' % (n, 'Benutzerpostfach' if pers else ('Raumpostfach' if anm else 'Freigegebenes Postfach')))
print('Ein freigegebenes Postfach braucht im Beispiel keine eigene Lizenz; Größen- und Lizenzgrenzen sind Fachwissen und nicht geprüft.')
PY
step "3. Mailfluss: Transportregel auf Nachrichten anwenden (kleines Regelmodell)"
python3 - <<'PY'
regeln = [dict(name='R1 Extern-Hinweis', wenn=lambda m: not m['an'].endswith('@lab.example'), dann='Hinweis anfügen'), dict(name='R2 Vertraulich', wenn=lambda m: 'vertraulich' in m['betreff'].lower() and not m['an'].endswith('@lab.example'), dann='blockieren')]
for m in [dict(an='ben@lab.example', betreff='Plan'), dict(an='x@fremd.example', betreff='Angebot'), dict(an='x@fremd.example', betreff='VERTRAULICH Preise')]:
    print('%-22s %-20s -> %s' % (m['an'], m['betreff'], [r['dann'] for r in regeln if r['wenn'](m)] or 'keine Regel'))
PY
echo "Die Reihenfolge und Wirkung echter Transportregeln wurde nicht geprüft."
step "4. Spam- und Schadsoftware-Schutz: Entscheidung nach Bewertung (Modell mit erfundenen Schwellen)"
python3 - <<'PY'
for p in (1, 5, 7, 9): print('Bewertung %d -> %s' % (p, 'zustellen' if p < 5 else ('Junk-Ordner' if p < 7 else ('Quarantäne' if p < 9 else 'ablehnen'))))
PY
step "5. Rollen und Rollengruppen: Delegation mit minimalen Rechten (Prüfung)"
python3 - <<'PY'
g = {'Helpdesk': ['Postfach lesen'], 'Compliance': ['Suchen', 'Exportieren'], 'Organisation': ['Alles']}
for n, r in g.items(): print('%-13s %-22s %s' % (n, r, 'prüfen: sehr weit' if 'Alles' in r else 'ok'))
PY
step "6. Archivierung und Aufbewahrung: Größe und Zeit (Rechnung, erfundene Zahlen)"
python3 - <<'PY'
pf = 50; arch = 100; zu = 2.5
print('Postfach %d GB, Archiv %d GB; Zuwachs %.1f GB/Jahr -> Postfach voll nach %.0f Jahren' % (pf, arch, zu, pf / zu))
print('Aufbewahrung 7 Jahre bei 20 MB Nachrichtenzuwachs je Tag: %.1f GB' % (7 * 365 * 20 / 1024))
PY
echo "Echte Größengrenzen und Aufbewahrungsfunktionen wurden nicht geprüft."
step "7. Migration: Verfahren nach Größe und Koexistenz wählen (Regelmodell)"
python3 - <<'PY'
for n, post, koex in [('Kleine Firma', 40, False), ('Mittlere Firma', 800, False), ('Konzern', 15000, True)]:
    print('%-16s %6d Postfächer -> %s' % (n, post, 'Hybrid' if koex else ('Cutover' if post <= 150 else 'Staged oder Hybrid')))
print('Die Grenzen im Modell sind erfunden; die echten Obergrenzen nennt die Dokumentation (nicht geprüft).')
PY
step "8. Fehlersuche: Nachrichtenverfolgung und Kopfzeilen auswerten (echte Analyse der Kopfzeilen mit dem Modul email)"
cat > nachricht.eml <<'M'
Received: from mx.fremd.example (203.0.113.9) by mail.lab.example; Sat, 28 Nov 2026 08:00:03 +0000
Received: from relay.fremd.example (198.51.100.4) by mx.fremd.example; Sat, 28 Nov 2026 08:00:01 +0000
From: partner@fremd.example
To: anna@lab.example
Subject: Angebot
Authentication-Results: lab.example; spf=fail; dkim=none
Message-ID: <1@fremd.example>

Text
M
python3 - <<'PY'
import email
m = email.message_from_file(open('nachricht.eml'))
print('Absender:', m['From'], '| Betreff:', m['Subject'])
print('Weg (von oben nach unten ist rückwärts):'); [print(' ', r[:70]) for r in m.get_all('Received')]
print('Prüfergebnis:', m['Authentication-Results'])
print('Befund: SPF fehlgeschlagen und keine DKIM-Signatur -> Nachricht verdächtig; Ursache beim Absender oder beim Weiterleiten.')
PY

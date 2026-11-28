#!/usr/bin/env bash
# Modul 3: Authentifizierung, MFA und Authentication Strengths. Modelle mit Python 3 (ca_model.py) und erfundenen Daten: MFA-Anforderung, Stärkestufen, phishingresistente Methoden, Registrierungsstand, Gäste, Methoden je App, Annahme der MFA, Fehlersuche. Es läuft kein Entra ID und keine MFA; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. MFA-Grundlage: Anmeldungen ohne und mit MFA (Modell der Anforderung)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA001-Alle-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['mfa'])]
for m in ['kennwort', 'mfa']:
    s = dict(benutzer='anna', gruppen=[], app='Teams', plattform='windows', client='browser', ip='203.0.113.9', mfa_staerke=m); print('%-9s -> %s' % (m, auswerten(p, s)[0]))
PY
step "2. Authentication Strengths: welche Methode erfüllt welche Stärke? (erfundene Zuordnung)"
python3 - <<'PY'
st = {'MFA': {'Authenticator-Push', 'Hardware-Schlüssel', 'Zertifikat', 'SMS'}, 'Passwortlos': {'Authenticator-Push', 'Hardware-Schlüssel'}, 'Phishingresistent': {'Hardware-Schlüssel', 'Zertifikat'}}
for n, m in st.items(): print('%-18s %s' % (n, sorted(m)))
print('SMS erfüllt Phishingresistent:', 'SMS' in st['Phishingresistent'])
PY
echo "Welche Methode welcher Stärke angehört, legt Microsoft fest; die Zuordnung hier ist ein Beispiel und nicht geprüft."
step "3. Phishingresistente MFA für Admins: Richtlinie wirkt je nach Methode"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA010-Admins-PhishingResistent', zustand='an', benutzer=dict(einschliessen=['admins']), apps=dict(einschliessen=['alle']), gewaehren=['phishingresistent'])]
for m in ['mfa', 'phishingresistent']:
    s = dict(benutzer='cem', gruppen=['admins'], app='Azure Portal', plattform='windows', client='browser', ip='203.0.113.9', mfa_staerke=m); print('%-18s -> %s' % (m, auswerten(p, s)[0]))
PY
step "4. Registrierung der Sicherheitsinformationen: Stand der Benutzer (Rechnung)"
python3 - <<'PY'
b = [('anna', 2), ('ben', 0), ('cem', 1), ('dora', 0)]
print('Ohne Methode:', [n for n, m in b if m == 0]); print('Nur eine Methode (kein Ersatz bei Verlust):', [n for n, m in b if m == 1])
print('Registrierungsquote: %.0f %%' % (100 * sum(1 for _, m in b if m > 0) / len(b)))
PY
step "5. MFA für Gäste: Annahme der MFA aus dem Heimatverzeichnis (Entscheidungsmodell)"
python3 - <<'PY'
for g, a in [('Partner A', True), ('Partner B', False)]: print('%-10s Vereinbarung zur Annahme der MFA: %-5s -> %s' % (g, a, 'MFA des Heimatverzeichnisses zählt' if a else 'MFA bei uns verlangen'))
PY
echo "Ob und wie eine Annahme eingerichtet wird, ist eine Einstellung und wurde nicht ausgeführt (Fachwissen)."
step "6. Stärkere Methoden je App: Zuordnung von Stärke zur Schutzklasse"
python3 - <<'PY'
m = [('Intranet', 'normal', 'MFA'), ('Personalsystem', 'hoch', 'Passwortlos'), ('Azure Portal', 'sehr hoch', 'Phishingresistent')]
for a, k, s in m: print('%-16s Schutzklasse %-10s Stärke %s' % (a, k, s))
PY
step "7. Benutzererfahrung und Einführung: Aufforderungen pro Tag schätzen (Rechnung, erfundene Zahlen)"
python3 - <<'PY'
n = 1200; pro_tag = 3; mit_wiederverwendung = 1
print('Aufforderungen je Tag ohne Sitzungswiederverwendung:', n * pro_tag, '; mit:', n * mit_wiederverwendung)
PY
echo "Zu viele Aufforderungen erzeugen Ermüdung; Sitzungsdauer (Modul 8) und Gerätezustand (Modul 5) senken sie."
step "8. Fehlersuche MFA: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Benutzer kann MFA nicht abschließen', 'Methode registriert, Gerät erreichbar, Zeit, Anmeldeprotokoll (Fehlercode)'), ('Admin kommt nicht mehr hinein', 'Notfallkonto verwenden, Richtlinie prüfen, Ausnahme nur befristet'), ('Gast wird in Schleife geschickt', 'Annahmevereinbarung, Richtlinie für Gäste')]: print('%-36s -> %s' % (s, p))
PY

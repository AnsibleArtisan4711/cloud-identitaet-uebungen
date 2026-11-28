#!/usr/bin/env bash
# Modul 4: Cloud-Apps, Ressourcen und Zugriffskontexte. Modelle mit Python 3 (ca_model.py) und erfundenen Daten: Auswahl der Apps, Abhängigkeiten, Azure-Verwaltung, lokale Apps über Proxy, Authentifizierungskontext, SaaS, Ausschlüsse, Fehlerbilder. Es läuft kein Entra ID; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Cloud-App-Auswahl: Richtlinie für alle Apps gegen Richtlinie für einzelne Apps (Abdeckung)"
python3 - <<'PY'
from ca_model import *
einzeln = [dict(name='CA005-Nur-Exchange-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['Exchange']), gewaehren=['mfa'])]
alle = [dict(name='CA001-Alle-Apps-MFA', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['alle']), gewaehren=['mfa'])]
for app in ['Exchange', 'SharePoint', 'Azure Portal']:
    s = dict(benutzer='anna', gruppen=[], app=app, plattform='windows', client='browser', ip='203.0.113.9')
    print('%-13s einzeln: %-21s alle: %s' % (app, auswerten(einzeln, s)[0], auswerten(alle, s)[0]))
PY
echo "Eine Richtlinie für alle Apps vermeidet Lücken; Ausnahmen sind dann bewusst, nicht versehentlich."
step "2. Abhängigkeiten zwischen Microsoft-365-Apps: Wirkung einer Richtlinie auf Folge-Apps (Modell, erfundene Abhängigkeit)"
python3 - <<'PY'
abh = {'Teams': ['SharePoint', 'Exchange'], 'Outlook': ['Exchange']}
print('Richtlinie nur für Exchange wirkt indirekt auf:', [a for a, d in abh.items() if 'Exchange' in d])
PY
echo "Welche App von welcher abhängt, ist Fachwissen und nicht geprüft; sieh es im Anmeldeprotokoll nach."
step "3. Azure-Verwaltung absichern: eigene Richtlinie für Portale und Verwaltungsschnittstellen (Modell)"
python3 - <<'PY'
from ca_model import *
p = [dict(name='CA012-Azure-Verwaltung', zustand='an', benutzer=dict(einschliessen=['alle']), apps=dict(einschliessen=['Azure Portal']), gewaehren=['mfa', 'compliant'], modus='alle')]
s = dict(benutzer='cem', gruppen=[], app='Azure Portal', plattform='windows', client='browser', ip='203.0.113.9', mfa_staerke='mfa')
print(auswerten(p, s)); s['geraet_compliant'] = True; print(auswerten(p, s)[0])
PY
step "4. Lokale Apps über Anwendungsproxy: Veröffentlichung und Richtlinie (Ablaufmodell)"
python3 - <<'PY'
for i, s in enumerate(['Anwendung lokal betreiben', 'Connector im Rechenzentrum installieren', 'Anwendung in der Cloud-Verwaltung veröffentlichen', 'Richtlinie auf die veröffentlichte App anwenden'], 1): print(i, s)
PY
echo "Der Anwendungsproxy und die Einrichtung wurden nicht ausgeführt; das Modell zeigt nur die Schritte (Fachwissen)."
step "5. Authentifizierungskontext: Schutz einer Aktion statt einer App (Modell)"
python3 - <<'PY'
aktionen = [('Dokument lesen', None), ('Vertrauliche Bibliothek öffnen', 'c1: starke Authentifizierung'), ('Export aller Daten', 'c1: starke Authentifizierung')]
for a, k in aktionen: print('%-32s %s' % (a, k or 'normale Richtlinie'))
PY
step "6. SaaS-Integration: Einmalanmeldung und Richtlinienabdeckung (Inventar, erfundene Apps)"
python3 - <<'PY'
a = [('Personal-SaaS', True, True), ('Alt-Tool', False, False), ('CRM', True, False)]
for n, sso, abgedeckt in a: print('%-14s Einmalanmeldung %-5s Richtlinie greift %-5s %s' % (n, sso, abgedeckt, 'ok' if sso and abgedeckt else 'Lücke'))
PY
step "7. Ausschlüsse von Apps dokumentieren: Pflichtangaben prüfen (Modell)"
python3 - <<'PY'
aus = [dict(app='Alt-Tool', grund='unterstützt keine MFA', bis='2027-03-01', besitzer='it-betrieb'), dict(app='CRM', grund='', bis='', besitzer='')]
for a in aus: print('%-9s %s' % (a['app'], 'ok' if all(a.values()) else 'unvollständig: ' + ', '.join(k for k, v in a.items() if not v)))
PY
step "8. Fehlerbilder bei App-Zugriff: Symptom zu Prüfschritt"
python3 - <<'PY'
for s, p in [('Zugriff nur in einer App blockiert', 'Anmeldeprotokoll: welche Richtlinie, welche App-ID'), ('Schleife bei der Anmeldung', 'Abhängige Apps, Gerätestatus, Token'), ('Lokale App nicht erreichbar', 'Connector, Name, Richtlinie')]: print('%-36s -> %s' % (s, p))
PY

#!/usr/bin/env bash
# Modul 6: SharePoint Online und OneDrive. Modelle mit Python 3 und erfundenen Daten: Struktur, Speicher, Berechtigungen, Freigabe, Metadaten, Synchronisation, Lebenszyklus, Berichte. Es läuft kein SharePoint und kein OneDrive; nichts davon ist dort ausgeführt.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/ca_model.py" .
step "1. Struktur: Websites, Hubs und Bibliotheken als Baum (Modell)"
python3 - <<'PY'
b = {'Hub Vertrieb': {'Site Vertrieb Nord': ['Angebote', 'Verträge'], 'Site Vertrieb Süd': ['Angebote']}, 'Hub Personal': {'Site Personal': ['Bewerbungen']}}
for h, s in b.items():
    print(h)
    for n, l in s.items(): print('  ', n, '->', ', '.join(l))
PY
step "2. OneDrive: Speicher je Benutzer und Grenzen (Rechnung, erfundene Werte)"
python3 - <<'PY'
b = {'anna': 180, 'ben': 940, 'cem': 1100}; grenze = 1024
for n, g in b.items(): print('%-5s %4d GB von %d GB (%3.0f %%) %s' % (n, g, grenze, 100 * g / grenze, '-> Grenze überschritten' if g > grenze else ''))
PY
echo "Die echten Grenzen hängen von Plan und Einstellung ab (nicht geprüft)."
step "3. Berechtigungen: wirksame Rechte aus Gruppe, direkter Freigabe und Vererbung (Modell)"
python3 - <<'PY'
bib = {'Site': {'Besitzer': ['anna'], 'Mitglieder': ['ben', 'cem']}, 'Bibliothek Verträge': {'eindeutig': True, 'Mitglieder': ['ben']}}
for n in ('anna', 'ben', 'cem'):
    s = 'Besitzer' if n in bib['Site']['Besitzer'] else ('Mitglied' if n in bib['Site']['Mitglieder'] else 'kein')
    v = s if not bib['Bibliothek Verträge']['eindeutig'] else ('Besitzer (bleibt)' if s == 'Besitzer' else ('Mitglied' if n in bib['Bibliothek Verträge']['Mitglieder'] else 'kein Zugriff (eindeutige Rechte)'))
    print('%-5s Site: %-9s Bibliothek Verträge: %s' % (n, s, v))
PY
step "4. Externe Freigabe: Ebene gegen Anfrage prüfen (Regelmodell)"
python3 - <<'PY'
ebenen = {'nur intern': 0, 'bestehende Gäste': 1, 'neue Gäste': 2, 'jeder mit Link': 3}
for site, soll, aktuell in [('Personal', 'nur intern', 'neue Gäste'), ('Vertrieb', 'neue Gäste', 'neue Gäste'), ('Marketing', 'bestehende Gäste', 'jeder mit Link')]:
    print('%-10s soll %-18s ist %-18s %s' % (site, soll, aktuell, 'zu offen' if ebenen[aktuell] > ebenen[soll] else 'ok'))
PY
step "5. Informationsarchitektur: Metadaten statt tiefer Ordner (Vergleich)"
python3 - <<'PY'
d = [('Angebot', 'Nord', 2026), ('Vertrag', 'Süd', 2025), ('Angebot', 'Süd', 2026)]
print('Filter Typ=Angebot UND Jahr=2026:', [x for x in d if x[0] == 'Angebot' and x[2] == 2026])
PY
step "6. Synchronisation: Dateinamen und Pfade prüfen, die den Abgleich stören (erfundene Dateien)"
python3 - <<'PY'
import re
for n in ['Plan 2026.xlsx', 'Angebot: Nord.docx', 'a' * 120 + '.pdf', 'Bericht*.txt']:
    f = []
    if re.search(r'[:*?"<>|]', n): f.append('Sonderzeichen')
    if len(n) > 100: f.append('Name sehr lang')
    print('%-24s %s' % (n[:24], '; '.join(f) or 'ok'))
PY
echo "Echte Zeichen- und Längenregeln stehen in der Dokumentation (nicht geprüft)."
step "7. Lebenszyklus von Websites: Inaktivität, Klassifizierung, Archiv (Stichtag 2026-11-28)"
python3 - <<'PY'
import datetime as d
h = d.date(2026, 11, 28)
for n, l, k in [('Projekt Alpha', d.date(2026, 11, 1), 'intern'), ('Projekt Beta', d.date(2025, 9, 1), 'intern'), ('Altlast', d.date(2024, 5, 1), '')]:
    t = (h - l).days; print('%-14s letzte Aktivität vor %3d Tagen, Klasse %-7s -> %s' % (n, t, k or 'FEHLT', 'archivieren prüfen' if t > 365 else 'aktiv'))
PY
step "8. Berichte: Nutzung und Freigaben auswerten (erfundene Zahlen)"
python3 - <<'PY'
n = {'Websites': 240, 'ohne Besitzer': 18, 'mit externer Freigabe': 35}
print(n); print('Anteil ohne Besitzer: %.1f %%' % (100 * 18 / 240)); print('Anteil mit externer Freigabe: %.1f %%' % (100 * 35 / 240))
PY

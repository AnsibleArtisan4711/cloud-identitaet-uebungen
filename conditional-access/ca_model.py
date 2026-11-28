"""Einfaches Modell der Auswertung von Conditional-Access-Richtlinien (Lernmodell, erfundene Daten, KEIN Entra ID).
Zweck: Prinzip zeigen. Grundregeln (Fachwissen, nicht gegen Entra geprüft): Alle aktivierten Richtlinien, deren Bedingungen zutreffen, gelten;
'Block' gewinnt immer; die Anforderungen mehrerer zutreffender Richtlinien müssen ALLE erfüllt werden (UND); 'Nur Bericht' wird ausgewertet, aber nicht erzwungen."""
import ipaddress as ip

def liste(x): return x if isinstance(x, list) else [x]

def trifft_zu(p, s):
    """Bedingungen einer Richtlinie gegen eine Anmeldung (Dictionary) prüfen."""
    u = p.get('benutzer', {}); a = p.get('apps', {})
    wer = set(s['gruppen']) | {s['benutzer']} | set(s.get('rollen', []))
    if u.get('einschliessen') and 'alle' not in u['einschliessen'] and not (wer & set(u['einschliessen'])): return False
    if wer & set(u.get('ausschliessen', [])): return False
    if a.get('einschliessen') and 'alle' not in a['einschliessen'] and s['app'] not in a['einschliessen']: return False
    if s['app'] in a.get('ausschliessen', []): return False
    c = p.get('bedingungen', {})
    if 'plattformen' in c and s['plattform'] not in c['plattformen']: return False
    if 'client' in c and s['client'] not in c['client']: return False
    if 'anmelderisiko' in c and s.get('anmelderisiko', 'keins') not in c['anmelderisiko']: return False
    if 'benutzerrisiko' in c and s.get('benutzerrisiko', 'keins') not in c['benutzerrisiko']: return False
    if 'orte_ausser' in c and ort(s['ip']) in c['orte_ausser']: return False
    if 'orte' in c and ort(s['ip']) not in c['orte']: return False
    return True

ORTE = {'Firmennetz': ['203.0.113.0/24'], 'Partnerbüro': ['198.51.100.0/24']}
LAND = {'192.0.2.0/24': 'Sperrland'}
def ort(adresse):
    a = ip.ip_address(adresse)
    for n, netze in ORTE.items():
        if any(a in ip.ip_network(x) for x in netze): return n
    for netz, land in LAND.items():
        if a in ip.ip_network(netz): return land
    return 'unbekannt'

STAERKE = {'kennwort': 0, 'mfa': 1, 'phishingresistent': 2}
def erfuellt(anf, s):
    """Anforderung ('mfa', 'compliant', 'hybrid', 'phishingresistent', 'kennwortaenderung') gegen die Anmeldung."""
    if anf == 'mfa': return s.get('mfa_staerke', 'kennwort') in ('mfa', 'phishingresistent')
    if anf == 'phishingresistent': return s.get('mfa_staerke') == 'phishingresistent'
    if anf == 'compliant': return bool(s.get('geraet_compliant'))
    if anf == 'hybrid': return bool(s.get('geraet_hybrid'))
    if anf == 'kennwortaenderung': return bool(s.get('kennwort_geaendert'))
    return False

def auswerten(policies, s):
    """Ergebnis: ('Blockiert'|'Zugriff mit Anforderungen erfüllt'|'Anforderung offen'|'Keine Richtlinie', Liste der Gründe)"""
    gruende = []; offen = []; bericht = []
    for p in policies:
        if p['zustand'] == 'aus' or not trifft_zu(p, s): continue
        g = p['gewaehren']
        if g == 'block':
            if p['zustand'] == 'bericht': bericht.append('%s würde blockieren' % p['name'])
            else: return 'Blockiert', ['%s: Block' % p['name']]
            continue
        modus = p.get('modus', 'alle'); anf = g
        ok = [erfuellt(x, s) for x in anf]
        gut = all(ok) if modus == 'alle' else any(ok)
        if p['zustand'] == 'bericht':
            if not gut: bericht.append('%s würde %s verlangen' % (p['name'], ' + '.join(anf)))
            continue
        gruende.append('%s verlangt %s (%s)' % (p['name'], (' ' + ('UND' if modus == 'alle' else 'ODER') + ' ').join(anf), 'erfüllt' if gut else 'OFFEN'))
        if not gut: offen.append(p['name'])
    if not gruende and not bericht: return 'Keine Richtlinie', []
    if offen: return 'Anforderung offen', gruende + bericht
    return ('Zugriff mit Anforderungen erfüllt' if gruende else 'Keine Richtlinie'), gruende + bericht

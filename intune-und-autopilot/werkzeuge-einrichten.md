# Labor und Werkzeuge einrichten

*Erstellt am 14.12.2026. Die Skripte wurden im Cloud-Container ausgeführt; Hyper-V-Labor und Test-Tenant wurden nicht aufgebaut.*

## Rechner und Tenant

| Name | Rolle | Adresse |
|---|---|---|
| `win11-1` | Windows-11-VM unter Hyper-V (angenommen) | Netz `10.91.0.0/24` |
| Test-Tenant | Microsoft-365-Mandant mit Intune-Lizenz, **kein produktiver Tenant** | – |

Switch: privat, `Lab-Intune`. Namen und Netz sind angenommen. Laufzeit und Kosten des Test-Tenants vorab prüfen.

## Vorbereiten

1. Für die Skripte genügen Bash und Python 3 (`python3 --version`). Die Azure CLI ist nur für die Prüfung der Parameter nötig; ohne sie wird der Schritt übersprungen.
2. Für die Schritte „Im Test-Tenant“: Benutzer mit Lizenz, Testgruppen, eine Windows-11-VM mit Prüfpunkt vor jeder Übung. Menüwege nach Microsoft Learn (Stand 14.12.2026); die Oberfläche ändert sich häufig.
3. Rollen: Für Intune-Einstellungen die Entra-Rolle *Intune Administrator* (laut Learn); im Testtenant genügt der globale Administrator.

## Testdaten

Die Skripte legen unter `/tmp/p29` ein JSON-Zustandsdokument und Testdateien an und löschen alles am Ende. Seriennummern, Hashes, Benutzer (`ana`, `ben`, `cem`) und Gruppen sind erfunden. Eigene Versuche gehören nach `/tmp/p29x`.

## Aufräumen

`rm -rf /tmp/p29 /tmp/p29x`. Im Test-Tenant: Testrichtlinien, Testgruppen und Testgeräte nach der Übung entfernen; ein über die Einstellung „Convert all targeted devices to Autopilot“ registriertes Gerät bleibt laut Learn auch nach Entfernen der Profilzuweisung registriert und muss direkt gelöscht werden.

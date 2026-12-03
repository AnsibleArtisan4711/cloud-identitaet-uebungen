# Microsoft-365-Admin-Center (P76)

Welche Aufgabe gehört in welches Admin Center, wo findet man sie, und was sagen die Anzeigen? Einstieg für IT-Support und angehende Microsoft-365-Administration.

Umfang: 9 Module, 40 UE (30 Stunden); 37 UE Pflicht, 3 UE Vertiefung.

> **Prüfstand, ehrlich:** **Nichts wurde ausgeführt**, weder in einem Tenant noch auf Windows. Ein Teil der Adressen, Menüpfade, Fristen und Befehle ist am 04.12.2026 gegen Auszüge aus Microsoft Learn abgeglichen; der Rest ist Fachwissen und Entwurf. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md).

## Wegweiser

| Anliegen | Admin Center | Fundort |
|---|---|---|
| Benutzer, Lizenz, Kennwort | Microsoft 365 | Users > Active users |
| Adminrolle | Microsoft 365 | Roles > Role assignments |
| Störung? | Microsoft 365 | Health > Service health |
| Was ändert sich? | Microsoft 365 | Health > Message center |
| Nutzung | Microsoft 365 | Reports > Usage |
| Anmeldung schlägt fehl | Entra | Entra ID > Monitoring & health > Sign-in logs |
| Wer hat etwas im Verzeichnis geändert? | Entra | Entra ID > Monitoring & health > Audit logs |
| E-Mail kam nicht an | Exchange | Mail flow > Message trace |
| Sites und Freigabe | SharePoint | Sites > Active sites; Policies > Sharing |
| Teams-Richtlinien | Teams | Settings & policies |
| Wer hat was getan? (dienstübergreifend) | Purview oder Defender | Audit |

## Umgebung

- **Microsoft-365-Testtenant** mit einem Administratorkonto und zwei Testkonten (`test-user01`, `test-user02`). Laufzeit und Kosten von Testzugängen vor dem Start beim Anbieter prüfen.
- Lizenzen mit Postfach, SharePoint und Teams für die Testkonten, soweit vorhanden. Ohne Lizenz sind einzelne Schritte nur zu beschreiben.
- Windows-PC mit Webbrowser und PowerShell; Module siehe Werkzeuge einrichten.
- Im produktiven Tenant: **nur lesen**. Änderungen ausschließlich an eigenen Testobjekten mit dem Präfix `test-`; keine mandantenweiten Einstellungen ändern.

## Module

| Nr. | Modul | Zeit | Priorität |
|---|---|---|---|
| 01 | [Orientierung, Rollen und Regeln](01-orientierung-rollen-regeln/) | 3 h | 1 |
| 02 | [Microsoft 365 Admin Center](02-microsoft-365-admin-center-grundlagen/) | 4,5 h | 1 |
| 03 | [Entra Admin Center](03-entra-admin-center/) | 4,5 h | 1 |
| 04 | [Exchange Admin Center](04-exchange-admin-center/) | 3 h | 1 |
| 05 | [SharePoint Admin Center](05-sharepoint-admin-center/) | 3 h | 1 |
| 06 | [Teams Admin Center](06-teams-admin-center/) | 2,25 h | 1 |
| 07 | [Defender und Purview](07-defender-und-purview/) | 2,25 h | 2 |
| 08 | [Betrieb und Monitoring](08-betrieb-und-monitoring/) | 4,5 h | 1 |
| 09 | [Fallstudien aus dem Support](09-fallstudien-support/) | 3 h | 1 |

Priorität 1 ist Pflicht, Priorität 2 Vertiefung. Vor Modul 1: [Werkzeuge einrichten](werkzeuge-einrichten.md).

## Aufbau eines Moduls

Lernziele, Voraussetzungen, Hintergrund, Grundbegriffe, Material, Aufgaben, Schritt für Schritt (Oberfläche und, wo sinnvoll, PowerShell), Hinweise, Kontrollfragen, Musterlösung (eingeklappt), Erweiterungen, Quellen.

## Verwandte Kurse

SharePoint Online: Administration und Support (P74), Microsoft-365-Anwendersupport (P75), Entra ID und Hybrid-Identität (P28), MFA und Passwordless (A10), Conditional Access (A08), MS-102 (A12). Für die Tiefe eines Dienstes dorthin wechseln.

## Lizenz

Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md). Code: MIT, siehe [`LICENSE`](LICENSE).

# Microsoft 365 Administrator (MS-102) (A12)

Übungsreihe zum Microsoft 365 Administrator (MS-102): Architektur, Lizenzen und Rollen, Identität mit Entra ID, Zugriffsschutz, Microsoft 365 Apps, Exchange Online, SharePoint und OneDrive, Teams, Endpoint Management, Security Operations, Compliance, Monitoring sowie Automatisierung, Migration, Kosten und Wiederanlauf mit Abschlussprojekt. 12 Module, 114 Unterrichtseinheiten zu 45 Minuten, davon 4 Module mit Priorität 2. Keine Prüfungsfragen. Die Aufgabentexte und Kontrollfragen stammen aus dem Lehrplan A12 (Reihe „Lehrplan-Prompts“, Datei `A12-microsoft-ms-102.md`) und sind unverändert; Hinweise, Musterlösungen und Ergänzungen sind Teil der Ausarbeitung und gekennzeichnet.

> **Prüfstand, ehrlich:** **Als Python-Modell im Cloud-Container ausgeführt (Ubuntu 24.04.5), nicht auf Microsoft 365.** Es lief kein Microsoft 365, kein Entra ID, kein Exchange Online, kein Intune und kein PowerShell; die Skripte rechnen mit erfundenen Daten. Aussagen zu Microsoft-Diensten sind Fachwissen und nicht bestätigt. Ob MS-102 aktuell ist, wurde nicht geprüft. Es wurde keine externe Quelle gelesen, nur der Excel-Lehrplan. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

## Umgebung

Es ist kein eigenes Labor vorgegeben; ein Microsoft-365-Testtenant für den optionalen Teil der Aufgaben wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/ms12`.

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [Microsoft 365 Administrator: Architektur und Rollen](01-architektur-lizenzen-und-rollen/) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 02 | [Identität mit Microsoft Entra ID](02-identitaet-mit-entra-id/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 03 | [Zugriffsschutz und Conditional Access](03-zugriffsschutz-und-conditional-access/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 04 | [Microsoft 365 Apps und Clientbereitstellung](04-microsoft-365-apps-und-clientbereitstellung/) (Priorität 2) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 05 | [Exchange Online Administration](05-exchange-online-administration/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 06 | [SharePoint Online und OneDrive](06-sharepoint-online-und-onedrive/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 07 | [Microsoft Teams Administration](07-microsoft-teams-administration/) (Priorität 2) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 08 | [Endpoint Management und Gerätebetrieb](08-endpoint-management-und-geraetebetrieb/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 09 | [Security Operations und Defender XDR](09-security-operations-und-defender-xdr/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 10 | [Compliance, Information Protection und Governance](10-compliance-information-protection-und-governance/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 11 | [Monitoring, Troubleshooting und Betrieb](11-monitoring-troubleshooting-und-betrieb/) (Priorität 2) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |
| 12 | [Automation, Migration, Kosten und BCDR](12-automation-migration-kosten-und-bcdr/) (Priorität 2) | 9 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft 365, Entra ID oder Intune. |

Summe 85,5 Stunden.

## Weitere Dateien

- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): Ausstattung für das Labor und für einen Test-Tenant.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).
- Seit dem 18.12.2026 hat jedes Modul „Hintergrund“ und „Schritt für Schritt“ mit der Kennzeichnung ausgeführt oder nicht ausgeführt je Aufgabe; Menüwege des echten Dienstes sind ausdrücklich nicht ausgeführt.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Grundbegriffe, Aufgaben, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), den Skripten und Beispieldaten des Moduls und einem Ordner `beispiele/` mit den echten Ausgaben der Läufe. Die Skripte der Module liegen im jeweiligen Modulordner und binden `../lab.sh` ein (Modul 3 zusätzlich `../ca_model.py`). Benötigt: Bash und Python 3. Für den optionalen Teil: ein Microsoft-365-Testtenant (Bedingungen und Lizenzen prüfen).

## Hinweise

- Alle Namen, Adressen, Konten und Zahlen sind erfunden (Dokumentationsadressen).
- Die Skripte arbeiten unter `/tmp/ms12` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.

## Lizenz

- Skripte: MIT, siehe [`LICENSE`](LICENSE)
- Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md)

*Lizenz: Text CC BY 4.0, Skripte MIT, siehe `LICENSE-DOCS.md` und `LICENSE` im Kursordner. Alle Personen, Firmen, Zahlen und Termine sind frei erfunden. Microsoft, Microsoft 365, Entra, Exchange, SharePoint, Teams, Intune, Defender und Purview sind Marken der Microsoft-Unternehmensgruppe; weitere genannte Produkt- und Firmennamen sind Marken der jeweiligen Inhaber; dieses Dokument steht in keiner Verbindung zu diesen Herstellern und enthält keine Prüfungsfragen.*

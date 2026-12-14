# Microsoft Defender (A11)

Übungsreihe zu Microsoft Defender: XDR-Zielbild, Defender for Endpoint, Schwachstellenverwaltung, Defender for Office 365, Defender for Identity, Defender for Cloud Apps, Defender for Cloud, Incident-Management, Advanced Hunting mit KQL, Governance, Automation mit APIs, Sentinel und SOAR sowie Migration, Kosten, Resilienz und BCDR. 12 Module, 110 Unterrichtseinheiten zu 45 Minuten, davon 3 Module mit Priorität 2. Keine Prüfungsfragen. Die Aufgabentexte und Kontrollfragen stammen aus dem Lehrplan A11 (Reihe „Lehrplan-Prompts“, Datei `A11-microsoft-defender.md`) und sind unverändert; Hinweise, Musterlösungen und Ergänzungen sind Teil der Ausarbeitung und gekennzeichnet.

> **Prüfstand, ehrlich:** **Als Python-Modell im Cloud-Container ausgeführt (Ubuntu 24.04.5), nicht auf Microsoft Defender.** Es lief kein Defender, kein Microsoft 365, kein Sentinel und kein KQL-Dienst; die Skripte rechnen mit erfundenen Daten, KQL steht als Text. Aussagen zu Microsoft-Diensten sind Fachwissen und nicht bestätigt. Es wurde keine externe Quelle gelesen, nur der Excel-Lehrplan. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

## Umgebung

Es ist kein eigenes Labor vorgegeben; ein Microsoft-365-Testtenant mit Defender-Testlizenzen für den optionalen Teil der Aufgaben wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/df11`.

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [Grundlagen, Architektur und Defender-XDR-Zielbild](01-xdr-grundlagen-und-architektur/) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 02 | [Defender for Endpoint und Endpoint Security](02-defender-for-endpoint/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 03 | [Defender Vulnerability Management und Exposure](03-vulnerability-management-und-exposure/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 04 | [Defender for Office 365 und Collaboration Security](04-defender-for-office-365/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 05 | [Defender for Identity und Identitätsschutz](05-defender-for-identity/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 06 | [Defender for Cloud Apps und SaaS Security](06-defender-for-cloud-apps/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 07 | [Defender for Cloud und Cloud Workload Protection](07-defender-for-cloud/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 08 | [Incident Management und Automated Response](08-incident-management-und-response/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 09 | [Advanced Hunting, KQL und Threat Hunting](09-advanced-hunting-und-kql/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 10 | [Governance, RBAC, Compliance und Betriebsmodell](10-governance-rbac-und-betriebsmodell/) (Priorität 2) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 11 | [Automation, APIs, Sentinel und SOAR](11-automation-apis-sentinel-und-soar/) (Priorität 2) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |
| 12 | [Migration, Kosten, Resilienz und BCDR](12-migration-kosten-resilienz-und-bcdr/) (Priorität 2) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Microsoft Defender, Sentinel oder Azure. |

Summe 82,5 Stunden.

## Weitere Dateien

- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): Labor und Werkzeuge.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).
- Seit dem 14.12.2026 hat jedes Modul „Hintergrund“ und „Schritt für Schritt“.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Grundbegriffe, Aufgaben, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), den Skripten und Beispieldaten des Moduls und einem Ordner `beispiele/` mit den echten Ausgaben der Läufe. Die Skripte der Module liegen im jeweiligen Modulordner und binden `../lab.sh` ein (Modul 9 zusätzlich `pandas`). Benötigt: Bash und Python 3; für den optionalen Teil ein Microsoft-365-Testtenant (Bedingungen und Lizenzen prüfen).

## Hinweise

- Alle Namen, Adressen, Konten und Zahlen sind erfunden (Dokumentationsadressen).
- Die Skripte arbeiten unter `/tmp/df11` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.

## Lizenz

- Skripte: MIT, siehe [`LICENSE`](LICENSE)
- Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md)

*Lizenz: Text CC BY 4.0, Skripte MIT, siehe `LICENSE-DOCS.md` und `LICENSE` im Kursordner. Alle Personen, Firmen, Zahlen und Termine sind frei erfunden. Microsoft, Microsoft 365, Defender, Entra, Sentinel, Azure und Teams sind Marken der Microsoft-Unternehmensgruppe; weitere genannte Produkt- und Firmennamen sind Marken der jeweiligen Inhaber; dieses Dokument steht in keiner Verbindung zu diesen Herstellern und enthält keine Prüfungsfragen.*

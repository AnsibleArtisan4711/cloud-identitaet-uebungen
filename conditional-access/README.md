# Conditional Access (A08)

Übungsreihe zu Conditional Access in Microsoft Entra ID: Zero-Trust-Gedanke und Richtlinienentwurf, Identität und privilegierter Zugriff, MFA und Authentifizierungsstärken, Cloud-Apps, Gerätezustand, Standort und Legacy-Protokolle, Risiko, Sitzungssteuerung, Betrieb, Governance, Automatisierung sowie Migration und Wiederanlauf. 12 Module, 105 Unterrichtseinheiten zu 45 Minuten, davon 4 Module mit Priorität 2. Keine Prüfungsfragen. Die Aufgabentexte und Kontrollfragen stammen aus dem Lehrplan A08 (Reihe „Lehrplan-Prompts“, Datei `A08-conditional-access.md`) und sind unverändert; Hinweise, Musterlösungen und Ergänzungen sind Teil der Ausarbeitung und gekennzeichnet.

> **Prüfstand, ehrlich:** **Als Python-Modell im Cloud-Container ausgeführt (Ubuntu 24.04.5), nicht auf Entra ID.** Es lief kein Entra ID, kein Microsoft 365, kein Intune und kein PowerShell; die Skripte rechnen mit einem stark vereinfachten Lernmodell und erfundenen Daten. Aussagen zu Microsoft-Diensten sind Fachwissen und nicht bestätigt. Es wurde keine externe Quelle gelesen, nur der Excel-Lehrplan. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

## Umgebung

Es ist kein eigenes Labor vorgegeben; ein Entra-Testtenant für den optionalen Teil der Aufgaben wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/ca08`.

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [Grundlagen, Zero-Trust-Architektur und CA-Design](01-grundlagen-zero-trust-und-ca-design/) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 02 | [Identität, Benutzergruppen und privilegierter Zugriff](02-identitaet-gruppen-und-privilegierter-zugriff/) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 03 | [Authentifizierung, MFA und Authentication Strengths](03-authentifizierung-mfa-und-strengths/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 04 | [Cloud Apps, Ressourcen und Zugriffskontexte](04-cloud-apps-und-anwendungen/) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 05 | [Gerätezustand, Plattformen und Intune-Compliance](05-geraetezustand-und-intune/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 06 | [Netzwerk, Standort und Legacy Authentication](06-netzwerk-standort-und-legacy-authentifizierung/) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 07 | [Risiko, Identity Protection und adaptive Policies](07-risikobasierter-zugriff/) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 08 | [Session Controls, Defender for Cloud Apps und Token-Schutz](08-sitzungssteuerung-und-tokenschutz/) (Priorität 2) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 09 | [Betrieb, Monitoring, Logging und Troubleshooting](09-betrieb-monitoring-und-protokolle/) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 10 | [Governance, Compliance und Policy-Standards](10-governance-und-compliance/) (Priorität 2) | 6 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 11 | [Automation, Microsoft Graph und Infrastructure as Code](11-automation-graph-und-infrastructure-as-code/) (Priorität 2) | 7,5 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |
| 12 | [Migration, Kosten, Resilienz und BCDR](12-migration-kosten-und-wiederanlauf/) (Priorität 2) | 6,75 h | Skripte als Python-Modell im Container ausgeführt; nichts auf Entra ID, Microsoft 365 oder Intune. |

Summe 78,75 Stunden.

## Weitere Dateien

- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): Labor und Werkzeuge.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).
- Seit dem 14.12.2026 hat jedes Modul „Hintergrund“ und „Schritt für Schritt“.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Grundbegriffe, Aufgaben, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), den Skripten und Beispieldaten des Moduls und einem Ordner `beispiele/` mit den echten Ausgaben der Läufe. Die Skripte der Module liegen im jeweiligen Modulordner und binden `../lab.sh` und `../ca_model.py` ein. Benötigt: Bash und Python 3. Für den optionalen Teil: ein Entra-Testtenant mit passenden Lizenzen (Bedingungen prüfen) und zwei Notfallkonten.

## Hinweise

- Alle Namen, Adressen, Konten und Zahlen sind erfunden (Dokumentationsadressen).
- Die Skripte arbeiten unter `/tmp/ca08` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.

## Lizenz

- Skripte: MIT, siehe [`LICENSE`](LICENSE)
- Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md)

*Lizenz: Text CC BY 4.0, Skripte MIT, siehe `LICENSE-DOCS.md` und `LICENSE` im Kursordner. Alle Personen, Firmen, Zahlen und Termine sind frei erfunden. Microsoft, Microsoft 365, Entra, Intune, Azure und Defender sind Marken der Microsoft-Unternehmensgruppe; weitere genannte Produkt- und Firmennamen sind Marken der jeweiligen Inhaber; dieses Dokument steht in keiner Verbindung zu diesen Herstellern und enthält keine Prüfungsfragen.*

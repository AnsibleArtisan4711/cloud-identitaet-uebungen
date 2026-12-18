# Übung Modul 09: Monitoring, Reporting und Service Operations

| | |
|---|---|
| **Geschätzte Zeit** | 3 bis 5 Stunden (Schätzung) |
| **Umgebung** | siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md) |

> [!WARNING]
> **Entwurf.** Nur in einer Übungsumgebung (VM oder Container) mit erfundenen Daten ausführen. Es wird nur gegen simulierte Cmdlets gearbeitet. Gegen einen echten Tenant nur lesende Berechtigungen verwenden und vorher prüfen.

## Lernziele

- Die Aufgaben des Moduls in der vorgesehenen Reihenfolge bearbeiten.
- Praxisaufgaben als PowerShell-Skript lösen und mit dem Modultest prüfen.
- Konzeptaufgaben begründet beantworten.

## Voraussetzungen

PowerShell 7, das Repository (Ordner `skripte/`, `tests/`, `loesungen-skripte/`) und der Hauptordner `tools/` mit den Mock-Dateien.

## Hintergrund

Monitoring macht Nutzung und Zustand messbar: aktive Teams, Kennzahlen und Berichte. Die Skripte berechnen Kennzahlen aus Nutzungsdaten. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-09.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Welche Zeiträume bieten die Nutzungsberichte, und was bedeutet es, dass Benutzernamen standardmäßig verborgen sind? Wer darf das ändern, und was geschieht dabei?

### Aufgabe 2 (Leicht)

Nennen Sie die Aufbewahrungsfristen der Anmelde- und Überwachungsprotokolle in Entra ID Free und in P1 und P2, und erklären Sie, wie man sie länger aufbewahrt.

### Aufgabe 3 (Leicht)

Worin unterscheiden sich die Dienstintegrität und das Nachrichtencenter, und wofür braucht der Betrieb jeweils eine verantwortliche Person?

### Aufgabe 4 (Mittel)

Schreiben Sie ein Skript, das den Benutzerdetailbericht herunterlädt und den Anteil der Konten berechnet, die in den letzten 30 Tagen in Teams aktiv waren.

### Aufgabe 5 (Mittel)

Entwerfen Sie ein Runbook „Gast einladen und prüfen“ in der sechsteiligen Gliederung dieses Kurses (Zweck, Voraussetzungen, Schritte, Prüfung, Rückweg, Eskalation) mit Datum der letzten Prüfung.

### Aufgabe 6 (Mittel)

Formulieren Sie eine KQL-Abfrage, die fehlgeschlagene Anmeldungen der letzten 24 Stunden je Benutzer zählt und Benutzer mit mehr als 20 Fehlversuchen anzeigt. Erklären Sie die Bestandteile.

### Aufgabe 7 (Schwer)

Erweitern Sie das Skript zur Bewertung der Kennzahlen so, dass es zusätzlich eine Textdatei im Markdown-Format mit einer Tabelle der Kennzahlen erzeugt, in der rote Kennzahlen zuerst stehen.

### Aufgabe 8 (Schwer)

Entwerfen Sie ein Kennzahlensystem mit acht Kennzahlen für die Governance einer Organisation mit 1.500 Beschäftigten. Geben Sie je Kennzahl Definition, Zielwert, Alarmschwelle, Datenquelle und Verantwortlichen an, und beschreiben Sie, wie Sie Datenschutz und Betriebsrat einbinden.

## Schritt für Schritt

*Erstellt am 18.12.2026. Die PowerShell-Skripte wurden nicht ausgeführt, weil PowerShell 7 im Container nicht verfügbar ist. Es wurde keiner der Codeblöcke dieser Übung ausgeführt.*

### Vorbereitung

Die Übung läuft **offline** gegen simulierte Graph-Cmdlets des Repositories (`tools/Mock-*.ps1`). Es wird nichts in einem echten Tenant geändert. Du brauchst PowerShell 7 (`pwsh`) und eine Kopie des Repositories.

```bash
pwsh --version
cd <Hauptordner-des-Repositories>
pwsh -NoProfile -File tools/Invoke-Tests.ps1
```

*[nicht ausgeführt]* PowerShell steht im Cloud-Container nicht zur Verfügung (die Paketquelle von Microsoft ist dort nicht erreichbar). Der Befehl stammt aus `tools/Invoke-Tests.ps1`; die Ausgabe ist nicht erfasst.

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 5, 8)

Diese Aufgaben haben keinen Code. Gehe für jede so vor:

1. Lies die Aufgabe in `aufgaben.md` und stelle die Zeit ein (Richtwert im Kopf der Datei: leicht 10 bis 15, mittel 20 bis 40, schwer 45 bis 90 Minuten).
2. Schreibe Stichworte, ohne in `loesungen.md` zu schauen.
3. Formuliere daraus die Antwort, bei Entwürfen (Rollen, Labelmodell, Lebenszyklus) als kurze Tabelle oder Liste.
4. Lies erst jetzt den Abschnitt zu der Aufgabe in `loesungen.md` und markiere Abweichungen. Bei Konzeptaufgaben zählt die Begründung mehr als die konkrete Wahl.
5. Notiere, was du ergänzen musst.

### Aufgabe 4: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-04-teams-aktiv.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-09-monitoring/tests/modul-09.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 6: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung steht in der Musterlösung unten.

```bash
pwsh -NoProfile -File modul-09-monitoring/tests/modul-09.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 7: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-07-kpi-bericht.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-09-monitoring/tests/modul-09.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Welche Zeiträume bieten die Nutzungsberichte, und was bedeutet es, dass Benutzernamen standardmäßig verborgen sind? Wer darf das ändern, und was geschieht dabei?
2. Nennen Sie die Aufbewahrungsfristen der Anmelde- und Überwachungsprotokolle in Entra ID Free und in P1 und P2, und erklären Sie, wie man sie länger aufbewahrt.
3. Worin unterscheiden sich die Dienstintegrität und das Nachrichtencenter, und wofür braucht der Betrieb jeweils eine verantwortliche Person?
4. Entwerfen Sie ein Runbook „Gast einladen und prüfen“ in der sechsteiligen Gliederung dieses Kurses (Zweck, Voraussetzungen, Schritte, Prüfung, Rückweg, Eskalation) mit Datum der letzten Prüfung.
5. Entwerfen Sie ein Kennzahlensystem mit acht Kennzahlen für die Governance einer Organisation mit 1.500 Beschäftigten. Geben Sie je Kennzahl Definition, Zielwert, Alarmschwelle, Datenquelle und Verantwortlichen an, und beschreiben Sie, wie Sie Datenschutz und Betriebsrat einbinden.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Die Berichte bieten die Zeiträume 7, 30, 90 und 180 Tage. Standardmäßig sind Benutzer-, Gruppen- und Websitenamen verborgen (als Hashwerte), um den Datenschutz zu unterstützen. Ein globaler Administrator kann die Einstellung in den Organisationseinstellungen ändern; das Anzeigen identifizierbarer Informationen wird im Überwachungsprotokoll festgehalten. Die Entscheidung gehört deshalb mit Datenschutz abgestimmt.

**Aufgabe 2**

Überwachungs- und Anmeldeprotokolle bleiben bei Entra ID Free sieben Tage und bei P1 und P2 30 Tage erhalten. Längere Aufbewahrung erreicht man durch Diagnoseeinstellungen, die die Protokolle an ein Speicherkonto, einen Log-Analytics-Arbeitsbereich oder einen Event Hub senden. Die Änderung einer Lizenz wirkt nicht rückwirkend; abgelaufene Daten sind verloren.

**Aufgabe 3**

Die Dienstintegrität zeigt aktuelle Störungen und Hinweise zum Dienst; das Nachrichtencenter kündigt Änderungen an, teilweise mit Handlungsfrist. Der Betrieb braucht für die Dienstintegrität jemanden, der Störungen einordnet und die Kommunikation steuert, und für das Nachrichtencenter jemanden, der Änderungen bewertet, Maßnahmen anstößt und Fristen verfolgt.

**Aufgabe 4**

Ein Lösungsvorschlag:

```powershell
Connect-MgGraph -Scopes "Reports.Read.All" -NoWelcome
Get-MgReportOffice365ActiveUserDetail -Period D30 -OutFile .\aktiv30.csv
$z = Import-Csv .\aktiv30.csv | Where-Object 'Is Deleted' -ne 'True'
if ('Teams Last Activity Date' -notin $z[0].PSObject.Properties.Name) { throw "Spalte fehlt" }
$grenze = (Get-Date).AddDays(-30).Date
$aktiv = $z | Where-Object {
  $d = $null
  [datetime]::TryParse($_.'Teams Last Activity Date', [ref]$d) -and $d -ge $grenze
}
"{0} von {1} ({2:P0}) in Teams aktiv" -f @($aktiv).Count, @($z).Count, (@($aktiv).Count / @($z).Count)
```

Das Skript lädt den 30-Tage-Bericht, entfernt gelöschte Konten, prüft die Spalte, wandelt das Datum um und zählt Konten mit Aktivität nach der Grenze. Der Anteil wird als Prozentwert ausgegeben.

> **Als Datei:** [`loesungen-skripte/aufgabe-04-teams-aktiv.ps1`](loesungen-skripte/aufgabe-04-teams-aktiv.ps1) (Logik offline getestet an einer Kopie; das Original scheitert an `[datetime]::TryParse` mit `$null`, siehe README, Abschnitt „Hinweise“)

**Aufgabe 5**

Ein Beispiel: Zweck: Externe Person kontrolliert in die Zusammenarbeit aufnehmen. Voraussetzungen: Rolle zur Einladung, Genehmigung des Verantwortlichen, Ausnahmeprüfung. Schritte: (1) Antrag prüfen, (2) Einladung über den vorgesehenen Weg senden, (3) Zugriffspaket oder Teammitgliedschaft zuweisen, (4) Ablaufdatum setzen. Prüfung: Gast erscheint mit korrektem Status und minimalen Rechten, Anmeldung klappt. Rückweg: Gastkonto aus Gruppe entfernen, bei Bedarf Konto löschen. Eskalation: bei Anmeldeproblemen an das Identity-Team, bei Sicherheitsverdacht an Security. Letzte Prüfung: ein konkretes Datum im Format JJJJ-MM-TT.

**Aufgabe 6**

Ein Lösungsvorschlag:

```powershell
SigninLogs
| where TimeGenerated > ago(24h)
| where ResultType != "0"
| summarize Fehlversuche = count() by UserPrincipalName
| where Fehlversuche > 20
| order by Fehlversuche desc
```

Die Abfrage filtert die letzten 24 Stunden und alle Anmeldungen mit Ergebnis ungleich 0 (Fehler), zählt sie je Benutzer mit `summarize`, behält nur Benutzer mit mehr als 20 Versuchen und sortiert absteigend. Bei vielen Fehlversuchen für viele Konten von einer Adresse spricht man von Passwort-Spraying; deshalb lohnt eine zweite Abfrage nach IP-Adresse.

**Aufgabe 7**

Ein Ansatz: Nach der Bewertung die Ergebnisse nach Status sortieren (rot, gelb, grün über eine Sortierhilfe) und mit einer Schleife Zeilen im Markdown-Tabellenformat erzeugen:

```powershell
$rang = @{ rot = 0; gelb = 1; gruen = 2 }
$zeilen = $ergebnis | Sort-Object { $rang[$_.Status] }, Kennzahl |
  ForEach-Object { "| {0} | {1} | {2} | {3} | {4} |" -f $_.Kennzahl, $_.Wert, $_.Ziel, $_.Status, $_.Verantwortlich }
@("| Kennzahl | Wert | Ziel | Status | Verantwortlich |", "|---|---|---|---|---|") + $zeilen |
  Set-Content -Path ".\kpi-bericht.md" -Encoding UTF8
```

Die Hashtable `$rang` ordnet den Status einer Zahl zu, die Sortierung stellt rote Kennzahlen nach oben. Die Kopfzeilen und die Datenzeilen werden zu einer Datei zusammengesetzt.

> **Als Datei:** [`loesungen-skripte/aufgabe-07-kpi-bericht.ps1`](loesungen-skripte/aufgabe-07-kpi-bericht.ps1) (offline getestet)
>
> Das Stück ist **kein eigenständiges Skript**: Es braucht die Variable `$ergebnis` aus `Get-KpiStatus.ps1` und gehört ans Ende dieses Skripts. Die Tests setzen `$ergebnis` selbst und führen die Datei dann aus.

**Aufgabe 8**

Ein Beispiel: (1) MFA-Abdeckung, Ziel 98, Alarm 90, Quelle Registrierungsbericht, Identity-Team. (2) Teams mit zwei Besitzern, Ziel 98, Alarm 90, Quelle Graph, Teams-Betrieb. (3) Websites ohne Aktivität über 180 Tage, Ziel unter 10, Alarm über 20, Quelle Websitebericht, SharePoint-Betrieb. (4) Anteil beschrifteter Inhalte, Ziel 70 nach 12 Monaten, Alarm 40, Quelle Label-Aktivität und Inventar, Compliance. (5) Secure Score, Ziel nach Roadmap, Quelle Graph, Security. (6) Offene Sicherheitsvorfälle über 7 Tage, Ziel 0, Alarm 5, Quelle Vorfälle, Security-Betrieb. (7) Abgelaufene Ausnahmen, Ziel 0, Alarm 3, Quelle Ausnahmenregister, Security. (8) Runbooks älter als 365 Tage, Ziel 0, Alarm 3, Quelle Runbook-Prüfung, IT-Governance. Datenschutz und Betriebsrat: Kennzahlen sind aggregiert und ohne Personenbezug; Zweck und Datenquellen werden in einer Berichtsrichtlinie festgehalten und mit der Arbeitnehmervertretung abgestimmt, bevor die Verbergung der Namen in den Berichten aufgehoben wird (keine Rechtsberatung).

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 09, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

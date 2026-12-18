# Übung Modul 04: SharePoint und OneDrive Governance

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

In SharePoint und OneDrive geht es um Speicher, Freigaben und Lebenszyklus von Websites. Das Skript der Übung meldet Websites, die ihr Speicherkontingent fast ausschöpfen. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-04.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Erklären Sie den Unterschied zwischen einer Teamwebsite, einer Kommunikationswebsite und einer gruppenverbundenen Website.

### Aufgabe 2 (Leicht)

Welche Aussage über Hubwebsites ist richtig: „Ein Hub vererbt Berechtigungen“ oder „Ein Hub verbindet Navigation und Suche“? Begründen Sie Ihre Antwort in zwei Sätzen.

### Aufgabe 3 (Leicht)

Nennen Sie die vier Stufen der externen Freigabe auf Tenantebene (deutsche Bezeichnung und PowerShell-Wert).

### Aufgabe 4 (Mittel)

Entwerfen Sie ein Labelmodell mit vier Stufen für Teams und Websites. Beschreiben Sie je Stufe Datenschutzstufe, Gäste und Freigabe.

### Aufgabe 5 (Mittel)

Ein Projekt will 40 Websites an einen Hub anschließen. Beschreiben Sie, wie Sie die Zuordnung planen und welche Fehlannahme über Berechtigungen Sie vorab klären müssen.

### Aufgabe 6 (Mittel)

Schreiben Sie ein Skript, das alle Websites ausgibt, deren Speicherauslastung über 90 Prozent der Quote liegt, mit Besitzer und freiem Speicher in GB.

### Aufgabe 7 (Schwer)

Entwerfen Sie einen Lebenszyklus für Projektwebsites von der Anlage bis zur Löschung. Legen Sie Fristen, Verantwortliche, Benachrichtigungen und die Behandlung von Aufbewahrungspflichten fest.

### Aufgabe 8 (Schwer)

Ein Gast meldet, dass er eine freigegebene Datei nicht öffnen kann. Beschreiben Sie Ihr Vorgehen in mindestens fünf Schritten und nennen Sie vier mögliche Ursachen auf unterschiedlichen Ebenen.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 4, 5, 7, 8)

Diese Aufgaben haben keinen Code. Gehe für jede so vor:

1. Lies die Aufgabe in `aufgaben.md` und stelle die Zeit ein (Richtwert im Kopf der Datei: leicht 10 bis 15, mittel 20 bis 40, schwer 45 bis 90 Minuten).
2. Schreibe Stichworte, ohne in `loesungen.md` zu schauen.
3. Formuliere daraus die Antwort, bei Entwürfen (Rollen, Labelmodell, Lebenszyklus) als kurze Tabelle oder Liste.
4. Lies erst jetzt den Abschnitt zu der Aufgabe in `loesungen.md` und markiere Abweichungen. Bei Konzeptaufgaben zählt die Begründung mehr als die konkrete Wahl.
5. Notiere, was du ergänzen musst.

### Aufgabe 6: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-06-speicher-ueber-90-prozent.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-04-sharepoint-onedrive/tests/modul-04.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Erklären Sie den Unterschied zwischen einer Teamwebsite, einer Kommunikationswebsite und einer gruppenverbundenen Website.
2. Welche Aussage über Hubwebsites ist richtig: „Ein Hub vererbt Berechtigungen“ oder „Ein Hub verbindet Navigation und Suche“? Begründen Sie Ihre Antwort in zwei Sätzen.
3. Nennen Sie die vier Stufen der externen Freigabe auf Tenantebene (deutsche Bezeichnung und PowerShell-Wert).
4. Entwerfen Sie ein Labelmodell mit vier Stufen für Teams und Websites. Beschreiben Sie je Stufe Datenschutzstufe, Gäste und Freigabe.
5. Ein Projekt will 40 Websites an einen Hub anschließen. Beschreiben Sie, wie Sie die Zuordnung planen und welche Fehlannahme über Berechtigungen Sie vorab klären müssen.
6. Entwerfen Sie einen Lebenszyklus für Projektwebsites von der Anlage bis zur Löschung. Legen Sie Fristen, Verantwortliche, Benachrichtigungen und die Behandlung von Aufbewahrungspflichten fest.
7. Ein Gast meldet, dass er eine freigegebene Datei nicht öffnen kann. Beschreiben Sie Ihr Vorgehen in mindestens fünf Schritten und nennen Sie vier mögliche Ursachen auf unterschiedlichen Ebenen.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Eine Teamwebsite dient der Zusammenarbeit in einem festen Personenkreis und ist meist mit einer Microsoft-365-Gruppe verbunden (dann spricht man von einer gruppenverbundenen Website, deren Mitgliedschaft der Gruppe folgt). Eine Kommunikationswebsite dient dem Veröffentlichen von Informationen für viele Leser, wird nicht mit einer Gruppe verbunden und über SharePoint-Berechtigungen gesteuert. Die gruppenverbundene Website ist also eine Ausprägung der Teamwebsite, kein dritter Typ neben beiden.

**Aufgabe 2**

Richtig ist, dass ein Hub Navigation, Erscheinungsbild und Suche verbindet. Er vererbt keine Berechtigungen: Wer eine Website an einen Hub anschließt, ändert nicht, wer sie sehen darf. Inhalte aus angeschlossenen Websites erscheinen im Hub nur für Personen, die sie ohnehin sehen dürfen.

**Aufgabe 3**

Beliebige Personen (`ExternalUserAndGuestSharing`), neue und vorhandene Gäste (`ExternalUserSharingOnly`), nur vorhandene Gäste (`ExistingExternalUserSharingOnly`) und nur Personen in der Organisation (`Disabled`).

**Aufgabe 4**

Ein Beispiel: Öffentlich (Datenschutzstufe öffentlich, Gäste erlaubt, Freigabe großzügig bis Gäste), Intern als Standard (privat, Gäste nach Genehmigung, Freigabe an vorhandene Gäste), Vertraulich (privat, keine neuen Gäste, Freigabe nur intern, eingeschränkter Zugriff von nicht verwalteten Geräten), Streng vertraulich (wie Vertraulich, zusätzlich Bedingungen über den bedingten Zugriff und verpflichtende Authentifizierungskontexte). Jede Stufe erhält eine kurze Beschreibung mit Beispiel, ein Standardlabel gilt für neue Teams.

**Aufgabe 5**

Zuerst wird die Zuordnung nach Thema geplant (zum Beispiel ein Hub „Projekte“ mit der Namensregel `PRJ-`), dann Navigation und Design am Hub festgelegt und die Websites per Skript angeschlossen. Wichtig ist die Klärung der Fehlannahme: Die Anbindung ändert keine Berechtigungen. Vertrauliche Projektwebsites bleiben ebenso geschützt wie vorher. Zusätzlich wird geprüft, dass keine Website bereits an einen anderen Hub angeschlossen ist, weil eine Website nur zu einem Hub gehören kann.

**Aufgabe 6**

Ein mögliches Skript:

```powershell
Connect-SPOService -Url "https://contoso-admin.sharepoint.com"
Get-SPOSite -Limit All -IncludePersonalSite $false |
  Where-Object { $_.StorageQuota -gt 0 -and
                 ($_.StorageUsageCurrent / $_.StorageQuota) -gt 0.9 } |
  Select-Object Url, Owner,
    @{n='FreiGB'; e={ [math]::Round(($_.StorageQuota - $_.StorageUsageCurrent) / 1024, 2) }} |
  Sort-Object FreiGB | Format-Table -AutoSize
```

Das Skript filtert zuerst auf Websites mit gesetzter Quote, um eine Division durch null zu vermeiden, und vergleicht dann Verbrauch und Quote. Der freie Speicher wird aus der Differenz berechnet und von Megabyte in Gigabyte umgerechnet. Die Sortierung zeigt die engsten Fälle zuerst.

> **Als Datei:** [`loesungen-skripte/aufgabe-06-speicher-ueber-90-prozent.ps1`](loesungen-skripte/aufgabe-06-speicher-ueber-90-prozent.ps1) (offline getestet)

**Aufgabe 7**

Ein möglicher Entwurf: Anlage über die Bereitstellungsfabrik mit zwei Besitzern, Label und Laufzeit. Nach 12 Monaten ohne Änderung fragt das System die Besitzer (Bestätigungsfrist 30 Tage, Erinnerung nach 14 Tagen). Bestätigung verlängert um 12 Monate. Keine Antwort: schreibgeschützt für 6 Monate, Benachrichtigung an Besitzer und Vertretung. Danach Archivierung. Löschung nur nach Freigabe durch den Fachbereich und nach Prüfung der Aufbewahrung in Purview. Für Websites mit Aufbewahrungspflicht oder rechtlicher Sperre gilt: Der Löschschritt entfällt, die Website bleibt archiviert, bis die Frist abgelaufen ist. Verantwortlich sind Besitzer (Bestätigung), IT-Governance (Betrieb des Jobs) und Compliance (Aufbewahrung).

**Aufgabe 8**

Vorgehen: (1) Fehlerbild klären: Fehlermeldung, Link, Zeitpunkt. (2) Gastkonto prüfen: Einladung angenommen, Konto aktiv. (3) Zugriff prüfen für den Gast auf der Datei. (4) Website-Zustand prüfen: Freigabestufe, Label, Sperrstatus. (5) Anmeldeprotokoll des Gastes ansehen: blockiert der bedingte Zugriff? (6) Ergebnis dokumentieren. Mögliche Ursachen: Tenantebene verbietet die Freigabe an neue Gäste; die Website ist strenger als der Tenant eingestellt; ein Label verbietet Gäste; der Freigabelink ist abgelaufen; die Einladung wurde nicht angenommen; eine Richtlinie des bedingten Zugriffs verlangt ein Gerät oder eine Authentifizierung, die der Gast nicht erfüllt.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 04, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

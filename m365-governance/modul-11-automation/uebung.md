# Übung Modul 11: Automation, Graph API und Policy-as-Code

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

Automation führt Governance-Prüfungen regelmäßig und nachvollziehbar aus. Das Skript der Übung listet Gruppen ohne Besitzer für einen automatisierten Bericht. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-11.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Erklären Sie die Begriffe „delegierter Zugriff“ und „Anwendungszugriff“ bei Microsoft Graph. Für welche Art von Aufgaben brauchen Sie welchen?

### Aufgabe 2 (Leicht)

Warum reicht es nicht, bei einer Abfrage nur die erste Seite der Antwort zu lesen? Wie erkennt man, dass es weitere Seiten gibt, und was darf man mit der Adresse der nächsten Seite nicht tun?

### Aufgabe 3 (Leicht)

Nennen Sie fünf Eigenschaften eines betriebstauglichen PowerShell-Skripts und erklären Sie in je einem Satz, warum sie wichtig sind.

### Aufgabe 4 (Mittel)

Schreiben Sie ein Skript im Stil dieses Moduls, das alle Gruppen ohne Besitzer findet, die Liste in eine Datei schreibt und mit dem Schalter `-WhatIf` lediglich anzeigt, welche Gruppen es einer Ersatzperson als Besitzer zuweisen würde. Beschreiben Sie, warum das Skript idempotent ist.

### Aufgabe 5 (Mittel)

Ein Export der Transportregeln meldet bei jedem Lauf Hunderte Änderungen im Git-Repository, obwohl niemand etwas geändert hat. Nennen Sie drei mögliche Ursachen und die Gegenmaßnahmen.

### Aufgabe 6 (Mittel)

Beschreiben Sie den Unterschied zwischen einer Momentaufnahme, einer Baseline und einem Monitor in der Tenant-Konfigurationsverwaltung. Welche Grenzen müssen Sie bei der Planung beachten?

### Aufgabe 7 (Schwer)

Entwerfen Sie ein Gesamtkonzept „Konfiguration als Code“ für die Einstellungen bedingter Zugriff und Transportregeln: Repository-Struktur, Änderungsprozess, automatische Prüfungen, Drift-Erkennung, Benachrichtigung, Rollback. Zeichnen Sie den Ablauf als Liste von Schritten.

### Aufgabe 8 (Schwer)

Ein Automatisierungsskript soll Teams archivieren. Es läuft mit einer Anwendungsidentität, die `Directory.ReadWrite.All` besitzt, und das Geheimnis steht im Skript. Bewerten Sie die Lösung und beschreiben Sie eine sichere Neugestaltung mit Identität, Rechten, Geheimnisverwaltung, Freigabe und Protokoll.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 5, 6, 7, 8)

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-04-ohne-besitzer.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-11-automation/tests/modul-11.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Erklären Sie die Begriffe „delegierter Zugriff“ und „Anwendungszugriff“ bei Microsoft Graph. Für welche Art von Aufgaben brauchen Sie welchen?
2. Warum reicht es nicht, bei einer Abfrage nur die erste Seite der Antwort zu lesen? Wie erkennt man, dass es weitere Seiten gibt, und was darf man mit der Adresse der nächsten Seite nicht tun?
3. Nennen Sie fünf Eigenschaften eines betriebstauglichen PowerShell-Skripts und erklären Sie in je einem Satz, warum sie wichtig sind.
4. Ein Export der Transportregeln meldet bei jedem Lauf Hunderte Änderungen im Git-Repository, obwohl niemand etwas geändert hat. Nennen Sie drei mögliche Ursachen und die Gegenmaßnahmen.
5. Beschreiben Sie den Unterschied zwischen einer Momentaufnahme, einer Baseline und einem Monitor in der Tenant-Konfigurationsverwaltung. Welche Grenzen müssen Sie bei der Planung beachten?
6. Entwerfen Sie ein Gesamtkonzept „Konfiguration als Code“ für die Einstellungen bedingter Zugriff und Transportregeln: Repository-Struktur, Änderungsprozess, automatische Prüfungen, Drift-Erkennung, Benachrichtigung, Rollback. Zeichnen Sie den Ablauf als Liste von Schritten.
7. Ein Automatisierungsskript soll Teams archivieren. Es läuft mit einer Anwendungsidentität, die `Directory.ReadWrite.All` besitzt, und das Geheimnis steht im Skript. Bewerten Sie die Lösung und beschreiben Sie eine sichere Neugestaltung mit Identität, Rechten, Geheimnisverwaltung, Freigabe und Protokoll.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Beim delegierten Zugriff handelt das Programm im Namen einer angemeldeten Person und hat höchstens deren Rechte; das passt zu Aufgaben, die ein Administrator selbst ausführt. Beim Anwendungszugriff handelt die Anwendung mit eigener Identität ohne Benutzer; das braucht man für geplante, unbeaufsichtigte Aufgaben. Anwendungsrechte müssen ein Administrator genehmigen und sind oft weitreichender, weshalb sie besonders sparsam vergeben werden.

**Aufgabe 2**

Graph liefert große Listen seitenweise, zum Beispiel 100 Benutzer je Seite. Wer nur die erste Seite liest, erhält unvollständige Ergebnisse ohne Fehlermeldung. Weitere Seiten erkennt man an der Eigenschaft `@odata.nextLink` in der Antwort. Man ruft diese Adresse unverändert auf, bis sie nicht mehr erscheint. Man darf nicht den Fortsetzungswert herauslösen und in eine andere Anfrage übernehmen.

**Aufgabe 3**

Typische Eigenschaften: Parameter mit Prüfung (verhindert falsche Eingaben), Probelauf mit `-WhatIf` (zeigt Wirkung vor dem Ändern), Idempotenz (wiederholter Lauf richtet keinen Schaden an), Fehlerbehandlung (Fehler werden sichtbar statt verschluckt), Protokoll (macht Änderungen nachvollziehbar), Anmeldung ohne Geheimnis im Code (Sicherheit).

**Aufgabe 4**

Ein Lösungsvorschlag:

```powershell
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$Ersatzbesitzer, [string]$Ausgabe = ".\ohne-besitzer.csv")
$ErrorActionPreference = "Stop"
Connect-MgGraph -Scopes "Group.ReadWrite.All","User.Read.All" -NoWelcome
$user = Get-MgUser -UserId $Ersatzbesitzer
$treffer = foreach ($g in Get-MgGroup -Filter "groupTypes/any(c:c eq 'Unified')" -All -Property Id,DisplayName) {
    if (@(Get-MgGroupOwner -GroupId $g.Id).Count -eq 0) {
        $status = "geplant"
        if ($PSCmdlet.ShouldProcess($g.DisplayName, "Besitzer $Ersatzbesitzer hinzufuegen")) {
            New-MgGroupOwnerByRef -GroupId $g.Id -BodyParameter @{ "@odata.id" = "https://graph.microsoft.com/v1.0/users/$($user.Id)" }
            $status = "zugewiesen"
        }
        [pscustomobject]@{ Gruppe = $g.DisplayName; Id = $g.Id; Status = $status }
    }
}
$treffer | Export-Csv -Path $Ausgabe -NoTypeInformation -Encoding UTF8
```

Das Skript ist idempotent, weil es nur Gruppen bearbeitet, die noch keinen Besitzer haben: Nach dem ersten Lauf haben sie einen, und ein zweiter Lauf findet sie nicht mehr. Mit `-WhatIf` werden keine Änderungen ausgeführt, die Datei zeigt den Status „geplant“.

> **Als Datei:** [`loesungen-skripte/aufgabe-04-ohne-besitzer.ps1`](loesungen-skripte/aufgabe-04-ohne-besitzer.ps1) (offline getestet)
>
> **Achtung:** Mit `-WhatIf` entsteht die Datei **nicht** (der Schalter gilt auch für `Export-Csv`); der Satz „die Datei zeigt den Status geplant“ in der Lösung trifft deshalb nicht zu. Siehe README, Abschnitt „Hinweise“.

**Aufgabe 5**

Mögliche Ursachen: (1) Der Export enthält flüchtige Felder wie Zeitstempel; Gegenmaßnahme: Felder auf einen festen Satz begrenzen. (2) Die Reihenfolge der Einträge ist nicht stabil; Gegenmaßnahme: nach einem festen Schlüssel sortieren. (3) Unterschiedliche Formatierung, etwa Zeilenenden oder Einrückung; Gegenmaßnahme: einheitliche Kodierung und feste Tiefe beim Umwandeln in JSON. Zusätzlich kann der Export in einem anderen Zeitraum andere Objekte liefern, wenn Seiten nicht vollständig gelesen werden.

**Aufgabe 6**

Eine Momentaufnahme extrahiert die aktuelle Konfiguration ausgewählter Ressourcen. Eine Baseline ist die JSON-Beschreibung des Soll-Zustands. Ein Monitor prüft regelmäßig, ob der Tenant der Baseline entspricht, und erzeugt bei Abweichungen Drift-Objekte. Grenzen: Momentaufnahmen höchstens 20.000 Ressourcen je Monat, 12 sichtbare Jobs und sieben Tage Aufbewahrung; Monitore höchstens 30 je Tenant, festes Intervall von sechs Stunden, höchstens 800 überwachte Ressourcen je Tag, 200 Ressourceninstanzen je Baseline; die Änderung einer Baseline löscht bisherige Ergebnisse.

**Aufgabe 7**

Ein Beispiel: Repository mit Ordnern `soll/` (Baselines), `ist/` (nächtlicher Export), `skripte/` und `standards/`. Ablauf: (1) Änderung als Pull Request an der Baseline vorschlagen. (2) Automatische Prüfung: Formatprüfung der Dateien, Prüfung auf Geheimnisse. (3) Freigabe durch zweite Person. (4) Änderung im Portal oder per Skript mit Change-Nummer. (5) Nächtlicher Export in `ist/`. (6) Vergleich von Soll und Ist; bei Abweichung ein Ticket mit Idempotenzschlüssel. (7) Entscheidung: Baseline anpassen oder zurücksetzen. (8) Rollback aus der Sicherung, mit Prüfung. Wichtig sind der Verzicht auf Geheimnisse in den Dateien und die Begrenzung der Rechte der Automatisierung auf Lesen.

**Aufgabe 8**

Bewertung: Die Identität hat zu weitreichende Rechte (Schreibzugriff auf das gesamte Verzeichnis, obwohl nur Teams archiviert werden sollen), das Geheimnis im Skript ist ein Offenlegungsrisiko, und es gibt weder Freigabe noch Protokoll. Neugestaltung: eigene Identität für diese Aufgabe, nur die für das Archivieren nötigen Berechtigungen (laut Berechtigungsreferenz zu prüfen); wenn das Skript in Azure läuft, verwaltete Identität, sonst Zertifikat im Zertifikatspeicher oder Tresor; Ausführung nur mit genehmigter Änderungsnummer; Probelauf und Liste der Kandidaten, die die Besitzer bestätigen; Protokoll je Team; Überwachung der Anmeldungen der Identität; Eintrag im Register der Automatisierungsidentitäten mit Besitzer und Ablaufdatum.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 11, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

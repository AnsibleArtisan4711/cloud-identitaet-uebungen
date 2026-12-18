# Übung Modul 03: Teams Governance und Collaboration Lifecycle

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

Teams-Governance betrifft Erstellung, Besitz, Gäste und Archivierung von Teams. Kontrollen sind Namensregeln, Besitzer-Pflicht und Ablaufrichtlinien; die Skripte finden Teams ohne Besitzer und archivieren mit Protokoll. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-03.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Nennen Sie die fünf Phasen des Teams-Lebenszyklus und erklären Sie, warum die Archivierung vor der Löschung steht.

### Aufgabe 2 (Leicht)

Worin unterscheiden sich Gastzugriff und externer Zugriff in Teams? Nennen Sie je ein Beispiel.

### Aufgabe 3 (Leicht)

Welche drei Kanalarten gibt es, und welche hat keine eigene SharePoint-Website?

### Aufgabe 4 (Mittel)

Entwerfen Sie eine Namenskonvention für Teams mit vier Typen. Geben Sie je ein Beispiel, begründen Sie die Länge und beschreiben Sie, wie die technische Namensrichtlinie die Konvention unterstützt.

### Aufgabe 5 (Mittel)

Entwerfen Sie ein dreistufiges Modell für die Teams-Erstellung. Beschreiben Sie, wer jeweils Teams erstellen darf, wie die Vorlagen aussehen und was bei Gästen gilt.

### Aufgabe 6 (Mittel)

Schreiben Sie ein PowerShell-Skript, das alle Teams ausgibt, die weniger als zwei Besitzer haben und mindestens einen Gast enthalten.

### Aufgabe 7 (Schwer)

Ein Partnerprojekt braucht Zusammenarbeit mit 15 Personen einer anderen Firma. Vergleichen Sie Gastkonten im Team, einen privaten Kanal mit Gästen und einen freigegebenen Kanal mit B2B-Direktverbindung. Empfehlen Sie eine Lösung und begründen Sie sie.

### Aufgabe 8 (Schwer)

Erweitern Sie das Archivierungsskript so, dass nur Teams archiviert werden, deren Gruppe seit mehr als 365 Tagen nicht verlängert wurde, und dass die Entscheidung in einer Protokolldatei festgehalten wird.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 4, 5, 7)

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-06-teams-ohne-besitzer-mit-gaesten.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-03-teams/tests/modul-03.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 8: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-08-archivierung-mit-protokoll.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-03-teams/tests/modul-03.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Nennen Sie die fünf Phasen des Teams-Lebenszyklus und erklären Sie, warum die Archivierung vor der Löschung steht.
2. Worin unterscheiden sich Gastzugriff und externer Zugriff in Teams? Nennen Sie je ein Beispiel.
3. Welche drei Kanalarten gibt es, und welche hat keine eigene SharePoint-Website?
4. Entwerfen Sie eine Namenskonvention für Teams mit vier Typen. Geben Sie je ein Beispiel, begründen Sie die Länge und beschreiben Sie, wie die technische Namensrichtlinie die Konvention unterstützt.
5. Entwerfen Sie ein dreistufiges Modell für die Teams-Erstellung. Beschreiben Sie, wer jeweils Teams erstellen darf, wie die Vorlagen aussehen und was bei Gästen gilt.
6. Ein Partnerprojekt braucht Zusammenarbeit mit 15 Personen einer anderen Firma. Vergleichen Sie Gastkonten im Team, einen privaten Kanal mit Gästen und einen freigegebenen Kanal mit B2B-Direktverbindung. Empfehlen Sie eine Lösung und begründen Sie sie.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Die Phasen sind Beantragung und Anlage, Nutzung, Inaktivität, Archivierung und Löschung. Die Archivierung steht vor der Löschung, weil sie reversibel ist: Das Team bleibt lesbar und lässt sich reaktivieren, während die Löschung nach 30 Tagen endgültig wird. So kann man Fehlentscheidungen korrigieren und Aufbewahrungspflichten erfüllen.

**Aufgabe 2**

Beim Gastzugriff wird eine externe Person als Gastbenutzer im Verzeichnis geführt und einem Team zugeordnet, etwa eine Beraterin, die im Projektteam Dateien bearbeitet. Beim externen Zugriff chattet oder telefoniert eine Person mit eigenem Konto aus einer anderen Organisation, ohne Mitglied eines Teams zu sein, etwa bei einer Besprechung mit einem Lieferanten. Nur der Gastzugriff gewährt Zugriff auf Inhalte des Teams.

**Aufgabe 3**

Es gibt Standardkanäle, private Kanäle und freigegebene Kanäle. Standardkanäle haben keine eigene SharePoint-Website, sie nutzen die des Teams. Private und freigegebene Kanäle haben jeweils eine eigene Website.

**Aufgabe 4**

Ein Beispiel: Typkürzel ABT (Abteilung), PRJ (Projekt), KND (Kunde), GRM (Gremium), gefolgt von Bereich und Name, also etwa `PRJ-Vertrieb-Messe2027`. Das Typkürzel erlaubt Sortieren und Filtern, der Bereich ordnet zu, der Name bleibt kurz, damit die Gesamtlänge unter dem technischen Limit von 63 Zeichen bleibt. Die Namensrichtlinie kann ein Präfix wie `[Department]-` automatisch setzen und Wörter wie „test“ oder „admin“ sperren. Sie ersetzt die Konvention nicht, sondern erzwingt den Teil, der sich technisch abbilden lässt. Der Rest wird durch Antragsformular und Bestandsberichte unterstützt.

**Aufgabe 5**

Stufe 1: Alle Mitarbeitenden erstellen Teams aus drei bis fünf freigegebenen Vorlagen (Abteilung, Projekt, Gremium) über ein Formular oder die Bereitstellungsfabrik, mit automatischem Namen, zwei Besitzern, Standardlabel ohne Gäste. Stufe 2: Eine Gruppe von Champions darf freie Teams erstellen (Sicherheitsgruppe als erlaubte Erstellergruppe). Stufe 3: Teams mit Gästen oder hoher Vertraulichkeit nur über einen Antrag mit Genehmigung durch Datenschutz oder Sicherheitsbeauftragte, mit Label und Zugriffsüberprüfung.

**Aufgabe 6**

Ein mögliches Skript:

```powershell
Connect-MgGraph -Scopes "Group.Read.All","GroupMember.Read.All" -NoWelcome
Get-MgGroup -Filter "resourceProvisioningOptions/Any(x:x eq 'Team')" -All -Property Id,DisplayName |
  ForEach-Object {
    $o = @(Get-MgGroupOwner -GroupId $_.Id).Count
    if ($o -lt 2) {
      $g = @(Get-MgGroupMember -GroupId $_.Id -All |
             Where-Object { $_.AdditionalProperties.userType -eq 'Guest' }).Count
      if ($g -ge 1) { [pscustomobject]@{ Team = $_.DisplayName; Besitzer = $o; Gaeste = $g } }
    }
  } | Format-Table -AutoSize
```

Das Skript zählt zuerst die Besitzer und fragt die Gäste nur dann ab, wenn die Besitzerbedingung erfüllt ist. Das spart Abfragen und beschleunigt den Lauf in großen Tenants. Die Kombination ist ein typischer Risikoindikator: Gäste ohne ausreichende Aufsicht.

> **Als Datei:** [`loesungen-skripte/aufgabe-06-teams-ohne-besitzer-mit-gaesten.ps1`](loesungen-skripte/aufgabe-06-teams-ohne-besitzer-mit-gaesten.ps1) (offline getestet)

**Aufgabe 7**

Gastkonten im Team geben den 15 Personen Zugriff auf das gesamte Team und erzeugen 15 Gastobjekte, die bereinigt werden müssen. Ein privater Kanal mit Gästen verlangt trotzdem, dass die Gäste zuerst Teammitglieder sind, und schränkt nur die Sicht im Team ein; die Gäste bleiben im Verzeichnis. Ein freigegebener Kanal mit B2B-Direktverbindung gibt den Partnern nur Zugriff auf den Kanal, sie melden sich mit dem eigenen Konto an, und es entstehen keine Gastobjekte. Empfehlung: freigegebener Kanal, sofern die Partnerorganisation die Direktverbindung zulässt und die benötigten Funktionen unterstützt sind. Voraussetzung ist die gegenseitige Freigabe der Cross-Tenant-Einstellungen. Ansonsten ist der Gastzugriff mit einem dedizierten Projektteam, Befristung über Zugriffspaket und Überprüfung die Rückfalllösung.

**Aufgabe 8**

Ein mögliches Vorgehen: Die Eigenschaft `RenewedDateTime` der Gruppe mit dem Grenzdatum vergleichen und jede Entscheidung mit Zeitstempel in eine Datei schreiben.

```powershell
param([Parameter(Mandatory)][string]$CsvPfad, [switch]$Ausfuehren)
Connect-MgGraph -Scopes "TeamSettings.ReadWrite.All","Group.Read.All" -NoWelcome
$grenze = (Get-Date).AddDays(-365)
$log = ".\archivierung-$(Get-Date -Format yyyyMMdd).log"
foreach ($z in Import-Csv $CsvPfad) {
  $g = Get-MgGroup -GroupId $z.TeamId -Property Id,DisplayName,RenewedDateTime
  if ($g.RenewedDateTime -gt $grenze) {
    Add-Content $log "$(Get-Date -Format s) UEBERSPRUNGEN $($g.DisplayName) (juenger als 365 Tage)"
    continue
  }
  if ($Ausfuehren) { Invoke-MgArchiveTeam -TeamId $g.Id }
  Add-Content $log "$(Get-Date -Format s) $(if($Ausfuehren){'ARCHIVIERT'}else{'PROBELAUF'}) $($g.DisplayName)"
}
```

Das Skript schreibt für jede Entscheidung eine Zeile mit Zeitstempel. Dadurch ist nachvollziehbar, warum ein Team archiviert oder übersprungen wurde. Der Probelauf wird ebenfalls protokolliert, sodass ein Mensch die Liste vor dem eigentlichen Lauf prüfen kann.

> **Als Datei:** [`loesungen-skripte/aufgabe-08-archivierung-mit-protokoll.ps1`](loesungen-skripte/aufgabe-08-archivierung-mit-protokoll.ps1) (offline getestet)

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 03, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

# Übung Modul 02: Identity Governance und Zugriffskontrolle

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

Identity Governance regelt den Lebenszyklus von Identitäten und Zugriffen: Eintritt, Wechsel und Austritt, Zugriffspakete, Zugriffsüberprüfungen und privilegierte Rollen (PIM). Die Skripte zeigen, wie man Gruppen ohne Besitzer und Gastkonten findet. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-02.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Nennen Sie die drei Lebenszyklen der Entra ID Governance und ordnen Sie jedem ein Werkzeug zu.

### Aufgabe 2 (Leicht)

Erklären Sie in zwei bis drei Sätzen den Unterschied zwischen einer berechtigten (eligible) und einer aktiven Rollenzuweisung in PIM.

### Aufgabe 3 (Leicht)

Welche Informationen braucht ein Lifecycle Workflow, damit er bei einem Eintritt automatisch startet? Nennen Sie mindestens drei Bestandteile.

### Aufgabe 4 (Mittel)

Ein Projektleiter möchte, dass externe Berater Zugriff auf ein Team und eine SharePoint-Website erhalten, aber nur für drei Monate und nach seiner Genehmigung. Beschreiben Sie, wie Sie das mit Katalog, Zugriffspaket und Richtlinie abbilden.

### Aufgabe 5 (Mittel)

Sie sollen eine Zugriffsüberprüfung für die Rolle Globaler Administrator entwerfen. Legen Sie Prüfer, Rhythmus, Standardentscheidung und Anwendung der Ergebnisse fest und begründen Sie jede Wahl.

### Aufgabe 6 (Mittel)

Schreiben Sie ein PowerShell-Skript, das alle Microsoft-365-Gruppen mit weniger als zwei Besitzern in eine CSV-Datei `gruppen-ohne-besitzer.csv` exportiert (Spalten: Name, Anzahl Besitzer, Erstellungsdatum).

### Aufgabe 7 (Schwer)

Schreiben Sie ein Skript, das alle Gäste findet, die seit mehr als 120 Tagen keine erfolgreiche Anmeldung hatten oder deren Einladung seit mehr als 45 Tagen aussteht, und gibt sie getrennt nach den beiden Kategorien aus.

### Aufgabe 8 (Schwer)

Ein Kunde meldet: „Seit gestern können neue Mitarbeitende keine Teams mehr erstellen, aber zwei Administratoren können es noch.“ Beschreiben Sie Ihr Vorgehen und mindestens drei mögliche Ursachen. Nennen Sie, wo Sie jeweils nachsehen.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 4, 5, 8)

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-06-gruppen-ohne-besitzer.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-02-identity/tests/modul-02.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 7: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-07-gaeste-pruefen.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-02-identity/tests/modul-02.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Nennen Sie die drei Lebenszyklen der Entra ID Governance und ordnen Sie jedem ein Werkzeug zu.
2. Erklären Sie in zwei bis drei Sätzen den Unterschied zwischen einer berechtigten (eligible) und einer aktiven Rollenzuweisung in PIM.
3. Welche Informationen braucht ein Lifecycle Workflow, damit er bei einem Eintritt automatisch startet? Nennen Sie mindestens drei Bestandteile.
4. Ein Projektleiter möchte, dass externe Berater Zugriff auf ein Team und eine SharePoint-Website erhalten, aber nur für drei Monate und nach seiner Genehmigung. Beschreiben Sie, wie Sie das mit Katalog, Zugriffspaket und Richtlinie abbilden.
5. Sie sollen eine Zugriffsüberprüfung für die Rolle Globaler Administrator entwerfen. Legen Sie Prüfer, Rhythmus, Standardentscheidung und Anwendung der Ergebnisse fest und begründen Sie jede Wahl.
6. Ein Kunde meldet: „Seit gestern können neue Mitarbeitende keine Teams mehr erstellen, aber zwei Administratoren können es noch.“ Beschreiben Sie Ihr Vorgehen und mindestens drei mögliche Ursachen. Nennen Sie, wo Sie jeweils nachsehen.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Die drei Lebenszyklen sind der Identitätslebenszyklus (Eintritt, Wechsel, Austritt; Werkzeug: Lifecycle Workflows), der Zugriffslebenszyklus (Zugriffspakete und Zugriffsüberprüfungen) und der Lebenszyklus privilegierter Zugriffe (Privileged Identity Management). Wichtig ist die Unterscheidung: Der erste regelt, wer zur Organisation gehört, der zweite, worauf er zugreift, der dritte, wer verwalten darf.

**Aufgabe 2**

Eine berechtigte Zuweisung erlaubt es der Person, die Rolle bei Bedarf zu aktivieren, sie ist aber nicht wirksam. Eine aktive Zuweisung ist dauerhaft oder zeitlich begrenzt wirksam. PIM erzwingt bei der Aktivierung Maßnahmen wie Mehrstufen-Authentifizierung und Begründung, und die Aktivierung läuft nach der eingestellten Dauer von selbst ab. Dadurch bestehen Rechte nur während des tatsächlichen Bedarfs.

**Aufgabe 3**

Mindestens nötig sind: ein Bereich (wer ist betroffen, zum Beispiel eine Abteilung), ein zeitbasierter Auslöser auf einem Benutzerattribut (zum Beispiel `employeeHireDate` mit einem Versatz), eine Liste von Aufgaben (Konto aktivieren, Willkommens-E-Mail senden) und gepflegte Benutzerdaten. Ohne ein Eintrittsdatum am Benutzerobjekt läuft der Workflow nicht, auch wenn er korrekt konfiguriert ist.

**Aufgabe 4**

Im Katalog des Projekts legt man ein Zugriffspaket an, das das Team und die Website enthält (jeweils mit Rolle Mitglied beziehungsweise Besucher). Die Richtlinie lässt Benutzer aus einer verbundenen Organisation oder bestimmte externe Verzeichnisse anfordern, verlangt Genehmigung durch den Projektleiter, setzt den Ablauf auf 90 Tage und aktiviert, dass das Gastkonto nach Ablauf des letzten Zugriffs automatisch entfernt wird. Optional folgt eine Zugriffsüberprüfung nach 60 Tagen. Der Projektleiter wird als Katalogbesitzer delegiert und kann Ressourcen nur hinzufügen, die er selbst besitzt.

**Aufgabe 5**

Prüfer sollten unabhängige Personen sein, etwa die Sicherheitsbeauftragte und die IT-Leitung, nicht die Administratoren selbst. Der Rhythmus ist vierteljährlich oder bei kleiner Gruppe monatlich. Standardentscheidung bei fehlender Reaktion ist „Zugriff entziehen“, weil eine nicht bestätigte Dauerberechtigung ein Risiko darstellt. Ergebnisse werden automatisch angewendet, mit verpflichtender Begründung. Wichtig: Notfallkonten werden in die Überprüfung einbezogen oder bewusst dokumentiert ausgenommen.

**Aufgabe 6**

Ein mögliches Skript:

```powershell
Connect-MgGraph -Scopes "Group.Read.All" -NoWelcome
Get-MgGroup -Filter "groupTypes/any(c:c eq 'Unified')" -All -Property Id,DisplayName,CreatedDateTime |
  ForEach-Object {
    $n = @(Get-MgGroupOwner -GroupId $_.Id).Count
    if ($n -lt 2) {
      [pscustomobject]@{ Name = $_.DisplayName; AnzahlBesitzer = $n; Erstellt = $_.CreatedDateTime }
    }
  } | Export-Csv ".\gruppen-ohne-besitzer.csv" -NoTypeInformation -Encoding UTF8
```

Das Skript filtert auf Microsoft-365-Gruppen, zählt die Besitzer je Gruppe und schreibt nur die Gruppen mit weniger als zwei Besitzern in die CSV-Datei. Das Einpacken mit `@(...)` stellt sicher, dass auch bei null oder einem Besitzer eine Anzahl bestimmt werden kann.

> **Als Datei:** [`loesungen-skripte/aufgabe-06-gruppen-ohne-besitzer.ps1`](loesungen-skripte/aufgabe-06-gruppen-ohne-besitzer.ps1) (offline getestet)

**Aufgabe 7**

Ein mögliches Skript:

```powershell
Connect-MgGraph -Scopes "User.Read.All","AuditLog.Read.All" -NoWelcome
$g = Get-MgUser -Filter "userType eq 'Guest'" -All `
     -Property Id,DisplayName,Mail,CreatedDateTime,ExternalUserState,SignInActivity
$inaktiv = $g | Where-Object {
  $_.ExternalUserState -ne 'PendingAcceptance' -and
  ( -not $_.SignInActivity.LastSuccessfulSignInDateTime -or
    $_.SignInActivity.LastSuccessfulSignInDateTime -lt (Get-Date).AddDays(-120) ) }
$offen = $g | Where-Object {
  $_.ExternalUserState -eq 'PendingAcceptance' -and
  $_.CreatedDateTime -lt (Get-Date).AddDays(-45) }
"--- Inaktiv (>120 Tage) ---"; $inaktiv | Select-Object DisplayName, Mail
"--- Einladung offen (>45 Tage) ---"; $offen | Select-Object DisplayName, Mail, CreatedDateTime
```

Die beiden Kategorien werden getrennt gefiltert, damit offene Einladungen nicht als inaktive Gäste doppelt erscheinen. Gäste mit offener Einladung haben naturgemäß keine Anmeldung.

> **Als Datei:** [`loesungen-skripte/aufgabe-07-gaeste-pruefen.ps1`](loesungen-skripte/aufgabe-07-gaeste-pruefen.ps1) (offline getestet)

**Aufgabe 8**

Vorgehen: Zuerst klären, ob sich etwas geändert hat (Überwachungsprotokoll nach Änderungen an Verzeichniseinstellungen in den letzten 24 Stunden filtern). Mögliche Ursachen: Erstens wurde die Einschränkung der Gruppenerstellung auf eine Sicherheitsgruppe aktiviert; Administratorrollen sind ausgenommen, was erklärt, warum zwei Administratoren weiterhin können (Verzeichniseinstellung `Group.Unified` prüfen). Zweitens ist die Änderung noch nicht überall wirksam oder umgekehrt erst jetzt angekommen, da sie mindestens 30 Minuten braucht. Drittens könnte eine Namensrichtlinie oder eine gesperrte Wortliste neue Teams ablehnen (Fehlermeldung des Anlegens ansehen). Viertens könnte eine Teams-Richtlinie oder eine Lizenzänderung die Erstellung verhindern. Das Ergebnis wird im Ticket dokumentiert und die Ursache im Betriebshandbuch ergänzt.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 02, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

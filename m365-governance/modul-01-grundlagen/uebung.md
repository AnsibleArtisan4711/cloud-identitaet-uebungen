# Übung Modul 01: Grundlagen, Governance-Modell und Zielarchitektur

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

Governance heißt in Microsoft 365, Regeln so festzulegen, dass Zusammenarbeit möglich bleibt und Risiken kontrollierbar werden. Du ordnest Maßnahmen den Kontrolltypen (vorbeugend, aufdeckend, korrigierend) zu, klärst Rollen mit einer RACI-Matrix und formulierst Baseline-Punkte messbar. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-01.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht, Wissen)

Ordnen Sie die folgenden Maßnahmen den Kontrolltypen vorbeugend, aufdeckend oder korrigierend zu und begründen Sie kurz: (a) Namensrichtlinie für Gruppen, (b) monatlicher Bericht über Gruppen ohne Besitzer, (c) Wiederherstellen einer gelöschten Gruppe, (d) Einschränkung der Gruppenerstellung auf eine Sicherheitsgruppe.

### Aufgabe 2 (Leicht, Wissen)

Erklären Sie in je einem Satz den Unterschied zwischen Governance, Management und Administration. Ordnen Sie dann zu: „Der Teamverantwortliche legt fest, dass Gäste nach 180 Tagen ablaufen.“, „Ein Administrator legt ein Team an.“, „Die IT-Leitung plant die Einführung der Ablaufrichtlinie bis Ende des Quartals.“

### Aufgabe 3 (Mittel, Konzept)

Die folgende RACI-Zeile ist fehlerhaft: Aufgabe „Gastzugriff verlängern“, Teambesitzer = A, Governance Lead = A, Service Owner = R. Beschreiben Sie den Fehler und korrigieren Sie die Zeile begründet.

### Aufgabe 4 (Mittel, Praxis)

Erweitern Sie das Skript `Find-GroupsWithFewOwners.ps1` so, dass nur Gruppen berücksichtigt werden, die älter als 30 Tage sind (neue Gruppen werden häufig erst nach der Erstellung vollständig eingerichtet). Verwenden Sie die Eigenschaft `CreatedDateTime`.

### Aufgabe 5 (Mittel, Praxis)

Ergänzen Sie die Datei `policy-tenant.json` um die Regel `maxGuestShare` (maximaler Anteil der Gäste an allen Benutzern, Wert 0.2) und erweitern Sie `Test-PolicyCompliance.ps1` um die Prüfung dieser Regel. Verwenden Sie `Get-MgUserCount`.

### Aufgabe 6 (Mittel, Konzept)

Formulieren Sie die vage Aussage „Die Zusammenarbeit mit Externen ist sicher“ als messbaren Baseline-Punkt mit Soll-Wert, Prüfmethode (automatisch oder manuell), Verantwortlichem und Prüfintervall.

### Aufgabe 7 (Schwer, Konzept)

Ein Mittelständler mit 800 Beschäftigten, einer IT-Abteilung von sechs Personen und starker Nutzung von Teams möchte ein Operating Model einführen. Entwerfen Sie auf einer Seite die Rollen, die drei wichtigsten Prozesse und die Kennzahlen. Begründen Sie, ob Sie ein zentrales oder föderiertes Modell wählen.

### Aufgabe 8 (Schwer, Praxis)

Erweitern Sie `New-GovernanceBacklog.ps1` so, dass Nutzen und Risiko unterschiedlich gewichtet werden können (Parameter `-WeightBenefit` und `-WeightRisk`, Standardwert 1) und dass Maßnahmen mit Aufwand 0 oder einem nicht numerischen Wert eine verständliche Fehlermeldung erzeugen, statt das Skript abstürzen zu lassen.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 6, 7)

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/Find-GroupsWithFewOwners.aufgabe-4.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-01-grundlagen/tests/modul-01.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 5: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/Test-PolicyCompliance.aufgabe-5.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-01-grundlagen/tests/modul-01.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 8: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/New-GovernanceBacklog.aufgabe-8.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-01-grundlagen/tests/modul-01.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Ordnen Sie die folgenden Maßnahmen den Kontrolltypen vorbeugend, aufdeckend oder korrigierend zu und begründen Sie kurz: (a) Namensrichtlinie für Gruppen, (b) monatlicher Bericht über Gruppen ohne Besitzer, (c) Wiederherstellen einer gelöschten Gruppe, (d) Einschränkung der Gruppenerstellung auf eine Sicherheitsgruppe.
2. Erklären Sie in je einem Satz den Unterschied zwischen Governance, Management und Administration. Ordnen Sie dann zu: „Der Teamverantwortliche legt fest, dass Gäste nach 180 Tagen ablaufen.“, „Ein Administrator legt ein Team an.“, „Die IT-Leitung plant die Einführung der Ablaufrichtlinie bis Ende des Quartals.“
3. Die folgende RACI-Zeile ist fehlerhaft: Aufgabe „Gastzugriff verlängern“, Teambesitzer = A, Governance Lead = A, Service Owner = R. Beschreiben Sie den Fehler und korrigieren Sie die Zeile begründet.
4. Formulieren Sie die vage Aussage „Die Zusammenarbeit mit Externen ist sicher“ als messbaren Baseline-Punkt mit Soll-Wert, Prüfmethode (automatisch oder manuell), Verantwortlichem und Prüfintervall.
5. Ein Mittelständler mit 800 Beschäftigten, einer IT-Abteilung von sechs Personen und starker Nutzung von Teams möchte ein Operating Model einführen. Entwerfen Sie auf einer Seite die Rollen, die drei wichtigsten Prozesse und die Kennzahlen. Begründen Sie, ob Sie ein zentrales oder föderiertes Modell wählen.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

(a) vorbeugend: Die Richtlinie greift bei der Erstellung und verhindert unerwünschte Namen. (b) aufdeckend: Der Bericht findet bestehende Verstöße nach dem Ereignis. (c) korrigierend: Der gewünschte Zustand wird wiederhergestellt, nachdem ein Fehler passiert ist. (d) vorbeugend: Nur Mitglieder der Erstellergruppe können überhaupt Gruppen anlegen. Wichtig ist die Begründung: Der Zeitpunkt der Wirkung (vor, nach oder bei der Korrektur eines Ereignisses) entscheidet.

**Aufgabe 2**

Governance legt fest, wer nach welchen Regeln entscheidet. Management organisiert die Umsetzung mit Ressourcen und Terminen. Administration führt die technischen Tätigkeiten im Alltag aus. Zuordnung: Die 180-Tage-Regel ist Governance (Regelsetzung). Das Anlegen des Teams ist Administration. Die Planung der Einführung bis Quartalsende ist Management.

**Aufgabe 3**

Pro Aufgabe darf es nur einen Accountable (Gesamtverantwortlichen) geben. Zwei „A“ bedeuten, dass im Konfliktfall niemand entscheidet. Korrekt ist: Teambesitzer = A/R (er kennt die Notwendigkeit und führt die Verlängerung aus), Service Owner = C (berät zur Technik), Governance Lead = I (wird informiert, prüft die Einhaltung des Standards). Die Zeile bildet damit das föderierte Prinzip ab: Die Entscheidung liegt bei dem, der den Bedarf kennt.

**Aufgabe 4**

Das Filtern geschieht nach dem Laden der Gruppen in der Schleife, weil `CreatedDateTime` bereits im Property-Auswahlsatz enthalten ist:

```powershell
$cutoff = (Get-Date).AddDays(-30)
$result = foreach ($g in $groups) {
    if ($g.CreatedDateTime -gt $cutoff) { continue }   # zu neu, ueberspringen
    $owners = @(Get-MgGroupOwner -GroupId $g.Id -All)
    if ($owners.Count -lt $MinOwners) {
        [pscustomobject]@{ Gruppe=$g.DisplayName; GruppenId=$g.Id
                           Besitzer=$owners.Count; Erstellt=$g.CreatedDateTime }
    }
}
```

Die Schleife überspringt mit `continue` jede Gruppe, die nach dem Stichtag erstellt wurde, und spart damit auch die Besitzerabfrage. Als Verbesserung könnten Sie den Wert 30 als Parameter `-MinAgeDays` anbieten.

> **Lauffähige Fassung:** [`loesungen-skripte/Find-GroupsWithFewOwners.aufgabe-4.ps1`](loesungen-skripte/Find-GroupsWithFewOwners.aufgabe-4.ps1) (Listing 2 mit eingesetztem Ausschnitt; offline getestet).

**Aufgabe 5**

In der JSON-Datei wird unter `rules` die Zeile `"maxGuestShare": 0.2` ergänzt. Im Skript kommt hinzu:

```powershell
Connect-MgGraph -Scopes "RoleManagement.Read.Directory","User.Read.All" -NoWelcome
$all    = Get-MgUserCount -ConsistencyLevel eventual
$guests = Get-MgUserCount -Filter "userType eq 'Guest'" -ConsistencyLevel eventual
$share  = if ($all -gt 0) { [math]::Round($guests / $all, 3) } else { 0 }
[pscustomobject]@{
    Regel    = "maxGuestShare"
    Soll     = "<= $($policy.rules.maxGuestShare)"
    Ist      = $share
    Ergebnis = if ($share -le $policy.rules.maxGuestShare) { "OK" } else { "ABWEICHUNG" }
}
```

Wichtig sind der erweiterte Abfragemodus (`ConsistencyLevel eventual`), den die Zählabfragen für Filter benötigen, und die Absicherung gegen eine Division durch null in leeren Testtenants.

> **Lauffähige Fassung:** [`loesungen-skripte/Test-PolicyCompliance.aufgabe-5.ps1`](loesungen-skripte/Test-PolicyCompliance.aufgabe-5.ps1) mit [`policy-tenant.aufgabe-5.json`](loesungen-skripte/policy-tenant.aufgabe-5.json) (offline getestet).

**Aufgabe 6**

Beispiel: „Jeder Gast ist einem Team zugeordnet und hat eine bestätigte Zugriffsüberprüfung, die nicht älter als 180 Tage ist.“ Soll: 100 Prozent der Gäste. Prüfmethode: automatisch über einen Bericht der Zugriffsüberprüfungen, ergänzt durch eine manuelle Stichprobe von zehn Gästen. Verantwortlicher: Governance Lead (Auswertung), Teambesitzer (Bestätigung). Prüfintervall: vierteljährlich. Eine gute Antwort enthält alle vier Angaben und eine Messgröße, nicht nur eine Absichtserklärung.

**Aufgabe 7**

Eine mögliche Lösung: Mit sechs IT-Mitarbeitern und 800 Beschäftigten ist ein föderiertes Modell mit zentralen Leitplanken sinnvoll, weil das Kernteam die Einzelanfragen nicht allein bewältigen kann. Rollen: ein Governance Lead (Teilzeit in der IT), ein Sponsor aus der Geschäftsführung, Service Owner für Teams/SharePoint und Identität, benannte Besitzer in den Fachbereichen, Champions je Abteilung. Prozesse: (1) Teamanfrage mit Namensstandard und zwei Besitzern, (2) Gastfreigabe mit Befristung und Überprüfung, (3) Ausnahmegenehmigung mit Ablaufdatum. Kennzahlen: Anteil der Gruppen mit mindestens zwei Besitzern, Anteil der Gäste mit gültiger Überprüfung, Anzahl der offenen Ausnahmen. Eine Begründung für die Wahl, die Vor- und Nachteile abwägt, ist wichtiger als die konkrete Auswahl.

**Aufgabe 8**

Ein möglicher Ansatz:

```powershell
param([double]$WeightBenefit = 1, [double]$WeightRisk = 1)
$backlog = $csv | ConvertFrom-Csv | ForEach-Object {
    $aufwand = 0
    if (-not [int]::TryParse($_.Aufwand, [ref]$aufwand) -or $aufwand -le 0) {
        Write-Warning "Massnahme '$($_.Massnahme)': Aufwand muss eine Zahl groesser 0 sein."
        return    # Zeile ueberspringen
    }
    $score = ($WeightBenefit * [int]$_.Nutzen + $WeightRisk * [int]$_.Risiko) / $aufwand
    $_ | Add-Member -NotePropertyName Prioritaet -NotePropertyValue ([math]::Round($score,2)) -PassThru
}
```

`TryParse` wandelt Text sicher in eine Zahl um und liefert bei Misserfolg `false`, statt eine Ausnahme auszulösen. Mit `return` innerhalb von `ForEach-Object` wird nur die aktuelle Zeile verlassen, nicht das ganze Skript. Die Gewichte gehen als Faktoren in die Formel ein. Mit `-WeightRisk 2` bevorzugt man Maßnahmen, die Risiken senken.

> **Lauffähige Fassung:** [`loesungen-skripte/New-GovernanceBacklog.aufgabe-8.ps1`](loesungen-skripte/New-GovernanceBacklog.aufgabe-8.ps1) (Listing 8 mit eingesetztem Ausschnitt; offline getestet).

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 01, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

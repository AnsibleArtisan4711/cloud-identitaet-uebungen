# Übung Modul 07: Compliance, Audit und Risk Management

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

Compliance und Audit machen Nachweise möglich: Welche Freigabelinks existieren, welche Ereignisse sind protokolliert, welche Kontrolle wird wodurch belegt (Nachweismatrix). Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-07.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Was beantwortet das einheitliche Überwachungsprotokoll, und warum ist die Aufbewahrungsdauer der Einträge für die Governance wichtig?

### Aufgabe 2 (Leicht)

Nennen Sie die Phasen eines eDiscovery-Prozesses und erklären Sie, warum der Suchumfang möglichst eng sein soll.

### Aufgabe 3 (Leicht)

Erklären Sie den Unterschied zwischen einer Aufbewahrungsrichtlinie und einem Legal Hold.

### Aufgabe 4 (Mittel)

Schreiben Sie eine Audit-Suche, die alle Erstellungen von Freigabelinks (Operation SharingLinkCreated; prüfen Sie den Namen in Ihrer Umgebung) der letzten drei Tage ausgibt, mit Benutzer, Datei und Zeitpunkt.

### Aufgabe 5 (Mittel)

Die Betriebsrätin fragt, warum Insider Risk eingeführt werden soll und wie die Beschäftigten geschützt werden. Formulieren Sie fünf Punkte, die Sie in einer Betriebsvereinbarung regeln würden.

### Aufgabe 6 (Mittel)

Beschreiben Sie, wie Sie die Funktionstrennung bei Communication Compliance überprüfen und welche Befunde Sie melden.

### Aufgabe 7 (Schwer)

Erstellen Sie eine Nachweismatrix mit mindestens sechs Zeilen für die Anforderung „Zugriff auf personenbezogene Daten ist auf Berechtigte beschränkt“ und verweisen Sie auf Maßnahmen aus den Modulen 2, 4, 6 und 7. Nennen Sie Verantwortliche und Nachweise.

### Aufgabe 8 (Schwer)

Ein Hold wurde vor sechs Wochen eingerichtet. Jetzt stellt sich heraus, dass die OneDrive-Daten des Beschäftigten fehlen. Beschreiben Sie die Fehlersuche Schritt für Schritt, nennen Sie mögliche Ursachen und die Maßnahmen, die Sie künftig verhindern.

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-04-sharing-links.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-07-compliance-audit/tests/modul-07.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Was beantwortet das einheitliche Überwachungsprotokoll, und warum ist die Aufbewahrungsdauer der Einträge für die Governance wichtig?
2. Nennen Sie die Phasen eines eDiscovery-Prozesses und erklären Sie, warum der Suchumfang möglichst eng sein soll.
3. Erklären Sie den Unterschied zwischen einer Aufbewahrungsrichtlinie und einem Legal Hold.
4. Die Betriebsrätin fragt, warum Insider Risk eingeführt werden soll und wie die Beschäftigten geschützt werden. Formulieren Sie fünf Punkte, die Sie in einer Betriebsvereinbarung regeln würden.
5. Beschreiben Sie, wie Sie die Funktionstrennung bei Communication Compliance überprüfen und welche Befunde Sie melden.
6. Erstellen Sie eine Nachweismatrix mit mindestens sechs Zeilen für die Anforderung „Zugriff auf personenbezogene Daten ist auf Berechtigte beschränkt“ und verweisen Sie auf Maßnahmen aus den Modulen 2, 4, 6 und 7. Nennen Sie Verantwortliche und Nachweise.
7. Ein Hold wurde vor sechs Wochen eingerichtet. Jetzt stellt sich heraus, dass die OneDrive-Daten des Beschäftigten fehlen. Beschreiben Sie die Fehlersuche Schritt für Schritt, nennen Sie mögliche Ursachen und die Maßnahmen, die Sie künftig verhindern.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Das Protokoll beantwortet, wer wann welche Aktivität in welchem Dienst durchgeführt hat. Die Aufbewahrungsdauer bestimmt, wie weit zurück Untersuchungen möglich sind. Ein Ereignis, das älter als die Aufbewahrung ist, lässt sich nicht mehr belegen; die Dauer muss zu den Nachweispflichten und zur Lizenz passen.

**Aufgabe 2**

Die Phasen sind Identifizieren, Sichern, Sammeln, Prüfen und Herausgeben. Ein enger Suchumfang entspricht dem Grundsatz der Erforderlichkeit, reduziert die Menge verarbeiteter personenbezogener Daten, erleichtert die Prüfung und verringert das Risiko bei Export und Weitergabe.

**Aufgabe 3**

Eine Aufbewahrungsrichtlinie ist eine Dauerregel zur Datenverwaltung mit definiertem Ende, die flächendeckend wirkt. Ein Legal Hold ist eine gezielte Sperre für einen Fall, die ohne Ablaufdatum gilt, bis jemand sie aufhebt, und die dem Fall zugeordnet ist. Der Hold dient der Beweissicherung, die Richtlinie der laufenden Datenverwaltung.

**Aufgabe 4**

Ein möglicher Entwurf:

```powershell
Connect-ExchangeOnline
$ende = (Get-Date).ToUniversalTime(); $start = $ende.AddDays(-3)
Search-UnifiedAuditLog -StartDate $start -EndDate $ende `
    -Operations SharingLinkCreated -ResultSize 5000 |
  ForEach-Object {
    $d = $_.AuditData | ConvertFrom-Json
    [pscustomobject]@{ Zeit = $_.CreationDate; Benutzer = $_.UserIds
                       Datei = $d.SourceFileName }
  } | Sort-Object Zeit | Format-Table -AutoSize
```

Das Skript begrenzt den Zeitraum auf drei Tage in UTC, filtert nach der Operation, wandelt das JSON-Feld in Objekte um und gibt eine Tabelle aus. Den genauen Operationsnamen prüft man mit einer Suche ohne Filter in einem kleinen Zeitfenster.

> **Als Datei:** [`loesungen-skripte/aufgabe-04-sharing-links.ps1`](loesungen-skripte/aufgabe-04-sharing-links.ps1) (offline getestet)

**Aufgabe 5**

Mögliche Punkte: (1) konkreter Zweck (Schutz von Betriebsgeheimnissen, keine Leistungskontrolle), (2) Pseudonymisierung als Standard und Vier-Augen-Prinzip bei Aufhebung, (3) benannte Rollen und Prüfer mit Schulung, (4) Aufbewahrungsfrist für Warnungen und Fälle, (5) Informationspflicht gegenüber Beschäftigten und Beteiligung des Betriebsrats bei Änderungen. Ergänzend: Verbot, Ergebnisse allein für arbeitsrechtliche Maßnahmen zu verwenden.

**Aufgabe 6**

Man liest die Mitglieder der vier Rollengruppen aus, bildet die Schnittmenge zwischen Administratoren und Prüfern und meldet jede Überschneidung als Befund. Zusätzlich meldet man Gruppen ohne Mitglied (Prozesslücke), Mitglieder, die nicht mehr im Unternehmen sind, und Personen mit zu breiten Rollen. Das Ergebnis geht in das regelmäßige Berechtigungsreview.

**Aufgabe 7**

Beispielzeilen: (1) Rollenbasierter Zugriff mit Gruppen, Maßnahme Zugriffsüberprüfung (Modul 2), Verantwortlich IT-Governance, Nachweis Bericht der Überprüfung. (2) Eingeschränkte Freigabe für Websites (Modul 4), Verantwortlich SharePoint-Betrieb, Nachweis Einstellungen und Bericht. (3) Klassifizierung mit Labels (Modul 6), Verantwortlich Compliance, Nachweis Labelrichtlinie. (4) DLP gegen unbefugten Versand (Modul 6), Verantwortlich Compliance, Nachweis Richtlinie und Trefferbericht. (5) Protokollierung von Zugriffen (Lerneinheit 7.1), Verantwortlich Security, Nachweis Audit-Konfiguration. (6) Nachvollziehbare Administration (Modul 8, Privileged Access), Verantwortlich Security, Nachweis PIM-Protokolle. Hinweis: Welche Anforderung konkret gilt, ist rechtlich zu klären.

> **Als Datei:** [`loesungen-skripte/nachweismatrix-aufgabe-07.csv`](loesungen-skripte/nachweismatrix-aufgabe-07.csv) (sechs Zeilen aus dieser Lösung als CSV mit Semikolon; wird von `Test-EvidenceMatrix.ps1` ohne Lücken gelesen. Die Statuswerte „Entwurf“ sind ein Platzhalter, keine Aussage über einen echten Tenant.)

**Aufgabe 8**

Vorgehen: (1) Status der Sperrrichtlinie prüfen (Verteilungsstatus, aktiviert). (2) Prüfen, ob die OneDrive-Adresse in der Richtlinie steht und korrekt geschrieben ist. (3) Prüfen, ob der Benutzer ein OneDrive besitzt und ob die Daten dort tatsächlich fehlen oder nur im Papierkorb liegen. (4) Prüfen, wann die Daten gelöscht wurden (Audit) im Verhältnis zum Hold-Beginn. (5) Wiederherstellung aus Papierkorb und gegebenenfalls Preservation-Hold-Bibliothek. Mögliche Ursachen: OneDrive nicht in die Sperre aufgenommen, Verteilungsfehler, Löschung vor dem Hold, Sperre mit Abfrage, die die Dateien nicht erfasst. Künftig verhindert eine Checkliste den Fehler: Umfang aus Postfach, OneDrive, Teams, Statusprüfung nach 24 Stunden, Dokumentation im Fall.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 07, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

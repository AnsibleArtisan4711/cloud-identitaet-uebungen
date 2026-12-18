# Übung Modul 12: Migration, Kosten, Adoption und BCDR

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

Migration und Betriebskontinuität (BCDR) fragen, was beim Wechsel oder Ausfall erhalten bleiben muss. Das Skript der Übung berechnet einen Nutzungsgrad als Entscheidungsgrundlage. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-12.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Nennen Sie die vier Ebenen einer Ist-Analyse und geben Sie für jede ein Beispiel, wie Sie sie erheben würden. Warum ist die organisatorische Ebene besonders wichtig?

### Aufgabe 2 (Leicht)

Erklären Sie die Begriffe RPO und RTO in eigenen Worten und geben Sie je ein Beispiel für zwei Datenklassen mit unterschiedlichen Anforderungen.

### Aufgabe 3 (Leicht)

Welche Rolle spielen Champions bei der Einführung von Governance? Nennen Sie vier Bestandteile eines Champions-Programms.

### Aufgabe 4 (Mittel)

Ein Unternehmen bewertet seinen Reifegrad: Identität Stufe 4 (Ziel 4), Teams Stufe 2 (Ziel 3), SharePoint Stufe 2 (Ziel 4), Information Protection Stufe 1 (Ziel 3), Monitoring Stufe 3 (Ziel 4). Die Gewichte sind in dieser Reihenfolge 3, 2, 3, 3 und 2. Berechnen Sie die Prioritäten wie im Skript dieses Moduls, und legen Sie die Reihenfolge der Bearbeitung fest.

### Aufgabe 5 (Mittel)

Erstellen Sie ein einfaches Dreijahres-Kostenmodell für Governance in einem Unternehmen mit 800 Beschäftigten. Beschreiben Sie die Kostenblöcke, die Sie berücksichtigen, und die Annahmen, die Sie festhalten müssen. Nennen Sie keine konkreten Preise, sondern Parameter.

### Aufgabe 6 (Mittel)

Schreiben Sie ein PowerShell-Skript, das aus einer CSV-Datei mit den Spalten Abteilung, Beschaeftigte und Aktive den Adoptionsgrad je Abteilung berechnet, Abteilungen unter 50 Prozent markiert und Abteilungen mit weniger als fünf Beschäftigten zusammenfasst.

### Aufgabe 7 (Schwer)

Entwerfen Sie ein Wiederherstellungskonzept für drei Datenklassen (Finanzdaten, Projektdokumente, allgemeine Ablage) mit RPO, RTO, Schutzmechanismen (Papierkorb, Aufbewahrung, Sicherung, Konfigurationsexport), Verantwortlichen und einem Übungsplan. Berücksichtigen Sie die Grenzen der einzelnen Mechanismen.

### Aufgabe 8 (Schwer)

Erstellen Sie für eine mittelgroße Organisation eine 30-60-90-Tage-Roadmap mit mindestens zwölf Aufgaben, Verantwortlichen, Aufwand und Abhängigkeiten. Prüfen Sie sie gedanklich oder mit dem Skript dieses Moduls auf Reihenfolge und Überbuchung, und begründen Sie, welche Aufgaben Sie bewusst auf später verschieben.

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-06-nutzungsgrad.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-12-migration-bcdr/tests/modul-12.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Nennen Sie die vier Ebenen einer Ist-Analyse und geben Sie für jede ein Beispiel, wie Sie sie erheben würden. Warum ist die organisatorische Ebene besonders wichtig?
2. Erklären Sie die Begriffe RPO und RTO in eigenen Worten und geben Sie je ein Beispiel für zwei Datenklassen mit unterschiedlichen Anforderungen.
3. Welche Rolle spielen Champions bei der Einführung von Governance? Nennen Sie vier Bestandteile eines Champions-Programms.
4. Ein Unternehmen bewertet seinen Reifegrad: Identität Stufe 4 (Ziel 4), Teams Stufe 2 (Ziel 3), SharePoint Stufe 2 (Ziel 4), Information Protection Stufe 1 (Ziel 3), Monitoring Stufe 3 (Ziel 4). Die Gewichte sind in dieser Reihenfolge 3, 2, 3, 3 und 2. Berechnen Sie die Prioritäten wie im Skript dieses Moduls, und legen Sie die Reihenfolge der Bearbeitung fest.
5. Erstellen Sie ein einfaches Dreijahres-Kostenmodell für Governance in einem Unternehmen mit 800 Beschäftigten. Beschreiben Sie die Kostenblöcke, die Sie berücksichtigen, und die Annahmen, die Sie festhalten müssen. Nennen Sie keine konkreten Preise, sondern Parameter.
6. Entwerfen Sie ein Wiederherstellungskonzept für drei Datenklassen (Finanzdaten, Projektdokumente, allgemeine Ablage) mit RPO, RTO, Schutzmechanismen (Papierkorb, Aufbewahrung, Sicherung, Konfigurationsexport), Verantwortlichen und einem Übungsplan. Berücksichtigen Sie die Grenzen der einzelnen Mechanismen.
7. Erstellen Sie für eine mittelgroße Organisation eine 30-60-90-Tage-Roadmap mit mindestens zwölf Aufgaben, Verantwortlichen, Aufwand und Abhängigkeiten. Prüfen Sie sie gedanklich oder mit dem Skript dieses Moduls auf Reihenfolge und Überbuchung, und begründen Sie, welche Aufgaben Sie bewusst auf später verschieben.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Die Ebenen sind Bestand (Zählungen und Listen über Graph und Berichte), Konfiguration (Export und Vergleich mit einem Zielbild), Nutzung (Nutzungsberichte, Aktivität) und Organisation (Interviews zu Rollen, Prozessen und Zuständigkeiten). Die organisatorische Ebene ist besonders wichtig, weil Technik ohne Zuständigkeit nicht wirkt: Wenn niemand für eine Einstellung verantwortlich ist, wird sie nicht gepflegt, und Befunde bleiben liegen.

**Aufgabe 2**

Das RPO nennt, wie viel Datenverlust (als Zeitspanne bis zum Ereignis) akzeptabel ist, das RTO, wie lange die Wiederherstellung dauern darf. Beispiel: Finanzdaten brauchen ein kleines RPO und RTO (zum Beispiel wenige Stunden), weil Buchungen zeitkritisch sind und Verluste teuer; eine allgemeine Ablage verträgt ein größeres RPO und RTO (zum Beispiel ein bis zwei Tage). Die Zahlen sind Beispiele; verbindlich werden sie erst mit dem Fachbereich festgelegt.

**Aufgabe 3**

Champions sind Beschäftigte in den Fachbereichen, die Kollegen bei der Anwendung helfen und Rückmeldungen an die Zentrale tragen. Sie werden von Kollegen eher gehört als eine Zentrale und kennen die Arbeitsabläufe. Bestandteile: Auswahl von Freiwilligen, Schulung, regelmäßiger Austausch (zum Beispiel monatlich), ein kurzer Draht zur Zentrale und Anerkennung. Auch klare Anforderungen und ein Nachfolgeplan gehören dazu.

**Aufgabe 4**

Lücke und Priorität: Identität 0 Lücke, Priorität 0. Teams 1 Lücke mal Gewicht 2 gleich 2. SharePoint 2 Lücke mal Gewicht 3 gleich 6. Information Protection 2 Lücke mal Gewicht 3 gleich 6. Monitoring 1 Lücke mal Gewicht 2 gleich 2. Die Summe der Lücken zeigt, dass die größten Hebel in den Bereichen SharePoint und Information Protection liegen. Reihenfolge: SharePoint und Information Protection zuerst (Priorität 6, bei Gleichstand nach Risiko entscheiden, zum Beispiel Information Protection wegen der Wirkung auf Freigaben), danach Teams und Monitoring (Priorität 2), Identität zuletzt, da das Ziel erreicht ist.

**Aufgabe 5**

Kostenblöcke: Lizenzen (Basis und Zusatz für Sicherheit und Compliance), nutzungsabhängige Dienste (Speicher über Kontingent, Sicherung, Archiv), Werkzeuge, Betrieb (Personal, Dienstleister), Einführung (Schulung, Beratung, Projektzeit), Reserve. Annahmen: Zahl der Beschäftigten und Wachstum, Datenwachstum pro Jahr, Anteil archivierbarer Daten, Preise aus dem eigenen Vertrag mit Gültigkeitsdatum, Stundensätze, Einsparungen (wegfallende Lizenzen, geringerer Speicher, weniger Vorfälle), Aufbewahrungspflichten, die Löschen einschränken. Das Modell erhält pro Jahr Kosten und Nutzen und einen Verlauf über drei Jahre; Preise stehen als Parameter in einer Datei mit Datum.

**Aufgabe 6**

Ein Lösungsvorschlag:

```powershell
param([Parameter(Mandatory)][string]$Datei, [int]$Mindestgroesse = 5)
$z = Import-Csv -Path $Datei -Delimiter ";"
$gross = $z | Where-Object { [int]$_.Beschaeftigte -ge $Mindestgroesse }
$klein = $z | Where-Object { [int]$_.Beschaeftigte -lt $Mindestgroesse }
$ausgabe = foreach ($a in $gross) {
    $grad = [int]$a.Aktive / [int]$a.Beschaeftigte
    [pscustomobject]@{ Abteilung = $a.Abteilung; Grad = "{0:P0}" -f $grad; Markierung = if ($grad -lt 0.5) { "unter 50 Prozent" } else { "" } }
}
if ($klein) {
    $b = ($klein | Measure-Object Beschaeftigte -Sum).Sum
    $ak = ($klein | Measure-Object Aktive -Sum).Sum
    $grad = $ak / $b
    $ausgabe += [pscustomobject]@{ Abteilung = "(kleine Abteilungen zusammengefasst)"; Grad = "{0:P0}" -f $grad; Markierung = if ($grad -lt 0.5) { "unter 50 Prozent" } else { "" } }
}
$ausgabe | Format-Table -AutoSize
```

Das Skript teilt die Abteilungen nach der Mindestgröße, berechnet den Anteil der Aktiven, markiert Werte unter 50 Prozent und fasst kleine Abteilungen zu einer Zeile zusammen, damit Einzelpersonen nicht erkennbar werden. In einer produktiven Fassung sollte man außerdem Zeilen mit null Beschäftigten abfangen, um eine Division durch null zu vermeiden.

> **Als Datei:** [`loesungen-skripte/aufgabe-06-nutzungsgrad.ps1`](loesungen-skripte/aufgabe-06-nutzungsgrad.ps1) (offline getestet)
>
> **Achtung:** Gibt es genau **eine** große Abteilung und zusätzlich kleine, bricht das Skript beim Anhängen der Sammelzeile ab (`+=` auf ein einzelnes Objekt); mit `$ausgabe = @(foreach ...)` läuft es. Siehe README, Abschnitt „Hinweise“.

**Aufgabe 7**

Ein Beispiel: Finanzdaten: RPO 1 Stunde, RTO 4 Stunden; Schutz durch Papierkorb und Aufbewahrung, Microsoft 365 Backup mit Richtlinie für die betroffenen Websites und Postfächer, Beschriftung und Zugriffsbeschränkung; Verantwortlicher: Leitung Finanzen und Betrieb; Übung halbjährlich. Projektdokumente: RPO 1 Tag, RTO 1 Tag; Schutz durch Papierkorb (93 Tage), Versionen, Aufbewahrung, Sicherung für kritische Projekte; Übung jährlich. Allgemeine Ablage: RPO 1 Woche, RTO 3 Tage; Papierkorb und Standardschutz. Konfiguration: nächtlicher Export in ein Repository, Baselines, Notfallkonten. Grenzen: Papierkörbe und Aufbewahrung sind keine Sicherung; die Sicherung hält nach Dokumentation bis zu einem Jahr und gilt für Daten, nicht für Konfiguration; bei Entra gelöschte Benutzer brauchen besondere Behandlung; die Konfigurationsüberwachung speichert Momentaufnahmen nur sieben Tage. Übungsplan: je ein Szenario pro Quartal, Dauer messen und mit dem RTO vergleichen. Die genannten Zeiten sind Beispiele.

**Aufgabe 8**

Ein Beispiel (Auszug): Tage 1 bis 30: Ist-Analyse (Anna, 30 h), Gremium und Rollen (Ben, 16 h), Administratoren absichern (Cem, 12 h, nach Ist-Analyse-Teilergebnis), Protokollierung prüfen (Dilara, 6 h), Reifegrad bewerten (Anna, 8 h). Tage 31 bis 60: Namensund Metadatenstandard (Anna, 20 h, nach Gremium), Gruppenerstellung einschränken (Cem, 10 h, nach Standard), Pilot Bereitstellungsfabrik (Cem, 30 h), Beschriftungen im Pilot (Dilara, 24 h), Lebenszyklus in Simulation (Ben, 12 h, nach Besitzerbereinigung), Kommunikation und Champions (Elif, 24 h). Tage 61 bis 90: Kennzahlen und Berichte (Ben, 20 h), Export und Drift (Cem, 24 h), Runbooks (Dilara, 16 h), Wiederherstellungsübung (Cem, 12 h), erste Betriebsrunde (Ben, 6 h). Bewusst auf später verschoben werden zum Beispiel Information Barriers, Insider Risk und Records Management, weil sie hohen Aufwand und Abstimmung mit Recht und Betriebsrat erfordern; die Begründung gehört in das Dokument. Die Prüfung mit dem Skript deckt Konflikte auf, zum Beispiel wenn eine Person in einer Phase mehr Stunden trägt, als ihr zur Verfügung stehen.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 12, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

# Übung Modul 06: Information Protection und Data Governance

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

Information Protection verbindet Vertraulichkeitsbezeichnungen, DLP-Richtlinien und Aufbewahrung. Die Skripte prüfen, ob eine DLP-Regel IBAN-Muster in E-Mails erkennt und ob Aufbewahrungsrichtlinien aktiv sind. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-06.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Erklären Sie in eigenen Worten den Unterschied zwischen einem Sensitivity Label und einer Labelrichtlinie. Warum sieht ein Anwender ein angelegtes Label nicht, wenn es in keiner Richtlinie veröffentlicht ist?

### Aufgabe 2 (Leicht)

Nennen Sie die drei Teile einer DLP-Richtlinie und beschreiben Sie, warum eine neue Richtlinie immer im Testmodus beginnt.

### Aufgabe 3 (Leicht)

Welche der folgenden Aussagen zur Aufbewahrung ist richtig? (a) Die kürzeste Aufbewahrung gewinnt. (b) Aufbewahrung gewinnt gegen Löschung. (c) Das zuletzt angelegte Label gewinnt. Begründen Sie.

### Aufgabe 4 (Mittel)

Entwerfen Sie eine Labelstruktur für ein Unternehmen mit rund 500 Mitarbeitenden: vier Labels, je ein Tooltip mit Beispiel, ein Standardlabel und eine Aussage, wann Verschlüsselung sinnvoll ist.

### Aufgabe 5 (Mittel)

Schreiben Sie ein PowerShell-Skript, das eine DLP-Richtlinie für Exchange im Testmodus anlegt und eine Regel hinzufügt, die bei mindestens drei IBAN-Treffern den Besitzer benachrichtigt, ohne zu blockieren.

### Aufgabe 6 (Mittel)

Ein Mitarbeiter meldet, dass er eine als Record gekennzeichnete Vertragsdatei nicht mehr ändern kann. Beschreiben Sie, wie Sie den Fall bewerten, und nennen Sie zwei Möglichkeiten, wie Sie den Arbeitsablauf anpassen könnten.

### Aufgabe 7 (Schwer)

Schreiben Sie ein Skript, das alle Aufbewahrungsrichtlinien ausliest und diejenigen anzeigt, die nicht aktiviert oder nicht erfolgreich verteilt sind. Erläutern Sie die wichtigsten Zeilen.

### Aufgabe 8 (Schwer)

Eine Anwaltskanzlei will die Teams der Mandate A und B so trennen, dass sich die Anwälte nicht gegenseitig finden. Entwerfen Sie ein Konzept mit Informationsbarrieren (Segmente, Richtlinien, Anwendung), nennen Sie Voraussetzungen und beschreiben Sie zwei Risiken.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 4, 6, 8)

Diese Aufgaben haben keinen Code. Gehe für jede so vor:

1. Lies die Aufgabe in `aufgaben.md` und stelle die Zeit ein (Richtwert im Kopf der Datei: leicht 10 bis 15, mittel 20 bis 40, schwer 45 bis 90 Minuten).
2. Schreibe Stichworte, ohne in `loesungen.md` zu schauen.
3. Formuliere daraus die Antwort, bei Entwürfen (Rollen, Labelmodell, Lebenszyklus) als kurze Tabelle oder Liste.
4. Lies erst jetzt den Abschnitt zu der Aufgabe in `loesungen.md` und markiere Abweichungen. Bei Konzeptaufgaben zählt die Begründung mehr als die konkrete Wahl.
5. Notiere, was du ergänzen musst.

### Aufgabe 5: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-05-dlp-iban-mail.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-06-information-protection/tests/modul-06.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 7: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-07-aufbewahrung-nicht-aktiv.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-06-information-protection/tests/modul-06.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Erklären Sie in eigenen Worten den Unterschied zwischen einem Sensitivity Label und einer Labelrichtlinie. Warum sieht ein Anwender ein angelegtes Label nicht, wenn es in keiner Richtlinie veröffentlicht ist?
2. Nennen Sie die drei Teile einer DLP-Richtlinie und beschreiben Sie, warum eine neue Richtlinie immer im Testmodus beginnt.
3. Welche der folgenden Aussagen zur Aufbewahrung ist richtig? (a) Die kürzeste Aufbewahrung gewinnt. (b) Aufbewahrung gewinnt gegen Löschung. (c) Das zuletzt angelegte Label gewinnt. Begründen Sie.
4. Entwerfen Sie eine Labelstruktur für ein Unternehmen mit rund 500 Mitarbeitenden: vier Labels, je ein Tooltip mit Beispiel, ein Standardlabel und eine Aussage, wann Verschlüsselung sinnvoll ist.
5. Ein Mitarbeiter meldet, dass er eine als Record gekennzeichnete Vertragsdatei nicht mehr ändern kann. Beschreiben Sie, wie Sie den Fall bewerten, und nennen Sie zwei Möglichkeiten, wie Sie den Arbeitsablauf anpassen könnten.
6. Eine Anwaltskanzlei will die Teams der Mandate A und B so trennen, dass sich die Anwälte nicht gegenseitig finden. Entwerfen Sie ein Konzept mit Informationsbarrieren (Segmente, Richtlinien, Anwendung), nennen Sie Voraussetzungen und beschreiben Sie zwei Risiken.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Das Label ist die Definition der Einstufung (Name, Beschreibung, Schutzaktionen). Die Labelrichtlinie veröffentlicht Labels an Benutzergruppen und bestimmt das Verhalten (Pflicht, Standard, Begründung). Ein Label, das in keiner Richtlinie steht, wird niemandem angeboten und kann deshalb nicht manuell angewendet werden. Es ist, als würde man einen Stempel anfertigen und ihn dann im Schrank lassen.

**Aufgabe 2**

Die drei Teile sind Orte, Regeln (Bedingungen und Aktionen) und Modus. Der Testmodus verhindert, dass Fehlalarme den Betrieb stören. Im Testmodus lassen sich Treffer in Berichten und im Aktivitäts-Explorer auswerten, Schwellenwerte anpassen und Ausnahmen identifizieren. Die Aktivierung ist dann eine bewusste, dokumentierte Entscheidung.

**Aufgabe 3**

Richtig ist (b): Aufbewahrung gewinnt gegen Löschung. Die Aussage (a) ist falsch, denn bei der Aufbewahrung gilt die längste Frist. Die Aussage (c) ist falsch, denn es gibt keine Regel „zuletzt angelegt gewinnt“; maßgeblich sind die vier Prinzipien (Aufbewahrung vor Löschung, längste Aufbewahrung, explizit vor implizit, kürzeste Löschdauer).

**Aufgabe 4**

Ein möglicher Entwurf: Öffentlich (Tooltip: Speisekarte, Pressemitteilung), Intern (Standard, Tooltip: interne Mitteilungen, Protokolle), Vertraulich (Verträge, Preise, Personaldaten), Streng vertraulich (Vorstandsunterlagen, Fusionsprojekte). Intern ist das Standardlabel, damit keine Datei ohne Einstufung bleibt. Verschlüsselung ist ab Vertraulich sinnvoll, wenn der Empfängerkreis klar ist, und bei Streng vertraulich üblich. Dabei muss die Zusammenarbeit mit Externen geplant sein, denn verschlüsselte Dateien benötigen berechtigte Identitäten.

**Aufgabe 5**

Ein Lösungsvorschlag:

```powershell
Connect-IPPSSession
New-DlpCompliancePolicy -Name "DLP IBAN Mail" -ExchangeLocation All `
    -Mode TestWithNotifications
New-DlpComplianceRule -Name "IBAN ab drei Treffern" -Policy "DLP IBAN Mail" `
    -ContentContainsSensitiveInformation @{
        Name = "International Banking Account Number (IBAN)"; minCount = "3" } `
    -NotifyUser Owner
```

Die Richtlinie läuft im Testmodus, die Schwelle liegt bei drei Treffern, und es gibt keine Blockadeaktion. Der Besitzer erhält eine Benachrichtigung.

> **Als Datei:** [`loesungen-skripte/aufgabe-05-dlp-iban-mail.ps1`](loesungen-skripte/aufgabe-05-dlp-iban-mail.ps1) (offline getestet)

**Aufgabe 6**

Bewertung: Das Verhalten ist gewollt, wenn die Datei zu Recht als Record deklariert wurde. Zu prüfen ist, ob die Datei bereits abgeschlossen ist oder noch ein Entwurf war. Zwei Anpassungen: (1) Entwürfe liegen in einer Bibliothek ohne Record-Label, das Label wird erst bei Freigabe angewendet. (2) Für Änderungen nach Unterschrift wird eine neue Version als eigenes Dokument angelegt, das verweist auf das ursprüngliche. Eine dritte Variante wäre, das Label durch eine berechtigte Person entfernen zu lassen, wenn es sich nicht um einen regulatorischen Record handelt, und dies zu protokollieren.

**Aufgabe 7**

Ein möglicher Lösungsvorschlag:

```powershell
Connect-IPPSSession
Get-RetentionCompliancePolicy -DistributionDetail |
    Where-Object { -not $_.Enabled -or $_.DistributionStatus -ne 'Success' } |
    Select-Object Name, Enabled, DistributionStatus |
    Format-Table -AutoSize
```

Das Cmdlet liest alle Aufbewahrungsrichtlinien mit Verteilungsdetails. Der Filter zeigt Richtlinien, die entweder nicht aktiviert sind oder deren Verteilungsstatus nicht `Success` ist. Die Auswahl der Spalten und die tabellarische Ausgabe erleichtern die Weitergabe an den Betrieb.

> **Als Datei:** [`loesungen-skripte/aufgabe-07-aufbewahrung-nicht-aktiv.ps1`](loesungen-skripte/aufgabe-07-aufbewahrung-nicht-aktiv.ps1) (offline getestet)

**Aufgabe 8**

Konzept: Zwei Segmente (Mandat A und Mandat B) anhand eines Verzeichnisattributs, zum Beispiel einer Abteilung oder eines benutzerdefinierten Attributs. Zwei Richtlinien, je eine pro Richtung (A blockiert B, B blockiert A), zunächst inaktiv. Nach Prüfung der Zuordnung aktivieren und mit `Start-InformationBarrierPoliciesApplication` anwenden, den Status überwachen. Voraussetzungen: geeignete Lizenz und Administratorrolle, sauber gepflegte Attribute, Klärung der Wirkung auf die Personensuche in Teams. Risiken: (1) Falsche oder veraltete Attribute führen zu Fehlzuordnungen, deshalb gehört die Attributpflege in den Versetzungsprozess. (2) Die Barriere deckt nur die unterstützten Dienste ab; Kommunikation außerhalb (private Kanäle, externe Tools) bleibt ungeschützt und braucht organisatorische Regeln.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 06, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

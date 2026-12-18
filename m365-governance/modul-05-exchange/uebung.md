# Übung Modul 05: Exchange und Kommunikations-Governance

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

Exchange Online braucht Regeln für Weiterleitungen, gemeinsame Postfächer und Mailfluss. Die Skripte finden externe Weiterleitungen und gemeinsame Postfächer mit direkter Anmeldung. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-05.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Erklären Sie in eigenen Worten den Unterschied zwischen einer Verteilerliste, einer Microsoft-365-Gruppe und einem freigegebenen Postfach. Nennen Sie je ein Beispiel für den passenden Einsatz.

### Aufgabe 2 (Leicht)

Welche drei Berechtigungen kennt ein freigegebenes Postfach, und worin unterscheiden sich „Senden als“ und „Senden im Auftrag“? Warum sollte man Rechte an Gruppen statt an Personen vergeben?

### Aufgabe 3 (Leicht)

Nennen Sie vier Risiken, die ein unverwaltetes Exchange-System erzeugt, und ordnen Sie jedem eine Lerneinheit dieses Moduls zu, in der es behandelt wird.

### Aufgabe 4 (Mittel)

Eine Nachrichtenflussregel mit Priorität 5 hängt einen Haftungsausschluss an, eine zweite mit Priorität 2 blockiert Nachrichten mit dem Wort „VERTRAULICH“. In welcher Reihenfolge werden sie abgearbeitet, und was folgt daraus für eine Nachricht, die beides enthält? Wie ändern Sie das Verhalten, wenn der Ausschluss trotzdem angehängt werden soll?

### Aufgabe 5 (Mittel)

Schreiben Sie ein Skript, das alle Postfächer mit einer Weiterleitung an eine SMTP-Adresse außerhalb der eigenen Domänen ausgibt. Erklären Sie, warum die Eigenschaft am Postfach nicht alle Weiterleitungen erfasst.

### Aufgabe 6 (Mittel)

Entwerfen Sie ein Namenskonzept für Microsoft-365-Gruppen mit Präfix, Platzhaltern und gesperrten Wörtern. Welche Grenzen der Namensrichtlinie müssen Sie bei der Planung beachten?

### Aufgabe 7 (Schwer)

Schreiben Sie ein Skript, das für alle freigegebenen Postfächer die Berechtigten ermittelt, einzelne Personen von Gruppen unterscheidet und eine Liste der Postfächer ausgibt, bei denen Rechte direkt an Personen vergeben sind.

### Aufgabe 8 (Schwer)

Ein Benutzer meldet: „Mails von einem Kunden kommen seit gestern nicht mehr an.“ Beschreiben Sie in mindestens sechs Schritten Ihr Vorgehen vom ersten Gespräch bis zur dokumentierten Lösung. Nennen Sie die Werkzeuge, die Sie einsetzen, und mögliche Ursachen.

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-05-weiterleitungen-extern.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-05-exchange/tests/modul-05.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 7: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-07-gemeinsame-postfaecher-direkt.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-05-exchange/tests/modul-05.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Erklären Sie in eigenen Worten den Unterschied zwischen einer Verteilerliste, einer Microsoft-365-Gruppe und einem freigegebenen Postfach. Nennen Sie je ein Beispiel für den passenden Einsatz.
2. Welche drei Berechtigungen kennt ein freigegebenes Postfach, und worin unterscheiden sich „Senden als“ und „Senden im Auftrag“? Warum sollte man Rechte an Gruppen statt an Personen vergeben?
3. Nennen Sie vier Risiken, die ein unverwaltetes Exchange-System erzeugt, und ordnen Sie jedem eine Lerneinheit dieses Moduls zu, in der es behandelt wird.
4. Eine Nachrichtenflussregel mit Priorität 5 hängt einen Haftungsausschluss an, eine zweite mit Priorität 2 blockiert Nachrichten mit dem Wort „VERTRAULICH“. In welcher Reihenfolge werden sie abgearbeitet, und was folgt daraus für eine Nachricht, die beides enthält? Wie ändern Sie das Verhalten, wenn der Ausschluss trotzdem angehängt werden soll?
5. Entwerfen Sie ein Namenskonzept für Microsoft-365-Gruppen mit Präfix, Platzhaltern und gesperrten Wörtern. Welche Grenzen der Namensrichtlinie müssen Sie bei der Planung beachten?
6. Ein Benutzer meldet: „Mails von einem Kunden kommen seit gestern nicht mehr an.“ Beschreiben Sie in mindestens sechs Schritten Ihr Vorgehen vom ersten Gespräch bis zur dokumentierten Lösung. Nennen Sie die Werkzeuge, die Sie einsetzen, und mögliche Ursachen.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Eine Verteilerliste ist eine reine Adresse für mehrere Empfänger, etwa „alle-vertrieb“. Eine Microsoft-365-Gruppe ist ein Arbeitsbereich mit Postfach, Kalender, Dateispeicher und optional einem Team, etwa für ein Projekt. Ein freigegebenes Postfach ist ein Postfach ohne eigene Person für eine Funktion, etwa „info@“. Die Wahl richtet sich nach dem Zweck: nur Adresse, Zusammenarbeit oder gemeinsame Bearbeitung eingehender Anfragen.

**Aufgabe 2**

Die drei Berechtigungen sind Vollzugriff, Senden als und Senden im Auftrag. Bei „Senden als“ erscheint nur die Postfachadresse, bei „Senden im Auftrag“ wird die sendende Person mit genannt. Rechte an Gruppen erleichtern Wechsel, Überprüfung und Nachvollziehbarkeit, weil nur die Gruppenmitgliedschaft geändert wird.

**Aufgabe 3**

Mögliche Risiken: Weiterleitungen nach außen (5.1), Verteilerlisten mit offenen Absendern (5.2), Gruppen ohne Besitzer oder Ablauf (5.3), Regeln ohne Dokumentation (5.4), überfüllte oder unverwaltete freigegebene Postfächer (5.5), fehlende Aufbewahrung bei Austritt (5.6), nicht erkennbare externe Absender (5.7), nicht nachvollziehbare Zustellprobleme (5.8).

**Aufgabe 4**

Die Regel mit Priorität 2 wird zuerst abgearbeitet, denn niedrigere Zahlen haben Vorrang. Enthält die Nachricht das Wort, wird sie blockiert, und die zweite Regel sieht sie nicht mehr. Soll der Ausschluss trotzdem angehängt werden, tauscht man die Prioritäten, achtet darauf, dass die Blockregel nicht den Ausschluss braucht, oder baut den Ausschluss als Teil der Blockmeldung ein. Die Änderung wirkt erst nach einer Wartezeit von bis zu 30 Minuten (Ergänzung in 5.4).

**Aufgabe 5**

Ein Lösungsvorschlag:

```powershell
Connect-ExchangeOnline
$eigene = (Get-AcceptedDomain).DomainName | ForEach-Object { $_.ToString().ToLower() }
Get-Mailbox -ResultSize Unlimited | Where-Object { $_.ForwardingSmtpAddress } | ForEach-Object {
    $ziel = ($_.ForwardingSmtpAddress.ToString() -replace '^smtp:','').ToLower()
    $domain = $ziel.Split('@')[-1]
    if ($domain -notin $eigene) {
        [pscustomobject]@{ Postfach = $_.PrimarySmtpAddress; Ziel = $ziel }
    }
}
```

Das Skript sammelt die eigenen Domänen, filtert Postfächer mit Weiterleitung, entfernt das Präfix „smtp:“ und vergleicht die Zieldomäne. Die Eigenschaft erfasst nur vom Administrator gesetzte Weiterleitungen; Posteingangsregeln des Benutzers, die an externe Adressen weiterleiten, stehen in den Regeln des Postfachs und werden mit `Get-InboxRule` abgefragt.

> **Als Datei:** [`loesungen-skripte/aufgabe-05-weiterleitungen-extern.ps1`](loesungen-skripte/aufgabe-05-weiterleitungen-extern.ps1) (offline getestet)

**Aufgabe 6**

Ein Beispiel: Präfix „GRP“, Platzhalter für den Gruppennamen und die Abteilung, also „GRP_[GroupName]_[Department]“. Gesperrte Wörter: „CEO“, „Payroll“, „Gehalt“. Zu beachten sind die Gesamtlänge von 63 Zeichen, die exakte Wortübereinstimmung bei gesperrten Wörtern, die Ausnahme bestimmter Administratorrollen, die Lizenzanforderung und die Qualität der Attribute, die als Platzhalter dienen.

**Aufgabe 7**

Ein Lösungsvorschlag:

```powershell
Connect-ExchangeOnline
Get-Mailbox -RecipientTypeDetails SharedMailbox -ResultSize Unlimited | ForEach-Object {
    $pm = $_
    $personen = Get-MailboxPermission -Identity $pm.PrimarySmtpAddress |
        Where-Object { $_.User -notlike "NT AUTHORITY*" -and -not $_.IsInherited -and -not $_.Deny } |
        ForEach-Object {
            $r = Get-Recipient -Identity $_.User -ErrorAction SilentlyContinue
            if ($r -and $r.RecipientTypeDetails -in "UserMailbox","MailUser") { $_.User }
        }
    if ($personen) { [pscustomobject]@{ Postfach = $pm.PrimarySmtpAddress; DirektBerechtigt = ($personen -join "; ") } }
}
```

Das Skript ermittelt die Berechtigungen jedes freigegebenen Postfachs, schließt Systemkonten und geerbte Rechte aus und prüft über den Empfängertyp, ob ein Benutzer oder eine Gruppe berechtigt ist. Direkt berechtigte Personen werden aufgelistet und können in Gruppenrechte überführt werden.

> **Als Datei:** [`loesungen-skripte/aufgabe-07-gemeinsame-postfaecher-direkt.ps1`](loesungen-skripte/aufgabe-07-gemeinsame-postfaecher-direkt.ps1) (offline getestet)

**Aufgabe 8**

Ein möglicher Ablauf: (1) Fall präzisieren: Absender, Empfänger, Zeitpunkt, Fehlermeldung, ob einzelne oder alle Mails betroffen sind. (2) Junk-Ordner, Quarantäne und Regeln des Benutzers prüfen. (3) Nachrichtenablaufverfolgung nach Absenderadresse und Zeitraum durchführen. (4) Je nach Status die Details abfragen: wurde die Nachricht abgelehnt, von einer Transportregel verändert, gefiltert oder gar nicht empfangen? (5) Ursache beheben, zum Beispiel Ausnahme für einen Absender in der Filterung, Anpassung einer Regel oder Korrektur der Absenderdomäne beim Kunden (SPF, DMARC). (6) Lösung mit dem Benutzer testen, Fall im Ticket dokumentieren und, falls häufig, ein Runbook ergänzen. Mögliche Ursachen: Absenderdomäne neu auf einer Sperrliste, Kunde hat DMARC-Richtlinie verschärft, Regel blockiert wegen Schlüsselwort, Postfach des Empfängers voll, Dienststörung.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 05, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

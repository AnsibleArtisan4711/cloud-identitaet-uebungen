# Übung Modul 10: Provisioning, Standards und Lifecycle Automation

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

Provisioning legt neue Teams, Gruppen und Websites nach Vorgaben an. Die Skripte prüfen Gruppen-Aliase (Nickname) und Gruppen ohne aktiven Besitzer. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-10.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Beschreiben Sie die fünf Stufen einer Provisioning Factory in eigenen Worten, und nennen Sie je Stufe ein Risiko, das entsteht, wenn sie fehlt.

### Aufgabe 2 (Leicht)

Warum soll eine Gruppe mindestens zwei Besitzer haben? Welche Art von Konten sollte man als Besitzer nicht eintragen?

### Aufgabe 3 (Leicht)

Nennen Sie die vier Stufen vom Schreibschutz bis zum endgültigen Löschen eines Arbeitsbereichs und geben Sie an, welche davon umkehrbar sind und in welchem Zeitraum.

### Aufgabe 4 (Mittel)

Entwerfen Sie ein Drei-Stufen-Modell für Genehmigungen von Arbeitsbereichen. Legen Sie die Regeln für die Stufen fest und begründen Sie, warum die Stufe nicht von den Antragstellern selbst gewählt werden darf.

### Aufgabe 5 (Mittel)

Schreiben Sie eine PowerShell-Funktion, die einen Freitext in einen Mail-Nickname umwandelt (nur Kleinbuchstaben, Ziffern und Bindestriche, Umlaute ersetzt, maximal 40 Zeichen). Testen Sie sie mit mindestens drei schwierigen Eingaben.

### Aufgabe 6 (Mittel)

Erklären Sie anhand der Ablaufrichtlinie für Microsoft-365-Gruppen, warum man sie zunächst nur für ausgewählte Gruppen einschaltet. Welche Benachrichtigungen erhalten die Besitzer, und was passiert mit einer nicht verlängerten Gruppe?

### Aufgabe 7 (Schwer)

Erweitern Sie das Skript zur Prüfung des Metadatenstandards so, dass es zusätzlich Gruppen findet, die keinen Besitzer mit aktivem Konto haben, und eine Liste je Abteilung erzeugt, damit die Abteilungsleitung die Fälle bereinigen kann.

### Aufgabe 8 (Schwer)

Ein Skript zum Anlegen von Teams scheitert bei etwa jedem fünften Antrag mit dem Fehler 404 direkt nach dem Anlegen der Gruppe, an manchen Tagen zusätzlich mit 429. Analysieren Sie die Ursachen, und entwerfen Sie eine Lösung inklusive Protokollierung und Aufräumregel für halbfertige Gruppen.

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-05-nickname.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-10-provisioning/tests/modul-10.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 7: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-07-ohne-aktiven-besitzer.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-10-provisioning/tests/modul-10.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Beschreiben Sie die fünf Stufen einer Provisioning Factory in eigenen Worten, und nennen Sie je Stufe ein Risiko, das entsteht, wenn sie fehlt.
2. Warum soll eine Gruppe mindestens zwei Besitzer haben? Welche Art von Konten sollte man als Besitzer nicht eintragen?
3. Nennen Sie die vier Stufen vom Schreibschutz bis zum endgültigen Löschen eines Arbeitsbereichs und geben Sie an, welche davon umkehrbar sind und in welchem Zeitraum.
4. Entwerfen Sie ein Drei-Stufen-Modell für Genehmigungen von Arbeitsbereichen. Legen Sie die Regeln für die Stufen fest und begründen Sie, warum die Stufe nicht von den Antragstellern selbst gewählt werden darf.
5. Erklären Sie anhand der Ablaufrichtlinie für Microsoft-365-Gruppen, warum man sie zunächst nur für ausgewählte Gruppen einschaltet. Welche Benachrichtigungen erhalten die Besitzer, und was passiert mit einer nicht verlängerten Gruppe?
6. Ein Skript zum Anlegen von Teams scheitert bei etwa jedem fünften Antrag mit dem Fehler 404 direkt nach dem Anlegen der Gruppe, an manchen Tagen zusätzlich mit 429. Analysieren Sie die Ursachen, und entwerfen Sie eine Lösung inklusive Protokollierung und Aufräumregel für halbfertige Gruppen.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Die Stufen sind Antrag, Genehmigung, technische Anlage, Konfiguration nach Standard und Registrierung. Fehlt der Antrag, gibt es keine Pflichtangaben; fehlt die Genehmigung, entstehen riskante Arbeitsbereiche unkontrolliert; fehlt die automatische Anlage, entstehen Fehler und Wartezeiten; fehlt die Konfiguration, sind die Arbeitsbereiche uneinheitlich; fehlt die Registrierung, kennt später niemand den Bestand und der Lebenslauf lässt sich nicht steuern.

**Aufgabe 2**

Zwei Besitzer sichern ab, dass bei Ausscheiden oder Abwesenheit einer Person der Arbeitsbereich verwaltbar bleibt. Dienstkonten sind als Besitzer ungeeignet, weil sie keine verantwortliche Person sind, nicht auf Benachrichtigungen reagieren und das Konto selbst ein Angriffsziel ist.

**Aufgabe 3**

Schreibschutz (umkehrbar durch Administratoren), Archiv (umkehrbar durch Reaktivierung), vorläufiges Löschen (30 Tage lang wiederherstellbar, die Wiederherstellung kann bis zu ein bis zwei Tage dauern) und endgültiges Löschen (nicht umkehrbar). Ob Aufbewahrungspflichten das Löschen von Inhalten verhindern, ist gesondert zu prüfen.

**Aufgabe 4**

Ein Beispiel: Stufe 1 (automatisch): interner Arbeitsbereich, Pflichtangaben vollständig, keine Gäste, Vertraulichkeit „Intern“. Stufe 2 (Führungskraft): sehr großer interner Arbeitsbereich oder abweichende Vorlage. Stufe 3 (Führungskraft plus Datenschutz oder Informationssicherheit): Gäste, „Vertraulich“ oder „Streng vertraulich“, besondere Datenkategorien. Die Stufe darf nicht von den Antragstellern gewählt werden, weil sie ein Interesse an schneller Freigabe haben; sie ergibt sich aus den Angaben nach festen Regeln, die geprüft werden.

**Aufgabe 5**

Ein Lösungsvorschlag:

```powershell
function ConvertTo-Nickname {
    param([Parameter(Mandatory)][string]$Text, [int]$Max = 40)
    $t = $Text.ToLower()
    $t = $t -replace 'ä','ae' -replace 'ö','oe' -replace 'ü','ue' -replace 'ß','ss'
    $t = ($t -replace '[^a-z0-9]+','-').Trim('-')
    if ($t.Length -gt $Max) { $t = $t.Substring(0,$Max).TrimEnd('-') }
    if (-not $t) { throw "Kein gueltiges Zeichen im Text." }
    $t
}
ConvertTo-Nickname "Größe & Übung (2026)!"        # groesse-uebung-2026
ConvertTo-Nickname "   --Test--   "                 # test
ConvertTo-Nickname ("a" * 100)                      # 40 mal a
```

Die Funktion ersetzt Umlaute, wandelt alle anderen Zeichen in Bindestriche um, entfernt Randbindestriche, kürzt und meldet einen Fehler, wenn nichts übrig bleibt. Die drei Aufrufe prüfen Sonderzeichen, Randfälle und die Längenbegrenzung.

> **Als Datei:** [`loesungen-skripte/aufgabe-05-nickname.ps1`](loesungen-skripte/aufgabe-05-nickname.ps1) (offline getestet)

**Aufgabe 6**

Die Richtlinie kennt keinen Testmodus und wirkt auf alle erfassten Gruppen; eine zu kurze Dauer oder fehlende Besitzer führen zu Löschungen. Mit ausgewählten Gruppen (bis zu 500) beobachtet man Wirkung und Benachrichtigungen ohne großes Risiko. Besitzer erhalten Meldungen 30, 15 und 1 Tag vor dem Ablauf, soweit die Gruppe nicht wegen Aktivität automatisch verlängert wird. Eine nicht verlängerte Gruppe wird einen Tag nach dem Ablaufdatum gelöscht und ist danach 30 Tage lang wiederherstellbar.

**Aufgabe 7**

Ein Lösungsvorschlag:

```powershell
Connect-MgGraph -Scopes "Group.Read.All","User.Read.All" -NoWelcome
$gruppen = Get-MgGroup -Filter "groupTypes/any(c:c eq 'Unified')" -All -Property Id,DisplayName
$befunde = foreach ($g in $gruppen) {
    $aktiv = @(Get-MgGroupOwner -GroupId $g.Id | ForEach-Object {
        $u = Get-MgUser -UserId $_.Id -Property AccountEnabled,Department -ErrorAction SilentlyContinue
        if ($u -and $u.AccountEnabled) { $u }
    })
    if ($aktiv.Count -eq 0) {
        $abt = "unbekannt"
        $m = @(Get-MgGroupMember -GroupId $g.Id -Top 1)
        if ($m) {
            $mu = Get-MgUser -UserId $m[0].Id -Property Department -ErrorAction SilentlyContinue
            if ($mu.Department) { $abt = $mu.Department }
        }
        [pscustomobject]@{ Abteilung = $abt; Gruppe = $g.DisplayName; Id = $g.Id }
    }
}
$befunde | Group-Object Abteilung | ForEach-Object {
    $_.Group | Export-Csv -Path (".\ohne-aktiven-besitzer-{0}.csv" -f $_.Name) -NoTypeInformation -Encoding UTF8
}
```

Das Skript prüft für jede Gruppe, ob mindestens ein Besitzer ein aktives Konto hat. Für Gruppen ohne aktiven Besitzer schätzt es die Abteilung aus dem ersten Mitglied und erzeugt je Abteilung eine Datei. Die Abteilungsermittlung über das erste Mitglied ist eine Näherung; besser ist die Abteilung im Bestandsverzeichnis. Dateinamen mit Sonderzeichen in Abteilungsnamen sollten bereinigt werden.

> **Als Datei:** [`loesungen-skripte/aufgabe-07-ohne-aktiven-besitzer.ps1`](loesungen-skripte/aufgabe-07-ohne-aktiven-besitzer.ps1) (offline getestet)

**Aufgabe 8**

Das 404 direkt nach dem Anlegen ist die Replikationsverzögerung: Das Team wird zu früh erzeugt. Die Dokumentation empfiehlt bis zu drei Wiederholungen im Abstand von zehn Sekunden und bei weiterem Misserfolg eine Wartezeit von mindestens 15 Minuten. Das 429 ist Drosselung durch zu viele Anfragen, besonders bei Stapelläufen; die Lösung ist, die Wartezeit aus dem Header zu beachten, Anfragen zu bündeln und Läufe zu verteilen. Die Lösung: eine Wiederholungsfunktion mit Unterscheidung nach Statuscode (siehe Beispiel in 10.8), eine Pause zwischen Anträgen, ein Protokoll je Antrag mit Gruppen-ID und Fehler, und eine Aufräumregel: Gruppen ohne Team, die älter als eine Stunde sind und deren Antrag als fehlgeschlagen gilt, werden gemeldet und nach Prüfung gelöscht oder fortgesetzt. Automatisches Löschen sollte nur für selbst angelegte, noch leere Gruppen erfolgen.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 10, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

# Übung Modul 08: Security Governance und Secure-by-Design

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

Security-Governance umfasst Richtlinien für den bedingten Zugriff, Ausnahmegruppen und Berichtsmodus. Die Skripte prüfen Richtlinien im Berichtsmodus und Ausnahmegruppen. Die Übung führt durch die acht Aufgaben des Moduls.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Mock** | simuliertes Cmdlet, das feste Testdaten liefert |
| **Fixture** | Testdatei mit einem erfundenen Tenant (`tools/fixtures`) |
| **Modultest** | Datei `tests/modul-08.tests.ps1`, die die Skripte prüft |

## Material

Aufgaben: `aufgaben.md`; Lösungen: `loesungen.md`; Skripte: `skripte/`; mögliche Lösungsskripte: `loesungen-skripte/`.

## Aufgabe

### Aufgabe 1 (Leicht)

Was misst der Secure Score, und warum ist ein Verlauf aussagekräftiger als ein einzelner Wert?

### Aufgabe 2 (Leicht)

Nennen Sie fünf Richtlinien einer Conditional-Access-Baseline und erklären Sie, warum Notfallkonten ausgenommen werden.

### Aufgabe 3 (Leicht)

Erklären Sie den Unterschied zwischen MFA und phishing-resistenter MFA. Welche der Verfahren SMS, Authenticator-Push, FIDO2-Schlüssel gehören zur zweiten Gruppe?

### Aufgabe 4 (Mittel)

Schreiben Sie ein Skript, das alle Conditional-Access-Richtlinien mit Name und Zustand auflistet und diejenigen hervorhebt, die im Berichtsmodus sind.

### Aufgabe 5 (Mittel)

Entwerfen Sie eine Konformitätsrichtlinie für Smartphones (Anforderungen, Karenzfrist, Aktionen bei Nichtkonformität) und begründen Sie jede Anforderung kurz.

### Aufgabe 6 (Mittel)

Beschreiben Sie in fünf Schritten einen Ausnahmeprozess für eine Messgerätekonto, das keine MFA kann. Welche kompensierenden Maßnahmen schlagen Sie vor?

### Aufgabe 7 (Schwer)

Schreiben Sie ein Skript, das Mitglieder aller Ausnahmegruppen (Namen beginnen mit SEC-EXC-) ausliest und Konten meldet, die in mehr als zwei Ausnahmegruppen sind.

### Aufgabe 8 (Schwer)

Ein Vertriebsmitarbeiter kann sich nicht mehr in Teams anmelden. Beschreiben Sie das Vorgehen mit den Anmeldeprotokollen, nennen Sie vier mögliche Ursachen und wie Sie jeweils entscheiden, ob eine Ausnahme angemessen ist.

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

### Wissens- und Konzeptaufgaben (Aufgaben 1, 2, 3, 5, 6, 8)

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
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-04-ca-berichtsmodus.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-08-security/tests/modul-08.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Aufgabe 7: Skript schreiben und testen

1. Lies die Aufgabe in `aufgaben.md`.
2. Öffne das Ausgangsskript im Ordner `skripte/`, falls die Aufgabe eines nennt.
3. Schreibe deine Lösung als eigene Datei.
4. Starte den Modultest (Befehl unten).
5. Vergleiche mit der möglichen Lösung. Die mögliche Lösung liegt unter `loesungen-skripte/aufgabe-07-ausnahmegruppen.ps1`; schau sie erst an, wenn du eine eigene Lösung hast.

```bash
pwsh -NoProfile -File modul-08-security/tests/modul-08.tests.ps1
```

*[nicht ausgeführt]* PowerShell ist im Container nicht verfügbar; der Testlauf wurde nicht ausgeführt.

### Abschluss

Trage in einer Liste ein, welche Aufgaben du ohne Blick in die Lösung geschafft hast. Wiederhole die Aufgaben, bei denen deine Lösung vom Muster abweicht.

## Hinweise

- Die Admin-Center-Schritte sind hier nicht beschrieben: Die Übung arbeitet offline, und Menüpfade wurden nicht gegen einen Tenant geprüft.
- Die Tests prüfen die Logik der Skripte, nicht das echte Microsoft Graph.
- Gegen einen echten Tenant keine schreibenden Berechtigungen verwenden, solange du nicht sicher bist.

## Kontrollfragen

1. Was misst der Secure Score, und warum ist ein Verlauf aussagekräftiger als ein einzelner Wert?
2. Nennen Sie fünf Richtlinien einer Conditional-Access-Baseline und erklären Sie, warum Notfallkonten ausgenommen werden.
3. Erklären Sie den Unterschied zwischen MFA und phishing-resistenter MFA. Welche der Verfahren SMS, Authenticator-Push, FIDO2-Schlüssel gehören zur zweiten Gruppe?
4. Entwerfen Sie eine Konformitätsrichtlinie für Smartphones (Anforderungen, Karenzfrist, Aktionen bei Nichtkonformität) und begründen Sie jede Anforderung kurz.
5. Beschreiben Sie in fünf Schritten einen Ausnahmeprozess für eine Messgerätekonto, das keine MFA kann. Welche kompensierenden Maßnahmen schlagen Sie vor?
6. Ein Vertriebsmitarbeiter kann sich nicht mehr in Teams anmelden. Beschreiben Sie das Vorgehen mit den Anmeldeprotokollen, nennen Sie vier mögliche Ursachen und wie Sie jeweils entscheiden, ob eine Ausnahme angemessen ist.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 1**

Der Secure Score misst den Anteil umgesetzter Sicherheitsmaßnahmen an den möglichen Maßnahmen als Prozentwert. Ein Verlauf zeigt die Wirkung von Maßnahmen und macht Veränderungen sichtbar, die durch neue Maßnahmen von Microsoft entstehen. Ein Einzelwert ohne Vergleich sagt wenig über Fortschritt oder Rückschritt.

**Aufgabe 2**

Beispiele: MFA für Administratoren, MFA für alle Benutzer, Legacy-Authentifizierung blockieren, MFA bei Anmelderisiko, konformes Gerät für sensible Anwendungen, Registrierung der Sicherheitsinformationen schützen. Notfallkonten werden ausgenommen, damit bei einer Fehlkonfiguration oder einem Ausfall des zweiten Faktors immer noch ein Administratorzugang bleibt. Ihre Nutzung wird dafür besonders überwacht.

**Aufgabe 3**

MFA verlangt mindestens zwei Faktoren; phishing-resistente MFA bindet die Anmeldung zusätzlich kryptografisch an die echte Seite, sodass gefälschte Seiten keine nutzbaren Antworten erhalten. Zur zweiten Gruppe gehört der FIDO2-Schlüssel. SMS und Push-Bestätigung sind nicht phishing-resistent.

**Aufgabe 4**

Ein Lösungsvorschlag:

```powershell
Connect-MgGraph -Scopes "Policy.Read.All" -NoWelcome
Get-MgIdentityConditionalAccessPolicy -All |
  Select-Object DisplayName, State,
    @{n='NurBericht'; e={ $_.State -eq 'enabledForReportingButNotEnforced' }} |
  Sort-Object NurBericht -Descending | Format-Table -AutoSize
```

Das Skript liest alle Richtlinien, berechnet eine Spalte für den Berichtsmodus und sortiert Richtlinien im Berichtsmodus nach oben.

> **Als Datei:** [`loesungen-skripte/aufgabe-04-ca-berichtsmodus.ps1`](loesungen-skripte/aufgabe-04-ca-berichtsmodus.ps1) (offline getestet)

**Aufgabe 5**

Beispiel: Geräte-PIN mit Mindestlänge (Schutz vor Fremdzugriff), Gerätespeicher verschlüsselt (Schutz bei Verlust), keine Jailbreak- oder Root-Erkennung (Integrität), Mindestversion des Betriebssystems (Sicherheitsupdates). Karenzfrist 24 Stunden, danach Markierung als nicht konform und E-Mail an den Benutzer, nach sieben Tagen Zugriffssperre über bedingten Zugriff. Wichtig ist die Zuweisung an eine Pilotgruppe vor dem breiten Einsatz.

**Aufgabe 6**

Schritte: (1) Antrag mit Gerät, Zweck, Dauer. (2) Risikobewertung (Konto mit Kennwort ohne MFA). (3) Genehmigung durch die Fachbereichsleitung und Security. (4) Umsetzung über Ausnahmegruppe mit Ablaufdatum. (5) Überprüfung vor Ablauf. Kompensierend: Zugriff nur von der festen IP-Adresse des Labors, minimale Rechte (nur eine Anwendung), erhöhte Überwachung der Anmeldungen, langes zufälliges Kennwort im Tresor, Austausch des Geräts im Plan.

**Aufgabe 7**

Ein Lösungsvorschlag:

```powershell
Connect-MgGraph -Scopes "Group.Read.All","User.Read.All" -NoWelcome
$gruppen = Get-MgGroup -Filter "startswith(displayName,'SEC-EXC-')" -All
$zeilen = foreach ($g in $gruppen) {
  Get-MgGroupMember -GroupId $g.Id -All | ForEach-Object {
    [pscustomobject]@{ Gruppe = $g.DisplayName; Id = $_.Id }
  }
}
$zeilen | Group-Object Id | Where-Object Count -gt 2 |
  ForEach-Object { [pscustomobject]@{ Id = $_.Name; Gruppen = ($_.Group.Gruppe -join ', ') } }
```

Das Skript sammelt alle Mitgliedschaften, gruppiert nach Konto-ID und zeigt Konten mit mehr als zwei Gruppen samt Gruppennamen.

> **Als Datei:** [`loesungen-skripte/aufgabe-07-ausnahmegruppen.ps1`](loesungen-skripte/aufgabe-07-ausnahmegruppen.ps1) (offline getestet)

**Aufgabe 8**

Vorgehen: Zeitpunkt und Anwendung erfragen, Anmeldungen der betroffenen Person im Protokoll suchen, Ergebnis jeder angewendeten Richtlinie lesen, Ursache zuordnen, einzeln beheben und testen. Mögliche Ursachen: (1) Kein registrierter zweiter Faktor, Lösung durch kontrollierte Registrierung mit Temporary Access Pass, keine Ausnahme. (2) Gerät nicht konform, Lösung durch Behebung (Update, Verschlüsselung), keine Ausnahme, höchstens kurze Karenz. (3) Zugriff aus gesperrtem Land auf Dienstreise, Lösung durch befristete, genehmigte Standortausnahme. (4) Altes Mail-Programm mit Altprotokoll, Lösung durch Umstellung auf moderne Anwendung, keine Dauerausnahme. Eine Ausnahme ist angemessen, wenn kein anderer Weg besteht, das Risiko bewertet ist, kompensierende Maßnahmen gelten und eine Frist gesetzt wird.

</details>

## Erweiterungen

- Erweitere ein Skript um einen weiteren Prüfpunkt und schreibe dazu einen Testfall in `tests/`.
- Beschreibe, wie du das Skript gegen einen Testtenant mit nur lesenden Berechtigungen ausführen würdest.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 08, Übungsaufgaben und Lösungen.
- Aufgaben und Lösungen dieses Moduls (`aufgaben.md`, `loesungen.md`).

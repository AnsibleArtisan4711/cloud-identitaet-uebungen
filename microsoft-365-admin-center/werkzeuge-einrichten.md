# Werkzeuge einrichten

Einmal vor Modul 1 erledigen. Änderungen **nur im Testtenant**. In den Beispielen steht `kranich-test` für den Namen deines Testtenants: ersetze ihn.

## 1. Testdaten

| Was | Wert in den Beispielen | Erstmals gebraucht |
|---|---|---|
| Admin-Konto | `admin@kranich-test.onmicrosoft.com` | Modul 1 |
| Testkonto 1 | `test-user01@kranich-test.onmicrosoft.com` | Modul 2 (wird dort angelegt) |
| Testkonto 2 | `test-user02@kranich-test.onmicrosoft.com` | Modul 3 oder 9 |
| Sicherheitsgruppe | `test-gruppe01` | Modul 2 |
| Freigegebenes Postfach | `test-info` | Modul 4 |
| Site | `test-site01` | Modul 5 |
| Team | `test-team01` | Modul 6 und 9 |
| Posteingangsregel | `test-regel` | Modul 9 |

Zu Beginn jeder PowerShell-Sitzung:

```powershell
$admin = "admin@kranich-test.onmicrosoft.com"
$u1    = "test-user01@kranich-test.onmicrosoft.com"
$u2    = "test-user02@kranich-test.onmicrosoft.com"
```

## 2. PowerShell-Module

Installation für den eigenen Benutzer:

```powershell
Install-Module -Name Microsoft.Graph -Scope CurrentUser
Install-Module -Name ExchangeOnlineManagement -Scope CurrentUser
Install-Module -Name Microsoft.Online.SharePoint.PowerShell -Scope CurrentUser
Install-Module -Name MicrosoftTeams -Scope CurrentUser
```

Für `Get-MessageTraceV2` braucht das Exchange-Modul mindestens Version 3.7.0:

```powershell
Get-Module -ListAvailable ExchangeOnlineManagement | Select-Object Name, Version
```

Das SharePoint-Modul wird in PowerShell 7 so geladen:

```powershell
Import-Module Microsoft.Online.SharePoint.PowerShell -UseWindowsPowerShell
```

## 3. Verbinden und trennen

Verbinde dich nur mit dem, was die Übung braucht:

```powershell
Connect-MgGraph -Scopes "User.Read.All"      # Berechtigungen stehen in der Übung
Connect-ExchangeOnline                        # Module 4, 7, 9
Connect-SPOService -Url https://kranich-test-admin.sharepoint.com   # Modul 5
Connect-MicrosoftTeams                        # Modul 6
```

Kontrolle für Graph: `Get-MgContext` zeigt Konto, Tenant und Berechtigungen. **Prüfe vor jeder Änderung, dass du im Testtenant bist.**

Am Ende jeder Sitzung:

```powershell
Disconnect-MgGraph
Disconnect-ExchangeOnline -Confirm:$false
Disconnect-SPOService
Disconnect-MicrosoftTeams
```

> **Achtung:** `Connect-MgGraph` fragt nach Zustimmung zu den angeforderten Berechtigungen. Stimme nicht „im Namen der Organisation“ zu, wenn du das nicht bewusst willst.

## 4. Rollen

Zum Ansehen genügt oft **Global Reader**, für Berichte und Anmeldeprotokolle **Reports Reader**. Änderungen im Testtenant machst du mit dem Testadministrator. Passwörter werden nie in Dateien oder Skripten gespeichert.

## 5. Aufräumen nach dem Kurs

1. Regel `test-regel` löschen.
2. `test-team01`, `test-site01`, `test-info`, `test-gruppe01` entfernen.
3. `test-user01` und `test-user02` löschen, Lizenzen kontrollieren.
4. Heruntergeladene CSV-Dateien löschen.
5. Testzugang rechtzeitig kündigen, falls er kostenpflichtig werden kann.

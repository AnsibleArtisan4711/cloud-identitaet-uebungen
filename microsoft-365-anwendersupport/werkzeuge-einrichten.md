# Werkzeuge einrichten

Einmal vor Modul 1 erledigen. Nur im **Testtenant**. In den Beispielen steht `kranich-test` für den Namen deines Testtenants: ersetze ihn.

## 1. Testdaten festlegen

| Was | Wert in den Beispielen |
|---|---|
| Admin-Konto | `admin@kranich-test.onmicrosoft.com` |
| Support-Konto | `support1@kranich-test.onmicrosoft.com` |
| Testbenutzerin | `anna.test@kranich-test.onmicrosoft.com` |
| Testbenutzer | `bernd.test@kranich-test.onmicrosoft.com` |
| Freigegebenes Testpostfach | `info@kranich-test.onmicrosoft.com` (in den Fällen `info@kranich.example`) |
| Test-PC | Windows-11-VM `CL01` |

Zu Beginn jeder PowerShell-Sitzung:

```powershell
$anna    = "anna.test@kranich-test.onmicrosoft.com"
$bernd   = "bernd.test@kranich-test.onmicrosoft.com"
$support = "support1@kranich-test.onmicrosoft.com"
$info    = "info@kranich-test.onmicrosoft.com"
```

## 2. Oberflächen, die du brauchst

| Oberfläche | Adresse | Wofür |
|---|---|---|
| Microsoft 365 Admin Center | `https://admin.microsoft.com` | Benutzer, Lizenzen, Kennwort, Dienststatus |
| Exchange Admin Center | über **Admin centers > Exchange** | Postfächer und Postfachrechte |
| Outlook im Web | `https://outlook.office.com` | Gegenprobe |
| OneDrive im Web | über den App-Launcher | Dateien, Papierkorb, Versionen |

Die Menünamen in diesem Kurs sind englisch. Bei deutscher Anzeigesprache heißen sie anders; stelle im Testtenant für die Übungen am besten auf Englisch.

## 3. PowerShell-Module

Zwei Microsoft-Module genügen. Installation für den eigenen Benutzer:

```powershell
Install-Module -Name Microsoft.Graph -Scope CurrentUser
Install-Module -Name ExchangeOnlineManagement -Scope CurrentUser
```

Verbinden:

```powershell
Connect-MgGraph -Scopes "User.ReadWrite.All","Organization.Read.All"
Connect-ExchangeOnline
```

Kontrolle: `Get-MgContext` zeigt das angemeldete Konto und die erteilten Berechtigungen, `Get-EXOMailbox -ResultSize 5` listet Postfächer.

Trennen am Ende jeder Sitzung:

```powershell
Disconnect-MgGraph
Disconnect-ExchangeOnline -Confirm:$false
```

> **Achtung:** `Connect-MgGraph` fragt nach Zustimmung zu den angeforderten Berechtigungen. Erteile die Zustimmung nicht „im Namen der Organisation“, wenn du das nicht bewusst willst. Fordere nur an, was die Übung braucht.

## 4. Rollen für support1

`support1` bekommt nur, was die Übung braucht, nie die globale Administratorrolle.

1. Admin Center: **Users > Active users**, `support1` wählen.
2. Beim Konto die Rollenverwaltung öffnen (**Manage roles**).
3. **Helpdesk administrator** auswählen und speichern.
4. Kontrolle: Als `support1` anmelden (privates Browserfenster) und prüfen, welche Menüs sichtbar sind. Notiere, was fehlt.

Für Postfachrechte (Modul 4) und Lizenzzuweisung (Modul 2) reicht diese Rolle voraussichtlich nicht. Führe diese Schritte als Administrator des Testtenants aus oder beschreibe den Antrag an den 2nd Level.

## 5. Nach dem Kurs

1. Alle Testrechte auf `info@…` entfernen, Testregeln löschen.
2. Rollen von `support1` zurücknehmen.
3. PowerShell-Sitzungen trennen.

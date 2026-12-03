# Werkzeuge einrichten

Einmal vor Modul 1 erledigen. Nur im **Testtenant**. Überall in diesem Kurs steht `kranich-test` für den Namen deines Testtenants: ersetze ihn.

## 1. Testdaten festlegen

| Was | Wert in den Beispielen |
|---|---|
| Admin Center | `https://kranich-test-admin.sharepoint.com` |
| Übungs-Teamsite | `https://kranich-test.sharepoint.com/sites/prj-angebote` |
| Übungs-Kommunikationssite | `https://kranich-test.sharepoint.com/sites/richtlinien` |
| Hub-Site | `https://kranich-test.sharepoint.com/sites/intranet` |
| Admin-Konto | `admin@kranich-test.onmicrosoft.com` |
| Testkonten | `anna.test@…`, `bernd.test@…` |

Lege in PowerShell zu Beginn jeder Sitzung diese Variablen an:

```powershell
$admin = "https://kranich-test-admin.sharepoint.com"
$site  = "https://kranich-test.sharepoint.com/sites/prj-angebote"
$ich   = "admin@kranich-test.onmicrosoft.com"
$anna  = "anna.test@kranich-test.onmicrosoft.com"
$bernd = "bernd.test@kranich-test.onmicrosoft.com"
```

## 2. Zwei Module, zwei Aufgaben

| Modul | Herkunft | Wofür | PowerShell |
|---|---|---|---|
| SharePoint Online Management Shell | Microsoft | Sites, Freigabestufen, Gruppen, Speicher, gelöschte Sites | Windows PowerShell 5.1 (in PowerShell 7 nur mit `-UseWindowsPowerShell`) |
| PnP PowerShell | Community-Projekt, nicht Teil des Microsoft-Supports | Inhalte in einer Site: Bibliotheken, Spalten, Ordnerrechte, Versionen, Papierkorb | 7.4.0 oder neuer |

## 3. SharePoint Online Management Shell

1. PowerShell öffnen.
2. Prüfen, ob das Modul schon da ist:

   ```powershell
   Get-Module -Name Microsoft.Online.SharePoint.PowerShell -ListAvailable | Select-Object Name, Version
   ```

3. Falls nicht, für den eigenen Benutzer installieren:

   ```powershell
   Install-Module -Name Microsoft.Online.SharePoint.PowerShell -Scope CurrentUser
   ```

4. Nur in PowerShell 7:

   ```powershell
   Import-Module Microsoft.Online.SharePoint.PowerShell -UseWindowsPowerShell
   ```

5. Verbinden. Ohne `-Credential`, damit der Anmeldedialog mit MFA erscheint:

   ```powershell
   Connect-SPOService -Url $admin
   ```

6. Kontrolle: `Get-SPOSite -Limit 5` listet Sites. Trennen mit `Disconnect-SPOService`.

## 4. PnP PowerShell

Seit September 2024 braucht PnP PowerShell eine **eigene App-Registrierung** im Tenant. Das ist ein Eingriff in den Tenant: nur im Testtenant durchführen, und die angezeigten Berechtigungen vor der Zustimmung lesen.

1. PowerShell 7 öffnen (`$PSVersionTable.PSVersion` zeigt die Version).
2. Installieren:

   ```powershell
   Install-Module PnP.PowerShell -Scope CurrentUser
   ```

3. App registrieren (benötigt passende Administratorrechte für Registrierung und Zustimmung):

   ```powershell
   Register-PnPEntraIDAppForInteractiveLogin -ApplicationName "PnP-Uebung" -Tenant "kranich-test.onmicrosoft.com"
   ```

4. Die ausgegebene Client-ID notieren und verbinden:

   ```powershell
   $clientId = "<deine Client-ID>"
   Connect-PnPOnline -Url $site -Interactive -ClientId $clientId
   ```

5. Kontrolle: `Get-PnPList` listet die Listen und Bibliotheken der Site (die Site entsteht in Modul 2; bis dahin eine vorhandene Test-Site verwenden).

Nach dem Kurs: die App-Registrierung im Entra Admin Center wieder entfernen.

## 5. Oberfläche

Menünamen stehen in den Anleitungen auf **Englisch**, wie in der Dokumentation. Bei deutscher Anzeige heißen sie sinngemäß. Für nachvollziehbare Übungen kannst du die Anzeigesprache des Testkontos auf Englisch stellen.

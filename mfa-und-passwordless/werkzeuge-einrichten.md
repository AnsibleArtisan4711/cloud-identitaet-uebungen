# Werkzeuge einrichten

Einmal vor Modul 1 erledigen. Nur im **Testtenant**. In den Beispielen steht `kranich-test` für den Namen deines Testtenants: ersetze ihn.

## 1. Zuerst: dich nicht aussperren

Änderungen an Anmeldemethoden können den Zugang zum Tenant versperren.

1. Mindestens **zwei** Administratorkonten bereithalten, jedes mit eigener, geprüfter Methode.
2. Vor jeder Richtlinienänderung ein zweites, bereits angemeldetes Admin-Fenster offen lassen.
3. Richtlinien immer nur auf eine **Testgruppe** richten, nie auf alle Benutzer.
4. Ausgangszustand notieren, bevor du etwas änderst.

## 2. Testdaten

| Was | Wert |
|---|---|
| Testbenutzer | `anna.test@kranich-test.onmicrosoft.com`, `bernd.test@kranich-test.onmicrosoft.com` |
| Support-Konto | `support1@kranich-test.onmicrosoft.com` |
| Testgruppe | `MFA-Pilot` mit anna.test und bernd.test |

```powershell
$anna  = "anna.test@kranich-test.onmicrosoft.com"
$bernd = "bernd.test@kranich-test.onmicrosoft.com"
```

Testgruppe anlegen: Entra Admin Center, **Entra ID > Groups > All groups > New group**, Typ **Security**, Name `MFA-Pilot`, Mitglieder wählen, **Create**.

## 3. Oberflächen

| Oberfläche | Adresse |
|---|---|
| Entra Admin Center | `https://entra.microsoft.com` |
| Eigene Anmeldeinformationen (Security info) | `https://mysignins.microsoft.com/security-info` |

Private Browserfenster verhindern, dass Admin- und Testsitzung sich vermischen.

## 4. Microsoft Graph PowerShell

```powershell
Install-Module -Name Microsoft.Graph -Scope CurrentUser
Connect-MgGraph -Scopes "UserAuthenticationMethod.Read.All"
Get-MgContext
```

Für Änderungen sind weitere Berechtigungen nötig; sie stehen beim jeweiligen Befehl. Am Ende: `Disconnect-MgGraph`.

## 5. Nach dem Kurs

1. Testmethoden der Testkonten entfernen, auch Passkeys und die App-Einträge am Telefon.
2. Geänderte Richtlinien auf den notierten Ausgangszustand zurückstellen.
3. Testgruppe löschen, Rollen zurücknehmen.

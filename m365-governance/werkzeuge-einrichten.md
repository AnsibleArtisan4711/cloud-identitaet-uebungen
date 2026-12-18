# Werkzeuge einrichten (M365 Governance)

*Erstellt am 18.12.2026. Die PowerShell-Skripte dieser Übungen wurden im Cloud-Container **nicht** ausgeführt (PowerShell 7 war dort nicht verfügbar).*

## Was du brauchst

| Was | Wofür |
|---|---|
| PowerShell 7 (`pwsh`) | Skripte und Tests (`tools/Invoke-Tests.ps1`) |
| das Repository mit den Ordnern `tools/` und `modul-NN-*/` | Mock-Dateien, Fixtures, Skripte, Tests |
| optional: Testtenant mit nur lesenden Berechtigungen | echte Läufe, nicht Teil dieser Übung |

## Regeln

Die Tests laufen gegen simulierte Cmdlets und erfundene Daten (`example.com`). Gegen einen echten Tenant nur lesende Berechtigungen verwenden und vorher die Wirkung jedes Skripts lesen.

## Aufräumen

Die Tests legen keine Dateien außerhalb des Repositories an.

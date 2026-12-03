# Nicht bestätigte Aussagen und Schritte

Stand 04.12.2026. **Nichts wurde ausgeführt.** Im Testtenant prüfen und Befund mit Datum eintragen. Die Liste ist nicht vollständig.

## Gegen Microsoft Learn abgeglichen (nur Dokumentation, nicht erprobt)

- Adressen von Microsoft 365, Entra, Exchange und Defender Admin Center; Audit-Suche in Defender und Purview.
- Menüs für Service health, Message center (Spalten, Kategorien, Preferences), Usage reports (Zeiträume, Verzögerung), Reports-Einstellung unter Org settings.
- Entra: Pfade der Sign-in und Audit logs, Aufbewahrung 7 bzw. 30 Tage, Mindestrolle Reports Reader.
- Exchange: Message trace, `Get-MessageTraceV2`, `Get-MessageTraceDetailV2`, `Get-TransportRule`, Weiterleitung.
- SharePoint: Active sites, Membership und Activity, Policies > Sharing, Site-Freigabe, Verbindung per PowerShell.
- Audit (Standard): 180 Tage.
- `Get-MgServiceAnnouncementHealthOverview`, `Get-MgReportOffice365ActiveUserDetail`, `Restore-MgDirectoryDeletedItem`, `Get-CsTeamsMeetingPolicy`.

## Nicht geprüft

- Adressen von Teams und SharePoint Admin Center sowie `status.cloud.microsoft` (Purview: nur die Audit-Seite belegt).
- Menüpfade: Teams (Manage teams, Manage users, Reiter unter Settings & policies), Security Defaults, Geräte und Anmeldemethoden in Entra, freigegebenes Postfach und Delegierung im Exchange Admin Center, Site anlegen und löschen, Quarantäne in Defender, Anlegen und Löschen von Benutzern und Gruppen.
- Befehle: alle in den Modulen, die oben nicht genannt sind, insbesondere `New-MgUser`, `Set-MgUserLicense`, `New-MgGroup`, `Get-MgDirectoryRoleMember`, `Get-MgServiceAnnouncementIssue`, `Get-MgServiceAnnouncementMessage` samt Eigenschaften und Berechtigung, `Add-MailboxPermission`, `New-SPOSite` (Vorlage `STS#3`), `Remove-SPOSite`, `Get-Team`, `Get-CsOnlineUser`, `Search-UnifiedAuditLog`.
- Eigenschaftsnamen in den `Format-List`- und `Select-Object`-Zeilen.
- Aufgaben der Rollen im Einzelnen.
- Welche Lizenzpläne welche Funktionen enthalten, insbesondere Business Basic.
- Deutsche Menünamen.

## Widersprüchlich in der Dokumentation

- Die Beschriftung der Einstellung zum Verbergen von Namen in Berichten lautet je nach Microsoft-Seite „Conceal …“ oder „Display concealed …“. Vor dem Ändern den tatsächlichen Text und seine Wirkung prüfen.

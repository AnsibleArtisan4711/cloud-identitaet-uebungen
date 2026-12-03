# SharePoint Online: Administration und Support (P74)

SharePoint Online anlegen, berechtigen, teilen und bei Störungen unterstützen. Fallfirma: Kranich Bürotechnik GmbH (erfunden); Tenantname in den Beispielen: kranich-test.

Umfang: 8 Module, 48 UE (36 Stunden).

> **Prüfstand, ehrlich:** **Nichts wurde ausgeführt**, weder in einem Tenant noch in PowerShell (in der Erstellungsumgebung steht keine PowerShell zur Verfügung). Befehle und Klickwege sind teilweise gegen Microsoft Learn, Microsoft Support und die PnP-Dokumentation gelesen (03.12.2026); Details in der Liste der offenen Punkte. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md).

## Umgebung

- **erforderlich ab Modul 1:** Microsoft-365-Testtenant mit SharePoint-Online-Lizenzen und Testkonten (anna.test, bernd.test, ein externes Testpostfach, das dir gehört). Laufzeit und Kosten beim Anbieter prüfen.
- **erforderlich in Modul 6 und 7:** Windows-11-VM CL01 mit OneDrive-Client; für Modul 7 die SharePoint Online Management Shell.
- Für die Kommandozeile: SharePoint Online Management Shell und PnP PowerShell (PowerShell 7.4 oder neuer, eigene App-Registrierung im Testtenant).
- Für Aufgaben im Admin Center ist die Rolle SharePoint-Administrator im Testtenant nötig. Keinen produktiven Tenant verwenden; mandantenweite Einstellungen nur im Testtenant ändern.

## Module

| Nr. | Modul | Zeit | Priorität |
|---|---|---|---|
| 01 | [Grundlagen: Sites, Bibliotheken, Listen und Zusammenhänge](01-grundlagen/) | 3,75 h | 1 |
| 02 | [Sites anlegen und strukturieren](02-sites-und-struktur/) | 4,5 h | 1 |
| 03 | [Berechtigungen](03-berechtigungen/) | 6 h | 1 |
| 04 | [Freigeben und externer Zugriff](04-freigabe-und-externe/) | 5,25 h | 1 |
| 05 | [Dokumente: Versionen, Wiederherstellung, Metadaten](05-versionen-und-wiederherstellung/) | 4,5 h | 1 |
| 06 | [Synchronisation und typische Störungen](06-synchronisation/) | 4,5 h | 1 |
| 07 | [Admin Center, Speicher und PowerShell](07-admin-und-powershell/) | 3,75 h | 2 |
| 08 | [Fehlersuche und Abschlussprojekt mit Support-Tickets](08-abschlussprojekt/) | 3,75 h | 1 |

Vor Modul 1: [Werkzeuge einrichten](werkzeuge-einrichten.md).

## Aufbau eines Moduls

Lernziele, Voraussetzungen, Grundbegriffe, Material, Aufgaben, Hinweise, Kontrollfragen, Musterlösung (eingeklappt), Erweiterungen, Quellen.

## Quellen

- Microsoft, „Permission levels in SharePoint“, <https://learn.microsoft.com/sharepoint/understanding-permission-levels>
- Microsoft, „Sharing and permissions in the SharePoint modern experience“, <https://learn.microsoft.com/sharepoint/modern-experience-sharing-permissions>
- Microsoft, „Planning your SharePoint hub sites“, <https://learn.microsoft.com/sharepoint/planning-hub-sites>
- Microsoft, „Manage sharing settings for SharePoint and OneDrive“, <https://learn.microsoft.com/sharepoint/turn-external-sharing-on-or-off>
- Microsoft, „Change the sharing settings for a site“, <https://learn.microsoft.com/sharepoint/change-external-sharing-site>
- Microsoft, „Restore deleted items from the site collection recycle bin“, <https://learn.microsoft.com/sharepoint/restore-deleted-items-from-site-collection-recycle-bin>
- Microsoft, „Version history limits“, <https://learn.microsoft.com/sharepoint/document-library-version-history-limits>
- Microsoft, „Manage site storage limits“, <https://learn.microsoft.com/sharepoint/manage-site-collection-storage-limits>
- Microsoft, „Troubleshoot sync issues“, <https://learn.microsoft.com/troubleshoot/sharepoint/sync/troubleshoot-sync-issues>
- Microsoft, „Create a site“, <https://learn.microsoft.com/sharepoint/create-site-collection>
- Microsoft, „Create a hub site“, <https://learn.microsoft.com/sharepoint/create-hub-site>
- Microsoft Support, „Restore a shared library“, <https://support.microsoft.com/en-us/sharepoint/documents-and-library/restore-a-shared-library>
- Microsoft Support, „Sync SharePoint and Teams files with your computer“, <https://support.microsoft.com/en-us/sharepoint/sync/sync-sharepoint-and-teams-files-with-your-computer>
- Microsoft Support, „Reset OneDrive“, <https://support.microsoft.com/de-de/office/zur%C3%BCcksetzen-von-onedrive-34701e00-bf7b-42db-b960-84905399050c>
- PnP PowerShell, Installation, Anmeldung und Cmdlet-Referenz, <https://pnp.github.io/powershell/>
- Microsoft, „Get started with SharePoint Online Management Shell“, <https://learn.microsoft.com/powershell/sharepoint/sharepoint-online/connect-sharepoint-online>

## Lizenz

Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md).

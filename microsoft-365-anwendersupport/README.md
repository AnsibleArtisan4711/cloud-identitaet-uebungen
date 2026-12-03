# Microsoft-365-Anwendersupport (P75)

Typische Support-Fälle rund um Microsoft 365 eingrenzen, beheben, dokumentieren und richtig weitergeben. Fallfirma: Kranich Bürotechnik GmbH (erfunden), Domäne kranich.example.

Umfang: 8 Module, 45 UE (33,75 Stunden).

> **Prüfstand, ehrlich:** **Nichts wurde ausgeführt**, weder in einem Tenant noch auf Windows. Teile der Anleitungen (Kennwort zurücksetzen, Sitzungen beenden, freigegebenes Postfach, Postfachregeln und Weiterleitung prüfen, Lizenzbefehle, vnextdiag, Teams-Zurücksetzen, OneDrive-Reset) sind gegen Microsoft Learn (03.12.2026) abgeglichen; die übrigen Klickpfade und Befehle sind Fachwissen und Entwurf. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md).

## Umgebung

- **erforderlich ab Modul 1:** Microsoft-365-Testtenant mit mindestens drei Testkonten (support1, anna.test, bernd.test) und Lizenzen für Exchange Online, Teams, OneDrive und Desktop-Apps. Laufzeit und Kosten von Testzugängen vor dem Start beim Anbieter prüfen.
- **erforderlich ab Modul 2:** eine Windows-11-VM (CL01, Edition Pro oder Enterprise) mit Internetzugang; kein Zugriff auf das Produktivnetz nötig.
- Keinen produktiven Tenant verwenden. Wenn nur der eigene Tenant zur Verfügung steht: ausschließlich Testkonten, keine mandantenweiten Einstellungen ändern.

## Module

| Nr. | Modul | Zeit | Priorität |
|---|---|---|---|
| 01 | [Support-Grundlagen: Dienste, Rollen und Dienststatus](01-grundlagen-und-dienststatus/) | 3,75 h | 1 |
| 02 | [Konten, Lizenzen und Anmeldung](02-konten-lizenzen-anmeldung/) | 4,5 h | 1 |
| 03 | [Microsoft 365 Apps: Aktivierung, Updates, Reparatur](03-apps-aktivierung-und-reparatur/) | 4,5 h | 1 |
| 04 | [Outlook und Postfächer](04-outlook-und-postfaecher/) | 4,5 h | 1 |
| 05 | [Microsoft Teams](05-microsoft-teams/) | 4,5 h | 1 |
| 06 | [OneDrive und Synchronisation](06-onedrive-und-synchronisation/) | 3,75 h | 1 |
| 07 | [Mobile Geräte und Sicherheitsfälle](07-mobile-und-sicherheitsfaelle/) | 3,75 h | 1 |
| 08 | [Abschlussprojekt: Ticket-Tag bei der Kranich Bürotechnik](08-abschlussprojekt/) | 4,5 h | 1 |

Vor Modul 1: [Werkzeuge einrichten](werkzeuge-einrichten.md).

## Aufbau eines Moduls

Lernziele, Voraussetzungen, Grundbegriffe, Material, Aufgaben, Hinweise, Kontrollfragen, Musterlösung (eingeklappt), Erweiterungen, Quellen.

## Quellen

- Microsoft, „How to check Microsoft 365 service health“, Stand nicht geprüft, <https://learn.microsoft.com/microsoft-365/enterprise/view-service-health>
- Microsoft, „Check the license and activation status for Microsoft 365 Apps“, <https://learn.microsoft.com/microsoft-365-apps/licensing-activation/vnextdiag>
- Microsoft, „Reset activation state for Microsoft 365 Apps“, <https://learn.microsoft.com/troubleshoot/microsoft-365-apps/activation/reset-activation-state>
- Microsoft, „Architecture changes in new Outlook“, <https://learn.microsoft.com/microsoft-365-apps/outlook/administration/architecture-changes-new-outlook>
- Microsoft, „Shared mailboxes“, <https://learn.microsoft.com/exchange/collaboration/shared-mailboxes/shared-mailboxes>
- Microsoft, „Clear the Teams client cache“, <https://learn.microsoft.com/troubleshoot/microsoftteams/teams-administration/clear-teams-cache>
- Microsoft, „Troubleshoot sync issues“ (OneDrive/SharePoint), <https://learn.microsoft.com/troubleshoot/sharepoint/sync/troubleshoot-sync-issues>
- Microsoft, „Restore deleted items from the site collection recycle bin“, <https://learn.microsoft.com/sharepoint/restore-deleted-items-from-site-collection-recycle-bin>

## Lizenz

Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md).

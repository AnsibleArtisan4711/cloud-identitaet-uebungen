# Labor und Werkzeuge einrichten

*Erstellt am 14.12.2026. Die Skripte wurden im Cloud-Container ausgeführt; ein Test-Tenant wurde nicht aufgebaut.*

## Rechner und Tenant

| Name | Rolle |
|---|---|
| Arbeitsrechner | Bash und Python 3 für die Lernmodelle (`python3 --version`) |
| Test-Tenant | Microsoft-Entra-Mandant mit passender Lizenz, **kein produktiver Tenant** |

Lizenzen und Rollen wurden nicht geprüft. Learn nennt für das Anlegen von Richtlinien mindestens die Rolle *Conditional Access Administrator*.

## Vorbereiten

1. Für die Skripte genügen Bash und Python 3. Es ist keine Anmeldung und kein Netz nötig.
2. Für die Schritte „Im Test-Tenant“: zwei Notfallkonten (cloudbasiert, phishingresistente Anmeldung, laut Learn aus blockierenden oder einschränkenden Richtlinien ausgenommen), Testbenutzer und Testgruppen. Neue Richtlinien immer zuerst auf **Report-only** stellen.
3. Menüweg nach Microsoft Learn (Stand 14.12.2026): **Entra ID → Conditional Access → Policies → New policy**. Die Oberfläche ändert sich häufig.

## Testdaten

Die Skripte legen unter `/tmp/ca08` Arbeitsdateien an und löschen sie am Ende. Benutzer (`anna`, `ben`, `cem`), Gruppen, Adressen aus Dokumentationsbereichen und alle Zahlen sind erfunden. Eigene Versuche gehören in Kopien der Skripte, nicht in `/tmp/ca08`.

## Aufräumen

`rm -rf /tmp/ca08`. Im Test-Tenant: Testrichtlinien, Testgruppen und Testbenutzer nach der Übung entfernen; vor dem Umschalten von **Report-only** auf **On** die Notfallkonten prüfen.

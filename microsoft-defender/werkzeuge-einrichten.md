# Labor und Werkzeuge einrichten

*Erstellt am 14.12.2026. Die Skripte wurden im Cloud-Container ausgeführt; ein Test-Tenant wurde nicht aufgebaut.*

## Arbeitsumgebung

| Name | Rolle |
|---|---|
| Arbeitsrechner | Bash, Python 3 und `pandas` für die Modelle (`python3 --version`, `python3 -c "import pandas"`) |
| Test-Tenant | Microsoft-365-Mandant mit passenden Defender-Lizenzen, **kein produktiver Tenant** |

Lizenzen, Laufzeit und Kosten eines Test-Tenants wurden nicht gelesen und sind vorab zu prüfen.

## Vorbereiten

1. Für die Skripte genügen Bash, Python 3 und `pandas` (nur Modul 09). Es ist keine Anmeldung und kein Netz nötig; nur `automation.sh` startet kurz einen lokalen Testserver.
2. Für die Schritte „Im Test-Tenant“: Defender-Portal unter `https://security.microsoft.com`. Für Intune-Richtlinien nennt Learn die Rolle *Endpoint Security Manager* (Intune) und *Security Administrator* (Entra ID) für die Verbindung zwischen Intune und Defender. Rollen im Test-Tenant mit dem kleinsten nötigen Umfang vergeben.
3. Testgeräte: Eine eigene Testgruppe (Learn: Pilot vor dem Rollout). ASR-Regeln und Netzwerkschutz zuerst im Audit-Modus.
4. Menüwege nach Microsoft Learn (Stand 14.12.2026); die Oberfläche ändert sich häufig.

## Testdaten

`lab.sh` legt `/tmp/df11` an; Geräte, Konten (`anna`, `ben`, `cem`), Adressen aus Dokumentationsbereichen (`192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24`) und alle Zahlen sind erfunden. Eigene Versuche gehören in Kopien unter `/tmp`.

## Aufräumen

`rm -r /tmp/df11` und eigene Kopien löschen. Im Test-Tenant: Testrichtlinien und Testgruppen entfernen, Isolation von Testgeräten aufheben.

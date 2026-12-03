# MFA und Passwordless: Support-Sicht (A10)

Anwender bei neuem Handy, verlorenem Faktor, gesperrtem Konto und beim Umstieg auf Passkeys sicher unterstützen. Fallfirma: Kranich Bürotechnik GmbH (erfunden).

Umfang: 8 Module, 33 UE (24,75 Stunden).

> **Prüfstand, ehrlich:** **Nichts wurde ausgeführt.** Aussagen zu Temporary Access Pass, Rollen, „Require re-register MFA“, PIN-Zurücksetzung, Authenticator-Gerätewechsel und zur Abschaltung von SMS/Anruf sind gegen Microsoft Learn (03.12.2026) geprüft; der Rest ist Fachwissen und Entwurf. Von den Anleitungen sind Passkey-Richtlinie, TAP (Oberfläche und Befehl), Report suspicious activity und die Methodenberichte abgeglichen; die übrigen Klickpfade und Befehle nicht. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md).

## Umgebung

- **erforderlich ab Modul 1:** Microsoft-Entra-Testtenant mit Testkonten (anna.test, bernd.test, support1) und mindestens zwei Administratorkonten, damit du dich nicht aussperrst. Lizenzbedarf für einzelne Funktionen vorab prüfen.
- **erforderlich ab Modul 3:** ein Smartphone, auf dem du Testkonten in Microsoft Authenticator einrichten darfst.
- **erforderlich in Modul 7:** Windows-11-VM, die mit dem Testtenant verbunden ist; für Windows Hello gegebenenfalls virtuelles TPM.
- Keinen produktiven Tenant und kein produktives Konto verwenden.

## Module

| Nr. | Modul | Zeit | Priorität |
|---|---|---|---|
| 01 | [Faktoren und Methoden](01-faktoren-und-methoden/) | 3 h | 1 |
| 02 | [Richtlinie und registrierte Methoden lesen](02-richtlinie-und-registrierung/) | 3 h | 1 |
| 03 | [Microsoft Authenticator und neues Handy](03-neues-handy/) | 3 h | 1 |
| 04 | [Verlorener Faktor: Identität prüfen und wiederherstellen](04-verlorener-faktor/) | 3,75 h | 1 |
| 05 | [Gesperrtes Konto und Anmeldeprotokolle](05-gesperrtes-konto/) | 3 h | 1 |
| 06 | [Passkeys und FIDO2](06-passkeys/) | 3 h | 1 |
| 07 | [Windows Hello for Business](07-windows-hello/) | 3 h | 1 |
| 08 | [Umstellung weg von SMS und Anruf, Abschlussfälle](08-umstellung-und-abschluss/) | 3 h | 1 |

Vor Modul 1: [Werkzeuge einrichten](werkzeuge-einrichten.md).

## Aufbau eines Moduls

Lernziele, Voraussetzungen, Grundbegriffe, Material, Aufgaben, Hinweise, Kontrollfragen, Musterlösung (eingeklappt), Erweiterungen, Quellen.

## Quellen

- Microsoft, „Passkeys by default and retirement of Microsoft-provided SMS and voice authentication“, gelesen 03.12.2026, <https://learn.microsoft.com/entra/identity/authentication/concept-sms-voice-retirement>
- Microsoft, „Configure Temporary Access Pass“, <https://learn.microsoft.com/entra/identity/authentication/howto-authentication-temporary-access-pass>
- Microsoft, „Manage user authentication methods“, <https://learn.microsoft.com/entra/identity/authentication/howto-mfa-userdevicesettings>
- Microsoft, „Authentication methods policy overview“, <https://learn.microsoft.com/entra/identity/authentication/concept-authentication-methods-manage>
- Microsoft, „Transfer Microsoft Authenticator account entries to a new phone“, <https://learn.microsoft.com/entra/identity/authentication/how-to-transfer-authenticator-new-phone>
- Microsoft, „How to enable passkeys (FIDO2)“, <https://learn.microsoft.com/entra/identity/authentication/how-to-authentication-passkeys-fido2>
- Microsoft, „PIN reset“ (Windows Hello for Business), <https://learn.microsoft.com/windows/security/identity-protection/hello-for-business/pin-reset>

## Lizenz

Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md).

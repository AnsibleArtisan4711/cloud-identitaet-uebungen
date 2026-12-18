# Ausstattung für das Labor Microsoft 365 Administrator (MS-102)

*Erstellt am 18.12.2026. Die Skripte wurden im Container als Python-Modelle geprüft, nicht auf Microsoft 365.*

## Was du brauchst

| Was | Wofür |
|---|---|
| ein Wegwerf-Linux-Rechner (Ubuntu 24.04 im Test) mit `bash` und `python3` | alle zwölf Skripte |
| nichts weiter (das Modul `email` gehört zu Python) | Modul 5 |
| optional: ein Microsoft-365-**Test-Tenant** mit Administratorkonto | Schritte „Im Test-Tenant“ in den Modulen, im Kurs nicht ausgeführt |
| optional: PowerShell mit Microsoft-Graph-Modul | nur für die genannten Befehle, im Kurs nicht ausgeführt |

## Vorbereiten

1. Prüfe `python3 --version` und `bash --version`.
2. Alle Skripte nacheinander: `bash run_all.sh` im Kursordner. Die Skripte legen Dateien nur unter `/tmp/ms12` an und löschen sie am Ende.
3. **Änderungen im Tenant nur in einem Test-Tenant erproben**, nie im Produktivtenant; Notfallkonten vor jeder Conditional-Access-Änderung prüfen.

## Testdaten

Namen, Adressen, Konten, Zahlen und Preise sind erfunden (Domäne `lab.example`, Adressen aus den Dokumentationsbereichen).

## Aufräumen

Prüfe nach den Läufen: `ls /tmp/ms12` (muss fehlen).

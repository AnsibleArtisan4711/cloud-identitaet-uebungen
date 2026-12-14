# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in den Hyper-V-VMs: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau eines **Microsoft-365-Testtenants** mit Defender-Testlizenzen, Testgeräten, Domänencontroller mit Sensor, Azure-Abonnement und Sentinel | – | nach Wunsch aufbauen; die Skripte brauchen es nicht |
| alle | Alle **Aussagen zu Microsoft Defender, Microsoft 365, Entra ID, Sentinel, Azure und Graph** (Funktionsnamen, Lizenzen, Grenzwerte, Verhalten, Rollen, Tabellen- und Spaltennamen) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in der aktuellen Microsoft-Dokumentation und im Testtenant prüfen |
| 01 bis 12 | `bash`, `python3` (Modelle mit erfundenen Daten; einzelne echte Auswertungen von Textdateien) | **echt** ausgeführt (Ubuntu 24.04.5, Container); die Skripte **modellieren** Rechnungen, Entscheidungsregeln und Prüflisten, sie **führen kein Defender aus** | Prinzipien im Testtenant nachvollziehen |
| 09 | KQL-Abfragen (als Text im Skript) | **nicht ausgeführt**; Syntax und Tabellennamen sind Fachwissen; gleichwertige Auswertung mit `pandas` **echt** ausgeführt auf erfundenen Tabellen | im Advanced-Hunting-Editor eines Testtenants prüfen |
| 11 | Lokaler HTTP-Testserver auf `127.0.0.1:18111` (Python) und Aufrufe mit `urllib` | **echt** ausgeführt; **kein** Defender-, Graph- oder Sentinel-Dienst, Pfade und Felder erfunden | gegen die echten APIs mit Testtenant und Testanwendung prüfen |
| 11 | PowerShell, Logic Apps, Sentinel-Playbooks | **nicht installiert, nicht ausgeführt**; nur Konzeptmodelle | im Testtenant mit eigenem Zugang üben |
| 05 | Windows-Ereignisse und Active-Directory-Einstellungen | Daten sind **erfunden**; es lief kein Active Directory und kein Sensor | in einer Testdomäne nachvollziehen |

**Nachtrag 14.12.2026:** Alle zwölf Skripte wurden im Cloud-Container erneut ausgeführt; die Ausgaben sind mit `beispiele/` identisch. Die Rechenproben in den Texten (Module 01, 03, 04, 06, 07, 12) wurden als einzeilige Python-Aufrufe nicht einzeln ausgeführt, sondern nachgerechnet; KQL, PowerShell und Defender-APIs wurden nicht ausgeführt. Menüwege stammen aus Microsoft Learn (Stand 14.12.2026) für Intune-Onboarding, Incidents, Isolation, Action center, Hunting und Custom Detections; nicht gelesen wurden die Menüwege für Schwachstellenverwaltung, Defender for Identity, Defender for Cloud Apps, Defender for Cloud und Sentinel.

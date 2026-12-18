# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in den Hyper-V-VMs: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau eines **Microsoft-365-Testtenants** (Testbenutzer, Testlizenzen, Testdomäne, Intune-Testgeräte, Defender- und Purview-Funktionen) | – | nach Wunsch aufbauen; die Skripte brauchen es nicht |
| alle | Alle **Aussagen zu Microsoft 365, Entra ID, Exchange Online, SharePoint, Teams, Intune, Defender, Purview und Graph** (Funktionsnamen, Lizenzen, Grenzwerte, Verhalten, Fehlercodes, Namen von Rollen) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in der aktuellen Microsoft-Dokumentation und im Testtenant prüfen |
| 01 bis 12 | `bash`, `python3` (Modelle mit erfundenen Daten; einzelne echte Auswertungen von Textdateien) | **echt** ausgeführt (Ubuntu 24.04.5, Container); die Skripte **modellieren** Rechnungen, Entscheidungsregeln und Prüflisten, sie **führen kein Microsoft 365 aus** | Prinzipien im Testtenant nachvollziehen |
| 03 | Lernmodell für Conditional Access (`ca_model.py`) | **Modell**; stark vereinfacht, nicht das Verhalten des echten Dienstes | im Testtenant mit „What If“ und Bericht-Modus prüfen |
| 04 | Konfigurationsdatei für das Bereitstellungswerkzeug (XML) | Datei wird **echt erzeugt und gelesen**, aber **nicht mit dem Werkzeug ausgeführt**; Element- und Wertenamen sind Fachwissen und nicht bestätigt | gegen das Schema des Werkzeugs prüfen |
| 05 | Kopfzeilenanalyse mit dem Python-Modul `email` | **echt** ausgeführt auf einer **erfundenen** Nachricht; die Bedeutung der Prüfergebnisse ist Fachwissen | an echten, harmlosen Testnachrichten wiederholen |
| 10 | Muster für Datenverlust (reguläre Ausdrücke) | **echt** ausgeführt auf erfundenen Texten mit Nullen; keine echten Prüfregeln des Dienstes | mit den Mustern des Dienstes im Testtenant vergleichen |
| 12 | PowerShell-Module, Graph, Migrationswerkzeuge, Sicherung durch Drittanbieter | **nicht installiert, nicht ausgeführt**; nur Konzeptmodelle | im Testtenant mit eigenem Zugang üben |

**Nachtrag 18.12.2026:** Alle zwölf Skripte (`run_all.sh`) wurden im Cloud-Container (Ubuntu 24.04, Python 3.13) erneut ausgeführt; die Ausgaben stimmten mit `beispiele/` überein. Die Menüwege in den Modulen 1, 3, 5, 6, 8 und 10 und die Befehle in den Modulen 1, 10 und 12 stammen aus Microsoft Learn (abgerufen 18.12.2026) und wurden nicht ausgeführt.

Nicht ausgeführt: Microsoft 365 und alle Dienste, PowerShell, Graph, Schritte im Test-Tenant, Planungs- und Schreibaufgaben.

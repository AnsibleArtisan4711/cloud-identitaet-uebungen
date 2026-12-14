# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in den Hyper-V-VMs: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau eines **Entra-Testtenants** (Testbenutzer, zwei Notfallkonten, Lizenzen für Conditional Access, Intune-Testgeräte, Protokollanalyse) | – | nach Wunsch aufbauen; die Skripte brauchen es nicht |
| alle | Alle **Aussagen zu Entra ID, Conditional Access, Intune, Identity Protection, Defender for Cloud Apps, Graph und Terraform** (Funktionsnamen, Lizenzen, Grenzwerte, Verhalten, Fehlercodes) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in der aktuellen Microsoft-Dokumentation und im Testtenant prüfen |
| 01 bis 12 | `bash`, `python3` (Lernmodell `ca_model.py` und Modelle mit erfundenen Daten) | **echt** ausgeführt (Ubuntu 24.04.5, Container); die Skripte **modellieren** die Auswertung, sie **führen kein Entra ID aus**; das Modell ist stark vereinfacht | Prinzipien im Testtenant im Bericht-Modus nachvollziehen |
| 01, 06 | Auswertungsregel „alle zutreffenden Richtlinien, Block gewinnt“; Zuordnung von Adressen zu Orten und Ländern | **Modell**/Fachwissen; Adressen aus Dokumentationsbereichen, Länderzuordnung erfunden | im Testtenant mit dem Werkzeug „What If“ prüfen |
| 03 | Zuordnung der Methoden zu Authentifizierungsstärken | **Modell**/Fachwissen; die Einteilung legt Microsoft fest | aktuelle Einteilung nachlesen |
| 07, 08 | Risikostufen, Selbstbehebung, Sitzungssteuerung, Tokenschutz, Echtzeit-Auswertung | **Modell**/Fachwissen; keine Lizenz, kein Dienst | im Testtenant prüfen |
| 11 | Terraform, PowerShell, Graph | **nicht installiert, nicht ausgeführt**; nur Konzeptmodelle | im Testtenant mit eigenem Zugang üben |

**Nachtrag 14.12.2026:** Alle zwölf Skripte wurden im Cloud-Container erneut ausgeführt; die Ausgaben sind mit `beispiele/` identisch. Die Selbstversuche mit Kopien der Skripte (Module 02 und 12) wurden nicht einzeln ausgeführt. Die Menüwege des Entra Admin Centers stammen aus Microsoft Learn (Stand 14.12.2026) und sind in keinem Tenant ausgeführt; Graph-Endpunkt (Modul 11), KQL (Modul 09) und Terraform wurden nicht gegen die Dokumentation geprüft.

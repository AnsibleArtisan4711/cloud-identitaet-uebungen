# Übung Modul 07: Betrieb, Monitoring und Troubleshooting

| | |
|---|---|
| **Geschätzte Zeit** | 3 bis 5 Stunden (Schätzung) |
| **Umgebung** | siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md) |

> [!WARNING]
> **Entwurf.** Nur in einer Übungsumgebung (VM oder Container) mit erfundenen Daten ausführen. Alle Daten sind erfunden. Konsolen- und Programm-Schritte nur in einer Übungsumgebung ausprobieren.

## Lernziele

- Die praktischen Aufgaben des Moduls Schritt für Schritt nachvollziehen.
- Die Ergebnisse mit den Angaben der Musterlösung vergleichen.
- Die Wissensfragen ohne Hilfsmittel beantworten und danach mit der Lösung vergleichen.

## Voraussetzungen

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 07.

## Hintergrund

Dieses Modul behandelt: CloudWatch Metrics, CloudWatch Logs, Alarme und Benachrichtigungen, CloudTrail, AWS Config, AWS Health und Trusted Advisor, Incident-Grundlagen, Fehlerbilder im Betrieb. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe07`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Legen Sie per CLI ein SNS-Topic, eine E-Mail-Subscription und einen Alarm an, der bei mehr als 5 Fehlern in 5 Minuten auslöst (Metrik `Fehler`, Namespace `Shop`).

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie eine Logs-Insights-Abfrage, die die Zahl der `ERROR`-Zeilen pro 5 Minuten ausgibt, und erläutern Sie jede Klausel.

### Aufgabe 8 (praktisch)

**Praxis:** Die Rechnung hat sich über Nacht verdoppelt. Beschreiben Sie Ihre Untersuchung mit den passenden Diensten und Befehlen und nennen Sie vier mögliche Ursachen.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe07 && cd ~/oe07 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/07/oe07
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
TOPIC=$(aws sns create-topic --name fehler-alarm --query TopicArn --output text)
aws sns subscribe --topic-arn $TOPIC --protocol email \
  --notification-endpoint betrieb@beispiel.de
aws cloudwatch put-metric-alarm --alarm-name shop-fehler \
  --namespace Shop --metric-name Fehler --statistic Sum \
  --period 300 --evaluation-periods 1 --threshold 5 \
  --comparison-operator GreaterThanThreshold \
  --treat-missing-data notBreaching --alarm-actions $TOPIC
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die Summe über 300 Sekunden größer 5 löst aus; die E-Mail-Subscription muss bestätigt werden.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`text`):

```text
fields @timestamp, @message
| filter @message like /ERROR/
| stats count(*) as fehler by bin(5m)
| sort fehler desc
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

`fields` wählt Felder, `filter` behält nur Zeilen mit ERROR, `stats count(*) ... by bin(5m)` zählt pro Fünf-Minuten-Fenster, `sort` ordnet absteigend.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Vorgehen: Cost Explorer nach Dienst, dann Region, dann Tag gruppieren (`aws ce get-cost-and-usage` mit `--group-by`); Verursacher in CloudTrail suchen (`RunInstances`, `CreateNatGateway`); GuardDuty-Findings prüfen; Config-Verlauf ansehen; Kostenanomalien (Cost Anomaly Detection) prüfen. Ursachen: geleakte Zugangsdaten und Kryptomining; vergessene Ressourcen oder Testumgebungen; NAT Gateway mit hohem Datenvolumen; Lambda-Schleife; unbegrenzt wachsende Logs; Datenübertragung zwischen Regionen. Maßnahmen: Verursacher abschalten, Zugangsdaten rotieren, Budget-Alarm und Anomaly Detection einrichten.

### Aufräumen

```bash
cd ~ && rm -rf oe07 && echo entfernt
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
entfernt
```

## Hinweise

- Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.
- Die Anleitungen und Ergebnisse stammen aus der Musterlösung des Skripts; was nicht ausgeführt wurde, ist im jeweiligen Schritt gekennzeichnet.
- Menüpfade und Dialognamen können sich je nach Programmversion unterscheiden.

## Kontrollfragen

1. Welche Frage beantworten CloudWatch, CloudTrail, AWS Config und AWS Health jeweils? Ordnen Sie zu: (a) Wer hat gestern die Security Group geändert? (b) Wie hoch war die CPU zwischen 14 und 15 Uhr? (c) Wie sah die Konfiguration vor der Änderung aus? (d) Ist ein AWS-Dienst in meiner Region gestört?
2. Warum sieht man Arbeitsspeicher einer EC2-Instanz nicht in CloudWatch, und wie ändert man das?
3. Erklären Sie die drei Alarmzustände und warum man mehrere Datenpunkte für einen Alarm verlangt.
4. Was ist der Unterschied zwischen Management Events und Data Events in CloudTrail? Wie lange reicht der Event History?
5. Nennen Sie fünf Bestandteile eines guten Incident-Prozesses.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** \(a\) CloudTrail, (b) CloudWatch Metrics, (c) AWS Config, (d) AWS Health.

**Kontrollfrage 2:** Arbeitsspeicher und Dateisystembelegung liegen im Betriebssystem, das AWS nicht einsehen kann (Hypervisor sieht nur CPU, Netzwerk, Datenträger). Man installiert den CloudWatch Agent, der diese Werte als benutzerdefinierte Metriken veröffentlicht.

**Kontrollfrage 3:** `OK`: Wert im Normalbereich, `ALARM`: Schwelle verletzt, `INSUFFICIENT\_DATA`: nicht genug Daten. Mehrere Datenpunkte vermeiden Fehlalarme bei kurzen Spitzen, indem der Alarm nur auslöst, wenn die Verletzung anhält.

**Kontrollfrage 4:** Management Events sind Verwaltungsaktionen (Anlegen, Ändern, Löschen, Anmeldungen) und werden standardmäßig aufgezeichnet. Data Events sind Zugriffe auf Daten (S3-Objekte, Lambda-Aufrufe), zahlreich, standardmäßig aus und kostenpflichtig. Der Event History zeigt Verwaltungsereignisse der letzten 90 Tage.

**Kontrollfrage 5:** Zum Beispiel: Schweregrade, klare Rollen (Incident Commander, Analyse, Kommunikation), feste Kommunikationswege, Runbooks, Eskalationsregeln, Nachbetrachtung ohne Schuldzuweisung, Übungen.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 07, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

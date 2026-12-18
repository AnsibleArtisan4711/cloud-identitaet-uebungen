# Übung Modul 11: Kosten, Billing und FinOps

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 11.

## Hintergrund

Dieses Modul behandelt: AWS Pricing-Grundlagen, Billing Dashboard, Cost Explorer, Budgets und Alerts, Tags für FinOps, Savings Plans und Reserved Instances, AWS Support-Pläne, TCO und Business Case. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe11`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Legen Sie per CLI ein Budget von 250 US-Dollar mit Warnungen bei 50 Prozent (tatsächlich), 90 Prozent (tatsächlich) und 100 Prozent (prognostiziert) an.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie CLI-Befehle, die die Kosten des Vormonats nach Dienst gruppieren und nur Dienste über 10 US-Dollar anzeigen.

### Aufgabe 8 (praktisch)

**Praxis:** Erstellen Sie ein TCO-Vergleichsmodell (Python) über 3 Jahre mit mindestens fünf Kostenarten lokal und fünf in der Cloud und erläutern Sie zwei Sensitivitäten.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe11 && cd ~/oe11 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/11/oe11
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
cat > b.json <<'EOT'
{"BudgetName":"projekt-250","BudgetLimit":{"Amount":"250","Unit":"USD"},
 "TimeUnit":"MONTHLY","BudgetType":"COST"}
EOT
cat > n.json <<'EOT'
[
 {"Notification":{"NotificationType":"ACTUAL","ComparisonOperator":"GREATER_THAN","Threshold":50,"ThresholdType":"PERCENTAGE"},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"team@beispiel.de"}]},
 {"Notification":{"NotificationType":"ACTUAL","ComparisonOperator":"GREATER_THAN","Threshold":90,"ThresholdType":"PERCENTAGE"},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"team@beispiel.de"}]},
 {"Notification":{"NotificationType":"FORECASTED","ComparisonOperator":"GREATER_THAN","Threshold":100,"ThresholdType":"PERCENTAGE"},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"team@beispiel.de"}]}
]
EOT
aws budgets create-budget --account-id 123456789012 \
  --budget file://b.json --notifications-with-subscribers file://n.json
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
aws ce get-cost-and-usage \
  --time-period Start=2026-09-01,End=2026-10-01 \
  --granularity MONTHLY --metrics UnblendedCost \
  --group-by Type=DIMENSION,Key=SERVICE \
  --query 'ResultsByTime[0].Groups[?Metrics.UnblendedCost.Amount>`10`].{Dienst:Keys[0],Kosten:Metrics.UnblendedCost.Amount}' \
  --output table
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Lösungsansatz: Lokal: Hardware, Lizenzen, Strom/Kühlung/Raum, Personal, Netzwerk; Cloud: laufende Rechnung, Support, Migration, Schulung, Personal. Summe über 36 Monate je Seite. Sensitivitäten: (a) Last steigt um 30 Prozent: Cloud-Kosten steigen proportional, lokale Hardware stößt eventuell an Kapazitätsgrenzen und bräuchte Zusatzinvestition; (b) Savings Plan mit 30 Prozent Rabatt auf den Compute-Anteil senkt die Cloud-Kosten; (c) Migration dauert sechs Monate länger: Parallelbetrieb kostet zusätzlich. Das Ergebnis sollte die Annahmen offenlegen.

### Aufräumen

```bash
cd ~ && rm -rf oe11 && echo entfernt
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

1. Nennen Sie die drei Preisprinzipien von AWS und die drei Haupt-Kostentreiber.
2. Warum sieht ein IAM-Administrator die Rechnung nicht, und was muss geschehen?
3. Worin unterscheiden sich Cost Explorer und AWS Budgets?
4. Was muss man tun, damit ein Tag in der Kostenanalyse erscheint, und warum erscheinen ältere Kosten nicht?
5. Erklären Sie den Unterschied zwischen Compute Savings Plan, EC2 Instance Savings Plan und Reserved Instance. Was bedeutet Overcommit?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Prinzipien: Pay-as-you-go, Save when you reserve, Pay less as you use more. Haupttreiber: Compute, Speicher, Datenübertragung (ausgehend).

**Kontrollfrage 2:** Neue Konten erlauben den Zugriff auf die Billing-Daten nur dem Root User. Der Root User muss den IAM-Zugriff auf Billing und Cost Management einmalig aktivieren; danach vergibt man Rechte per IAM-Richtlinien.

**Kontrollfrage 3:** Cost Explorer analysiert Kosten und Nutzung rückblickend und gruppiert nach Dienst, Konto, Tag und so weiter. Budgets setzen eine Grenze, prognostizieren und lösen Benachrichtigungen oder Aktionen aus; sie arbeiten vorausschauend.

**Kontrollfrage 4:** Das Tag muss an den Ressourcen gesetzt und in der Billing-Console als Kostenverteilungs-Tag aktiviert werden. Die Zuordnung gilt erst für Kosten ab der Aktivierung (mit Verzögerung); ältere Kosten bleiben ohne Tag, weil die Rechnungsdaten nicht automatisch rückwirkend neu zugeordnet werden.

**Kontrollfrage 5:** Compute Savings Plan: Stundenbetrag, gilt flexibel für Instanzfamilien, Regionen, Fargate und Lambda, geringerer Rabatt. EC2 Instance Savings Plan: Stundenbetrag, gebunden an Instanzfamilie und Region, höherer Rabatt. Reserved Instance: Reservierung einer bestimmten Konfiguration (Standard oder Convertible). Overcommit: Verpflichtung höher als die tatsächliche Nutzung; die ungenutzte Rate wird trotzdem bezahlt.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 11, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

# Übung Modul 09: Architekturprinzipien und Well-Architected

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 09.

## Hintergrund

Dieses Modul behandelt: Well-Architected Framework, Operational Excellence, Security Pillar, Reliability Pillar, Performance Efficiency, Cost Optimization, Sustainability, Architekturpatterns. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe09`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie CLI-Befehle, die eine SQS-Queue mit Dead-Letter-Queue anlegen (Verschiebung nach 3 fehlgeschlagenen Versuchen).

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie ein Skript, das alle EBS-Volumes im Zustand `available` (nicht angehängt) auflistet und ihre Größe summiert, als Grundlage für eine Kostenoptimierung.

### Aufgabe 8 (praktisch)

**Praxis:** Führen Sie ein Mini-Review durch: Eine Anwendung läuft auf einer einzelnen EC2-Instanz mit lokaler Datenbank in einer Zone, Backups gibt es nicht. Ordnen Sie je Säule mindestens ein Risiko und eine Maßnahme zu.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe09 && cd ~/oe09 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/09/oe09
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
DLQ=$(aws sqs create-queue --queue-name auftraege-dlq --query QueueUrl --output text)
DLQARN=$(aws sqs get-queue-attributes --queue-url $DLQ \
  --attribute-names QueueArn --query Attributes.QueueArn --output text)
aws sqs create-queue --queue-name auftraege \
  --attributes "{\"RedrivePolicy\":\"{\\\"deadLetterTargetArn\\\":\\\"$DLQARN\\\",\\\"maxReceiveCount\\\":\\\"3\\\"}\"}"
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Nach drei erfolglosen Empfangsversuchen verschiebt SQS die Nachricht in die Dead-Letter-Queue.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
aws ec2 describe-volumes --filters Name=status,Values=available \
  --query 'Volumes[].{Id:VolumeId,GiB:Size,Zone:AvailabilityZone}' --output table
aws ec2 describe-volumes --filters Name=status,Values=available \
  --query 'sum(Volumes[].Size)'
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die zweite Abfrage summiert die Größe in GiB. Vor dem Löschen sollte man Snapshots erstellen und die Besitzer fragen.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiele: Operational Excellence: manuelle Konfiguration, kein Monitoring; Maßnahme: Infrastruktur als Code, CloudWatch-Alarme. Security: öffentliche Adresse, unklare Rechte; Maßnahme: privates Subnetz, Rolle, Verschlüsselung. Reliability: Single Point of Failure, keine Backups; Maßnahme: Multi-AZ, RDS statt lokaler Datenbank, Backups testen. Performance: Instanzgröße geraten; Maßnahme: Messen und Rightsizing. Cost: Dauerbetrieb ohne Plan; Maßnahme: Tags, Budget, Savings Plan bei stabiler Last. Sustainability: Überprovisionierung; Maßnahme: Auslastung messen, passende Größe, Abschaltzeiten für Testumgebungen.

### Aufräumen

```bash
cd ~ && rm -rf oe09 && echo entfernt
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

1. Nennen Sie die sechs Säulen des Well-Architected Frameworks und je eine Leitfrage.
2. Warum sind Zielkonflikte zwischen den Säulen normal? Geben Sie ein Beispiel.
3. Zwei Komponenten mit je 99,9 Prozent Verfügbarkeit sind (a) hintereinander, (b) parallel redundant geschaltet. Berechnen Sie die Gesamtverfügbarkeit und erklären Sie das Ergebnis.
4. Erklären Sie den Unterschied zwischen SQS und SNS und nennen Sie den Zweck einer Dead-Letter-Queue.
5. Was bedeutet “zustandslos” bei einer Anwendungsschicht, und warum ist es für Auto Scaling wichtig?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Operational Excellence: Wie führen wir Änderungen sicher durch und lernen aus Vorfällen? Security: Wer darf was, wie erkennen wir Angriffe? Reliability: Wie überstehen wir Ausfälle und erholen uns? Performance Efficiency: Passen Ressourcen zur Last? Cost Optimization: Zahlen wir nur für Nötiges? Sustainability: Wie verbrauchen wir möglichst wenig Ressourcen?

**Kontrollfrage 2:** Weil Maßnahmen für eine Säule andere belasten können: Multi-Region erhöht Zuverlässigkeit, aber auch Kosten und Komplexität; Spot senkt Kosten, mindert aber die Planbarkeit. Gute Architekturen gewichten bewusst nach den Geschäftsanforderungen.

**Kontrollfrage 3:** \(a\) 0,999 mal 0,999 gleich etwa 99,8 Prozent: Beide müssen laufen, die Ausfallwahrscheinlichkeiten addieren sich nahezu. (b) 1 minus (0,001 mal 0,001) gleich 99,9999 Prozent: Es fällt nur aus, wenn beide gleichzeitig ausfallen. Die Rechnung gilt für unabhängige Ausfälle, daher verteilt man auf getrennte Zonen.

**Kontrollfrage 4:** SQS ist eine Warteschlange (ein Verbraucher holt Nachrichten ab, Pufferung), SNS ein Publish/Subscribe-Dienst, der eine Nachricht an viele Abonnenten verteilt. Eine Dead-Letter-Queue nimmt Nachrichten auf, die nach einer festgelegten Zahl von Versuchen nicht verarbeitet werden konnten, damit sie nicht endlos kreisen und analysiert werden können.

**Kontrollfrage 5:** Zustandslos heißt, dass der Server keine nutzerspezifischen Daten lokal hält; Zustand liegt in gemeinsamen Diensten (Datenbank, Cache, S3). Auto Scaling kann dann Instanzen beliebig hinzufügen und entfernen, ohne dass Sitzungen oder Daten verloren gehen.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 09, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

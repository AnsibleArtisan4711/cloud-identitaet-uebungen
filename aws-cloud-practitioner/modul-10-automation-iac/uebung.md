# Übung Modul 10: Automation, Deployment und IaC Grundlagen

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 10.

## Hintergrund

Dieses Modul behandelt: AWS CLI Grundlagen, SDKs und APIs, CloudFormation Grundlagen, Terraform-Überblick, Systems Manager, Deployment Services, Automation Governance, Automation-Troubleshooting. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe10`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie ein CloudFormation-Template für eine SQS-Warteschlange mit Dead-Letter-Queue (maxReceiveCount 3) und geben Sie die Queue-URL als Output aus.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie ein Boto3-Skript, das alle S3-Buckets auflistet und für jeden ausgibt, ob Versionierung aktiv ist.

### Aufgabe 8 (praktisch)

**Praxis:** Ein Stack steht in `ROLLBACK\_COMPLETE`. Beschreiben Sie Ihre Diagnose und die Schritte bis zum erfolgreichen Rollout.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe10 && cd ~/oe10 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/10/oe10
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`yaml`):

```yaml
AWSTemplateFormatVersion: '2010-09-09'
Resources:
  AuftraegeDLQ:
    Type: AWS::SQS::Queue
  Auftraege:
    Type: AWS::SQS::Queue
    Properties:
      RedrivePolicy:
        deadLetterTargetArn: !GetAtt AuftraegeDLQ.Arn
        maxReceiveCount: 3
Outputs:
  QueueUrl:
    Value: !Ref Auftraege
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

`!Ref` auf eine SQS-Queue liefert deren URL; `!GetAtt` liefert den ARN der Dead-Letter-Queue.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`python`):

```python
import boto3
from botocore.exceptions import ClientError
s3 = boto3.client("s3")
for b in s3.list_buckets()["Buckets"]:
    name = b["Name"]
    try:
        status = s3.get_bucket_versioning(Bucket=name).get("Status", "Nie aktiviert")
    except ClientError as e:
        status = "Fehler: " + e.response["Error"]["Code"]
    print(name, "->", status)
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Bei Buckets in anderen Regionen kann ein regionsspezifischer Client nötig sein.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Diagnose: Stack-Ereignisse nach `FAILED` filtern; die zeitlich erste fehlgeschlagene Ressource und ihren Statusgrund lesen; Ursache beheben (Syntax, Berechtigung der ausführenden Rolle, Region, Quote, Namenskonflikt). Dann: `delete-stack` und `wait stack-delete-complete`, Template mit `validate-template` prüfen, erneut `deploy`, bei Bedarf zuerst mit Change Set und in einer Testumgebung. Der Stack in `ROLLBACK\_COMPLETE` lässt sich nicht aktualisieren, nur löschen.

### Aufräumen

```bash
cd ~ && rm -rf oe10 && echo entfernt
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

1. In welcher Reihenfolge sucht die CLI nach Zugangsdaten, und warum sollte man auf Servern Rollen statt Schlüsseln nutzen?
2. Erklären Sie den Unterschied zwischen `--query` und `--filters` und nennen Sie je ein Beispiel.
3. Was ist Infrastructure as Code, und welche vier Vorteile hat es?
4. Worin unterscheiden sich CloudFormation und Terraform im Umgang mit dem Zustand?
5. Warum ist der Session Manager sicherer als SSH?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Befehlsparameter, Umgebungsvariablen, Profile (inklusive Identity Center), zuletzt Rollen der Umgebung (Instanzrolle, Ausführungsrolle). Rollen liefern temporäre Zugangsdaten, die automatisch rotieren; Schlüssel sind langlebig, können in Repositories oder Logs gelangen und müssen verwaltet werden.

**Kontrollfrage 2:** `--query` filtert die JSON-Antwort auf der Clientseite nach dem Abruf (JMESPath), zum Beispiel `--query 'Reservations[].Instances[].InstanceId'`. `--filters` wirkt serverseitig und reduziert, was AWS überhaupt zurückliefert, zum Beispiel `--filters Name=instance-state-name,Values=running`.

**Kontrollfrage 3:** Infrastruktur wird in versionierten Dateien beschrieben und automatisch ausgeführt. Vorteile: Wiederholbarkeit, Nachvollziehbarkeit (Versionsverwaltung), Geschwindigkeit, Möglichkeit zum vollständigen Auf- und Abbau ohne Handarbeit; auch Tests und Reviews werden möglich.

**Kontrollfrage 4:** CloudFormation: AWS verwaltet den Zustand im Stack, kein zusätzlicher Speicher nötig. Terraform: Der Anwender verwaltet die State-Datei, sollte sie in einem gesicherten Remote Backend (zum Beispiel S3) mit Sperre ablegen und vor unbefugtem Zugriff schützen.

**Kontrollfrage 5:** Kein offener Port 22/3389, keine Verteilung von SSH-Schlüsseln, Zugriff über IAM-Richtlinien steuerbar, jede Sitzung in CloudTrail und optional im Sitzungsprotokoll nachvollziehbar, MFA über die Anmeldung möglich.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 10, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

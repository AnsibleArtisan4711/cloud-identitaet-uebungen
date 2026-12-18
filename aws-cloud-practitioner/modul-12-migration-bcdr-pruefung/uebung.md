# Übung Modul 12: Migration, BCDR und Prüfungsvorbereitung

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 12.

## Hintergrund

Dieses Modul behandelt: Migrationstreiber und Strategie, 6R/7R Migrationsmuster, Migration Services, Backup-Grundlagen, Disaster Recovery Konzepte, BCDR-Governance, Prüfungsreview CLF-C02, Abschluss-Lab und Readiness. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe12`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie einen AWS-Backup-Plan (JSON und CLI), der stündlich sichert, 7 Tage aufbewahrt und alle Ressourcen mit dem Tag `Backup=stuendlich` auswählt.

### Aufgabe 7 (praktisch)

**Praxis:** Erweitern Sie das Python-Skript zur Strategiewahl um eine Regel, die Anwendungen mit Datenmengen über 10 TB der Strategie “Daten per Gerät oder DataSync vorab übertragen” zuordnet, und testen Sie sie mit drei Beispielen.

### Aufgabe 8 (praktisch)

**Praxis:** Schreiben Sie ein CloudFormation-Template für einen S3-Bucket mit Versionierung und Replikationshinweis (Tag), einen Alarm auf die Fehlermeldung Ihrer Wahl und prüfen Sie es mit `aws cloudformation validate-template`.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe12 && cd ~/oe12 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/12/oe12
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
cat > plan.json <<'EOT'
{"BackupPlanName":"stuendlich-7-tage","Rules":[{
 "RuleName":"stuendlich","TargetBackupVaultName":"tresor-prod",
 "ScheduleExpression":"cron(0 * * * ? *)",
 "StartWindowMinutes":60,"CompletionWindowMinutes":120,
 "Lifecycle":{"DeleteAfterDays":7}}]}
EOT
planid=$(aws backup create-backup-plan --backup-plan file://plan.json \
  --query BackupPlanId --output text)
cat > sel.json <<'EOT'
{"SelectionName":"stuendlich-tag",
 "IamRoleArn":"arn:aws:iam::123456789012:role/service-role/AWSBackupDefaultServiceRole",
 "ListOfTags":[{"ConditionType":"STRINGEQUALS",
   "ConditionKey":"Backup","ConditionValue":"stuendlich"}]}
EOT
aws backup create-backup-selection --backup-plan-id "$planid" \
  --backup-selection file://sel.json
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Der Tresor muss vorher existieren; Rolle und Konto sind Platzhalter.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
python3 - <<'EOT'
def strategie(a):
    if not a.get("genutzt", True): return "Retire"
    if a.get("tb", 0) > 10: return "Daten vorab per Geraet/DataSync, dann Rehost"
    return "Rehost"
for t in [{"name":"A","genutzt":False},{"name":"B","tb":25},{"name":"C","tb":1}]:
    print(t["name"], "->", strategie(t))
EOT
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die neue Regel steht vor der Standardregel, damit sie greift; die Ausgabe ist Retire, Gerät/DataSync und Rehost.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`yaml`):

```yaml
AWSTemplateFormatVersion: "2010-09-09"
Resources:
  Daten:
    Type: AWS::S3::Bucket
    Properties:
      VersioningConfiguration: {Status: Enabled}
      Tags: [{Key: Replikation, Value: geplant}]
  FehlerAlarm:
    Type: AWS::CloudWatch::Alarm
    Properties:
      AlarmName: bucket-4xx-fehler
      Namespace: AWS/S3
      MetricName: 4xxErrors
      Dimensions:
        - {Name: BucketName, Value: !Ref Daten}
        - {Name: FilterId, Value: Gesamt}
      Statistic: Sum
      Period: 300
      EvaluationPeriods: 1
      Threshold: 10
      ComparisonOperator: GreaterThanThreshold
      TreatMissingData: notBreaching
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Der Alarm nutzt die S3-Request-Metriken, die für den Bucket erst aktiviert sein müssen; ohne diese bleibt er ohne Daten. Die Prüfung erfolgt mit `aws cloudformation validate-template --template-body file://vorlage.yaml`. Ein einfacherer Alarm auf eine andere Metrik ist ebenfalls zulässig.

### Aufräumen

```bash
cd ~ && rm -rf oe12 && echo entfernt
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

1. Nennen Sie die sieben Migrationsmuster und erklären Sie in je einem Satz den Unterschied zwischen Rehost, Replatform und Refactor.
2. Welche drei Phasen beschreibt AWS für den Weg in die Cloud, und warum gehört eine Landing Zone in die zweite?
3. Warum ist Multi-AZ-Betrieb kein Ersatz für ein Backup? Nennen Sie ein Beispiel.
4. Erklären Sie RPO und RTO. Ein System darf höchstens 15 Minuten Daten verlieren und eine Stunde ausfallen. Welche Strategie passt am ehesten?
5. Ordnen Sie zu: Pilot Light, Warm Standby, Backup and Restore, Multi-Site Active/Active, jeweils nach Kosten (aufsteigend) und typischer Wiederherstellungszeit.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Retire, Retain, Rehost, Relocate, Repurchase, Replatform, Refactor. Rehost verschiebt unverändert (Lift and Shift), Replatform nimmt kleine Anpassungen vor, um verwaltete Dienste zu nutzen (zum Beispiel RDS statt eigener Datenbank), Refactor baut die Anwendung cloud-nativ neu auf.

**Kontrollfrage 2:** Assess (Bewertung), Mobilize (Mobilisierung), Migrate and Modernize. Die Landing Zone mit Konten, Netzwerk, Identitäten und Sicherheitsvorgaben muss stehen, bevor Anwendungen umziehen, sonst entstehen unkontrollierte Einzelumgebungen.

**Kontrollfrage 3:** Multi-AZ schützt vor dem Ausfall einer Zone, repliziert aber auch Fehler: Wird eine Tabelle versehentlich gelöscht, ist sie sofort auf allen Kopien weg. Ein Backup erlaubt die Rückkehr zu einem früheren Zustand.

**Kontrollfrage 4:** RPO ist die höchste tolerierte Datenverlustspanne, RTO die höchste tolerierte Ausfallzeit. Bei 15 Minuten RPO und einer Stunde RTO passt am ehesten Warm Standby (oder Pilot Light mit kontinuierlicher Datenreplikation, falls Hochfahren in unter einer Stunde gelingt); reines Backup and Restore reicht meist nicht.

**Kontrollfrage 5:** Aufsteigend nach Kosten: Backup and Restore (Stunden), Pilot Light (zehn Minuten bis Stunden), Warm Standby (Minuten), Multi-Site Active/Active (nahe null).

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 12, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

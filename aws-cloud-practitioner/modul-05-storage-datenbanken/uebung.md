# Übung Modul 05: Storage, Datenbanken und Datenplattformen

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 05.

## Hintergrund

Dieses Modul behandelt: S3 Grundlagen, S3 Storage Classes, S3 Security, EBS und Snapshots, EFS und FSx, RDS Grundlagen, DynamoDB Grundlagen, Analytics-Überblick. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe05`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie eine Lebenszyklusregel, die Objekte mit dem Präfix `backup/` nach 60 Tagen nach Glacier Instant Retrieval verschiebt und nach 3 Jahren löscht.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie die CLI-Befehle, um ein verschlüsseltes 50-GiB-gp3-Volume in `eu-central-1a` anzulegen, einen Snapshot zu erstellen und aus ihm ein Volume in `eu-central-1b` herzustellen.

### Aufgabe 8 (praktisch)

**Praxis:** Entwerfen Sie eine DynamoDB-Tabelle für Kundenbestellungen: Schlüssel, Beispiel-Item und eine Abfrage, die alle Bestellungen eines Kunden im Oktober 2026 liefert.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 3 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe05 && cd ~/oe05 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/05/oe05
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Lege das JSON-Dokument als `aufgabe6_1.json` an und prüfe die Syntax.

```bash
cat > aufgabe6_1.json <<'JEOF'
{
  "Rules": [{
    "ID": "backup-archiv",
    "Status": "Enabled",
    "Filter": {"Prefix": "backup/"},
    "Transitions": [{"Days": 60, "StorageClass": "GLACIER_IR"}],
    "Expiration": {"Days": 1095}
  }]
}
JEOF
python3 -m json.tool aufgabe6_1.json > /dev/null && echo 'JSON gueltig'
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
JSON gueltig
```

Angewendet mit `aws s3api put-bucket-lifecycle-configuration --bucket NAME --lifecycle-configuration file://regel.json`. Drei Jahre entsprechen 1095 Tagen.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
aws ec2 create-volume --availability-zone eu-central-1a \
  --size 50 --volume-type gp3 --encrypted
aws ec2 create-snapshot --volume-id vol-0123456789abcdef0
aws ec2 create-volume --availability-zone eu-central-1b \
  --snapshot-id snap-0123456789abcdef0 --volume-type gp3
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Das Volume aus dem verschlüsselten Snapshot ist wieder verschlüsselt. IDs sind Platzhalter und stammen aus den Ausgaben.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Partition Key `KundenId` (Text), Sort Key `Datum` im Format `JJJJ-MM-TT`, damit sich Bereiche sortieren lassen. Beispiel-Item:

Eingabe laut Musterlösung (`text`):

```text
{"KundenId":{"S":"K100"},"Datum":{"S":"2026-10-15"},"Summe":{"N":"59.90"}}
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Abfrage mit der Schlüsselbedingung `KundenId = :k AND Datum BETWEEN :a AND :b` und den Werten `:a` gleich `2026-10-01` und `:b` gleich `2026-10-31`. Das ist eine effiziente Schlüsselabfrage statt eines Scans.

### Aufräumen

```bash
cd ~ && rm -rf oe05 && echo entfernt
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

1. Erklären Sie den Unterschied zwischen Objekt-, Block- und Dateispeicher und ordnen Sie S3, EBS und EFS zu.
2. Welche S3-Storage-Class wählen Sie für (a) Daten mit unbekanntem Zugriffsmuster, (b) ein rechtlich vorgeschriebenes Zehn-Jahres-Archiv, (c) Backups, die selten, aber sofort gebraucht werden?
3. Nennen Sie vier Maßnahmen, einen S3-Bucket abzusichern.
4. Was ist der Unterschied zwischen Multi-AZ und Read Replica bei RDS? Wofür dient welche?
5. Wozu dient ein Partition Key in DynamoDB und warum sollte er viele verschiedene Werte haben?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Objektspeicher (S3): flache Struktur aus Schlüsseln, Zugriff über HTTP-API, unbegrenzt skalierbar. Blockspeicher (EBS): Festplatte für eine Instanz, vom Betriebssystem formatiert. Dateispeicher (EFS): gemeinsames Dateisystem mit Verzeichnissen für viele Rechner (NFS).

**Kontrollfrage 2:** \(a\) Intelligent-Tiering. (b) Glacier Deep Archive. (c) Standard-IA (oder Glacier Instant Retrieval bei noch selteneren Zugriffen).

**Kontrollfrage 3:** Zum Beispiel: Block Public Access, Zugriff über Policies mit Least Privilege, HTTPS erzwingen, Verschlüsselung (SSE-S3 oder SSE-KMS), Versioning, Object Lock, Protokollierung mit CloudTrail, Access Analyzer und Macie zur Überwachung.

**Kontrollfrage 4:** Multi-AZ: synchrone Standby-Instanz in anderer Zone für automatischen Failover (Ausfallsicherheit). Read Replica: asynchrone, lesbare Kopie zur Entlastung der Hauptinstanz bei Leseabfragen (Leistung), auch regionsübergreifend möglich.

**Kontrollfrage 5:** Der Partition Key bestimmt die Partition, auf der ein Item liegt. Viele verschiedene Werte verteilen die Last gleichmäßig; wenige Werte führen zu überlasteten Partitionen (Hot Partition) und Drosselung.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 05, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

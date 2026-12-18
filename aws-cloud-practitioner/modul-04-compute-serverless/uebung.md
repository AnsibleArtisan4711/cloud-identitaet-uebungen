# Übung Modul 04: Compute und Serverless Grundlagen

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 04.

## Hintergrund

Dieses Modul behandelt: EC2 Grundlagen, EC2 Pricing-Optionen, Auto Scaling, Elastic Load Balancing, Lambda Grundlagen, Container-Überblick, Elastic Beanstalk und App Runner, Compute-Fehlerbilder. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe04`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie eine Lambda-Funktion in Python, die einen Namen aus dem Ereignis liest und eine Begrüßung zurückgibt, und die CLI-Befehle zum Anlegen und Testen.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie das User-Data-Skript und die `run-instances`-Parameter, mit denen eine Instanz einen Webserver mit der Seite “Willkommen” startet. Welche Regel benötigt die Security Group?

### Aufgabe 8 (praktisch)

**Praxis:** Eine EC2-Instanz hinter einem ALB wird als `unhealthy` gemeldet. Beschreiben Sie Ihr Vorgehen und nennen Sie vier mögliche Ursachen. Nennen Sie außerdem die CLI-Befehle, mit denen Sie die Gesundheit der Ziele prüfen.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe04 && cd ~/oe04 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/04/oe04
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
cat > lambda_function.py <<'EOT'
def lambda_handler(event, context):
    name = event.get("name", "Welt")
    return {"statusCode": 200, "body": "Hallo " + name}
EOT
zip funktion.zip lambda_function.py
aws lambda create-function --function-name begruessung \
  --runtime python3.12 --handler lambda_function.lambda_handler \
  --zip-file fileb://funktion.zip \
  --role arn:aws:iam::123456789012:role/lambda-ausfuehrung
aws lambda invoke --function-name begruessung \
  --cli-binary-format raw-in-base64-out \
  --payload '{"name":"Max"}' antwort.json && cat antwort.json
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Der Handler liest `name` mit einem Standardwert, damit die Funktion auch ohne Eingabe funktioniert.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
cat > ud.sh <<'EOT'
#!/bin/bash
dnf install -y httpd
echo "Willkommen" > /var/www/html/index.html
systemctl enable --now httpd
EOT
aws ec2 run-instances --image-id ami-0123456789abcdef0 \
  --instance-type t3.micro --user-data file://ud.sh \
  --security-group-ids sg-0123456789abcdef0 --subnet-id subnet-0123456789abcdef0
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die Security Group braucht eine eingehende Regel für TCP Port 80 (HTTP), zum Beispiel aus dem Internet oder besser nur vom Load Balancer; für Wartung wäre Port 22 nur von der eigenen IP oder besser Session Manager.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Vorgehen: (1) `aws elbv2 describe-target-health --target-group-arn ...` zeigt Grund wie Timeout oder falschen Antwortcode. (2) Health-Check-Pfad und Port in der Target Group prüfen. (3) Security Group der Instanz: erlaubt sie den Load Balancer (Quelle: Security Group des ALB)? (4) Auf der Instanz prüfen, ob die Anwendung läuft und auf dem Port lauscht, Logs lesen. (5) `describe-instance-status`: bestehen die Statusprüfungen? Ursachen: falscher Pfad oder Port; Security Group blockiert; Anwendung nicht gestartet oder Absturz; Anwendung startet langsamer als der Check (Grace Period); Pfad verlangt Anmeldung und liefert 302/401; volles Dateisystem.

### Aufräumen

```bash
cd ~ && rm -rf oe04 && echo entfernt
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

1. Erklären Sie die Begriffe AMI, Instance Type und Key Pair mit je einem Satz.
2. Ordnen Sie dem Lastprofil das passende Preismodell zu: (a) Datenbank-Server rund um die Uhr für drei Jahre, (b) nächtliche, unterbrechbare Batch-Berechnung, (c) kurzer Test für zwei Tage, (d) Software mit sockelgebundener Lizenz.
3. Was bedeuten Minimum, Maximum und Desired Capacity einer Auto Scaling Group? Warum sollte das Minimum für Hochverfügbarkeit mindestens 2 sein?
4. Worin unterscheiden sich Application Load Balancer und Network Load Balancer? Nennen Sie für beide einen typischen Einsatz.
5. Nennen Sie drei Eigenschaften von AWS Lambda, die man bei der Entscheidung für oder gegen Lambda berücksichtigen sollte.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** AMI: Vorlage mit Betriebssystem und Software, aus der Instanzen starten. Instance Type: Hardware-Ausstattung (CPU, RAM, Netzwerk) und Familie. Key Pair: Schlüsselpaar für die Anmeldung, der private Teil bleibt beim Benutzer.

**Kontrollfrage 2:** \(a\) Savings Plan oder Reserved Instance mit drei Jahren; (b) Spot, weil unterbrechbar und günstig; (c) On-Demand, weil kurz und ohne Bindung; (d) Dedicated Host, weil die Lizenz an Sockel oder Kerne gebunden ist.

**Kontrollfrage 3:** Minimum: kleinste Zahl laufender Instanzen; Maximum: Obergrenze (auch Kostenschutz); Desired: aktuell angestrebte Zahl. Bei Minimum 1 ist die Anwendung unterbrochen, solange ein Ersatz startet; ab zwei Instanzen in zwei Zonen übersteht sie den Ausfall einer Instanz oder Zone.

**Kontrollfrage 4:** ALB: Schicht 7, HTTP/HTTPS, Routing nach Pfad oder Host, geeignet für Webanwendungen und Container-APIs. NLB: Schicht 4, TCP/UDP, sehr hohe Last und geringe Latenz, feste IP-Adressen, geeignet für Spiele oder nicht-HTTP-Protokolle.

**Kontrollfrage 5:** Zum Beispiel: maximal 15 Minuten Laufzeit; Abrechnung nach Aufrufen und Laufzeit (kostet nichts im Leerlauf); Kaltstarts können Latenz erzeugen; Skalierung ist automatisch, aber durch Kontingente begrenzt; AWS verwaltet Betriebssystem und Patches.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 04, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

# Übung Modul 01: Cloud-Grundlagen und AWS Architektur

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 01.

## Hintergrund

Dieses Modul behandelt: Cloud Computing Grundbegriffe, AWS Value Proposition, Deployment-Modelle, Service-Kategorien, Shared Responsibility Model, AWS Management Console, AWS Support- und Dokumentationsquellen, Cloud Adoption Denkweise. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe01`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie CLI-Befehle, die einen Bucket in Frankfurt anlegen, Block Public Access aktivieren und mit `get-public-access-block` prüfen.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie einen Befehl, der alle EC2-Instanzen eines Kontos mit `--query` nur mit ID und Zustand ausgibt.

### Aufgabe 8 (praktisch)

**Praxis:** Ein Webshop hat im Jahr 10 Server im Dauerbetrieb, zu Weihnachten kurzfristig 40. Begründen Sie in einem kurzen Text, warum Pay-as-you-go und Elastizität hier Vorteile bringen, und nennen Sie einen Gegenfall, in dem die Cloud nicht günstiger wäre.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe01 && cd ~/oe01 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/01/oe01
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
aws s3 mb s3://mein-lernbucket-2026-12345 --region eu-central-1
aws s3api put-public-access-block --bucket mein-lernbucket-2026-12345 \
  --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
aws s3api get-public-access-block --bucket mein-lernbucket-2026-12345
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die letzte Zeile bestätigt, dass alle vier Schalter auf `true` stehen.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
aws ec2 describe-instances \
  --query 'Reservations[].Instances[].{Id:InstanceId,State:State.Name}' \
  --output table
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Der Ausdruck wählt über zwei Listenebenen (Reservations und Instances) die Felder aus; `--output table` formatiert die Ausgabe lesbar.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Ohne Cloud müssten 40 Server das ganze Jahr vorgehalten werden, obwohl 30 davon nur wenige Wochen gebraucht werden (hohe CapEx, niedrige Auslastung). Mit Pay-as-you-go und Elastizität startet man die 30 zusätzlichen Server nur zu Spitzenzeiten und bezahlt nur diese Stunden. Gegenfall: Eine Anwendung mit konstant hoher, gut vorhersehbarer Auslastung kann im eigenen Rechenzentrum oder mit Reservierungen billiger sein; die Cloud bietet dann vor allem Geschwindigkeit, nicht Kostenvorteil.

### Aufräumen

```bash
cd ~ && rm -rf oe01 && echo entfernt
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

1. Erklären Sie in zwei Sätzen den Unterschied zwischen CapEx und OpEx und nennen Sie für jeden ein Beispiel.
2. Ordnen Sie zu, ob es sich um IaaS, PaaS oder SaaS handelt: Amazon EC2, AWS Elastic Beanstalk, Amazon Chime.
3. Ein Unternehmen darf Kundendaten nicht außerhalb des eigenen Hauses speichern, möchte aber die Analyse in der Cloud betreiben. Welches Deployment-Modell passt und welche AWS-Verbindungsmöglichkeiten kommen infrage?
4. Welche der folgenden Aufgaben liegt bei AWS, welche beim Kunden? (a) Austausch defekter Festplatten, (b) Patchen des Betriebssystems einer EC2-Instanz, (c) Verschlüsselung von Daten in S3, (d) Zutrittskontrolle zum Rechenzentrum.
5. Ordnen Sie den Anwendungsfällen einen Dienst zu: Foto-Archiv, relationale Datenbank ohne Wartung, Funktion nach Ereignis, Schlüsselverwaltung, DNS.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** CapEx sind einmalige Investitionen in Anlagegüter (Server kaufen), OpEx sind laufende Kosten (monatliche Rechnung für genutzte Cloud-Dienste). Die Cloud verschiebt Ausgaben von CapEx zu OpEx.

**Kontrollfrage 2:** EC2 ist IaaS, Elastic Beanstalk ist PaaS, Amazon Chime ist SaaS. Der Unterschied liegt darin, wie viel der Kunde betreibt: bei IaaS auch das Betriebssystem, bei PaaS nur den Code, bei SaaS nichts.

**Kontrollfrage 3:** Hybrid-Cloud. Die Verbindung kann per Site-to-Site VPN (über das Internet, verschlüsselt) oder AWS Direct Connect (dedizierte Leitung, stabilere Latenz) hergestellt werden. Die sensiblen Daten bleiben lokal.

**Kontrollfrage 4:** \(a\) AWS, (b) Kunde, (c) Kunde (Aktivierung und Schlüsselwahl; AWS stellt die Funktion bereit), (d) AWS. Faustregel: Alles unterhalb des Hypervisors und im Gebäude gehört AWS, Daten, Zugriffe und Konfiguration dem Kunden.

**Kontrollfrage 5:** Foto-Archiv: S3; relationale Datenbank: RDS; Funktion nach Ereignis: Lambda; Schlüsselverwaltung: KMS; DNS: Route 53.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 01, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

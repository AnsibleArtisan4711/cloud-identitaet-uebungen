# Übung Modul 02: Globale Infrastruktur und Bereitstellungsmodelle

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 02.

## Hintergrund

Dieses Modul behandelt: Regionen und Availability Zones, Edge Locations und CloudFront, Multi-AZ vs. Multi-Region, Service-Verfügbarkeit je Region, AWS Global Infrastructure Tools, Hybrid- und Cloud-Betriebsmodelle, Resilienz-Basics, Datenresidenz und Standortwahl. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe02`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie CLI-Befehle, die (a) alle Regionen auflisten und (b) die Zonen von Irland mit Name und Zustand anzeigen.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie eine SCP, die Aktionen außerhalb von `eu-central-1` verbietet (ohne globale Ausnahmen) und erläutern Sie, warum diese vereinfachte Fassung im Alltag Probleme verursachen kann.

### Aufgabe 8 (praktisch)

**Praxis:** Nennen Sie drei Single Points of Failure in einer Anwendung mit einem Webserver und einer Datenbank in einer Zone und beschreiben Sie, wie Sie jeden beseitigen.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 3 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe02 && cd ~/oe02 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/02/oe02
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
aws ec2 describe-regions --all-regions --query 'Regions[].RegionName'
aws ec2 describe-availability-zones --region eu-west-1 \
  --query 'AvailabilityZones[].{Zone:ZoneName,State:State}' --output table
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Lege das JSON-Dokument als `aufgabe7_1.json` an und prüfe die Syntax.

```bash
cat > aufgabe7_1.json <<'JEOF'
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Deny",
    "Action": "*",
    "Resource": "*",
    "Condition": {"StringNotEquals": {"aws:RequestedRegion": "eu-central-1"}}
  }]
}
JEOF
python3 -m json.tool aufgabe7_1.json > /dev/null && echo 'JSON gueltig'
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
JSON gueltig
```

Problem: Globale Dienste (IAM, Route 53, CloudFront, Billing) werden über Endpunkte in anderen Regionen angesprochen und würden blockiert; man muss sie über `NotAction` ausnehmen.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

\(1\) Der einzelne Webserver: mehrere Server in mehreren Zonen hinter einem Load Balancer mit Auto Scaling. (2) Die einzelne Datenbank: Multi-AZ-Betrieb mit automatischem Failover und zusätzlich Backups. (3) Die einzelne Zone: Subnetze und Ressourcen in mindestens zwei Zonen anlegen. Optional: der einzelne Load Balancer ist selbst über mehrere Zonen verteilt.

### Aufräumen

```bash
cd ~ && rm -rf oe02 && echo entfernt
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

1. Erklären Sie den Unterschied zwischen einer Region und einer Availability Zone und nennen Sie je ein Auswahlkriterium.
2. Warum wird in der CLI zusätzlich zur Zonenbezeichnung eine Zone-ID ausgegeben?
3. Ein Nutzer in Tokio ruft eine Seite auf, deren Ursprung in Frankfurt liegt. Beschreiben Sie den Ablauf mit CloudFront bei Cache Hit und Cache Miss.
4. Nennen Sie je einen Fall, in dem Multi-AZ genügt, und einen, in dem Multi-Region sinnvoll ist.
5. Wofür stehen RTO und RPO? Was ist bei einer asynchronen Replikation das Risiko?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Eine Region ist ein geografisches Gebiet mit mehreren Zonen (Kriterien: Compliance, Latenz, Kosten, Dienstverfügbarkeit). Eine Availability Zone ist ein oder mehrere Rechenzentren in einer Region (Kriterium: Ausfallsicherheit durch Verteilung auf mehrere Zonen).

**Kontrollfrage 2:** Die Zonennamen werden pro Konto zufällig auf physische Zonen abgebildet. Die Zone-ID ist konto-übergreifend eindeutig und ermöglicht die Abstimmung zwischen Konten.

**Kontrollfrage 3:** Cache Hit: Die nächste Edge Location liefert die Datei sofort. Cache Miss: Die Edge Location holt die Datei vom Ursprung in Frankfurt, speichert sie für die Dauer der TTL und liefert sie aus; spätere Nutzer in der Nähe erhalten sie aus dem Cache.

**Kontrollfrage 4:** Multi-AZ genügt für die meisten Anwendungen, die den Ausfall eines Rechenzentrums überstehen müssen (etwa ein interner Webshop). Multi-Region lohnt bei geschäftskritischen Systemen, die einen Regionsausfall überstehen müssen, oder bei weltweit verteilten Nutzern.

**Kontrollfrage 5:** RTO ist die maximal tolerierte Wiederherstellungszeit, RPO der maximal tolerierte Datenverlust (zeitlich). Bei asynchroner Replikation können die letzten Änderungen verloren gehen, wenn die Quelle ausfällt, bevor sie repliziert wurden.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 02, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

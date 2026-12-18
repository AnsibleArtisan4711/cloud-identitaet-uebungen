# Übung Modul 06: Netzwerk, Connectivity und Content Delivery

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 06.

## Hintergrund

Dieses Modul behandelt: VPC Grundlagen, Subnetze und Routing, Internet Gateway und NAT Gateway, Security Groups und NACLs, VPC Endpoints, DNS mit Route 53, Hybrid Connectivity, Netzwerk-Troubleshooting. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe06`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie die CLI-Befehle für eine VPC `10.10.0.0/16` mit je einem öffentlichen und privaten Subnetz in zwei Zonen (vier Subnetze).

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie Security-Group-Regeln für eine Drei-Schichten-Anwendung: ALB (HTTPS aus dem Internet), Anwendung (Port 8080 nur vom ALB), Datenbank (Port 5432 nur von der Anwendung).

### Aufgabe 8 (praktisch)

**Praxis:** Ein Server im privaten Subnetz kann `aws s3 ls` nicht ausführen (Timeout). Beschreiben Sie Ihre Fehlersuche und nennen Sie mindestens vier mögliche Ursachen sowie zwei Lösungswege.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 2 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe06 && cd ~/oe06 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/06/oe06
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
V=$(aws ec2 create-vpc --cidr-block 10.10.0.0/16 --query Vpc.VpcId --output text)
for spec in "10.10.1.0/24 eu-central-1a" "10.10.2.0/24 eu-central-1b" \
            "10.10.11.0/24 eu-central-1a" "10.10.12.0/24 eu-central-1b"; do
  set -- $spec
  aws ec2 create-subnet --vpc-id $V --cidr-block $1 --availability-zone $2
done
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die ersten beiden Subnetze werden öffentlich (Internet Gateway, Route, öffentliche Routing-Tabelle zuordnen), die anderen beiden privat (eigene Tabelle, ggf. NAT Gateway).

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
aws ec2 authorize-security-group-ingress --group-id $SG_ALB \
  --protocol tcp --port 443 --cidr 0.0.0.0/0
aws ec2 authorize-security-group-ingress --group-id $SG_APP \
  --protocol tcp --port 8080 --source-group $SG_ALB
aws ec2 authorize-security-group-ingress --group-id $SG_DB \
  --protocol tcp --port 5432 --source-group $SG_APP
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

Die Verweise auf Security Groups statt IP-Bereiche bleiben gültig, auch wenn Server wechseln.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Vorgehen: Fehlermeldung und Region prüfen; Route zum Ziel prüfen (NAT Gateway oder Gateway Endpoint für S3 in der Tabelle des Subnetzes?); NACL in beiden Richtungen; ausgehende Regeln der Security Group; Rolle der Instanz hat S3-Recht (sonst AccessDenied statt Timeout); Flow Logs und Reachability Analyzer. Ursachen: fehlende Route zum NAT Gateway; NAT Gateway im falschen (privaten) Subnetz; Gateway Endpoint nicht der Routing-Tabelle zugeordnet; NACL blockiert; Security Group verbietet ausgehend; falscher Endpoint-Name oder fehlendes privates DNS. Lösungen: Gateway Endpoint für S3 anlegen und der Tabelle zuordnen (kostenlos und privat) oder NAT Gateway im öffentlichen Subnetz mit Route einrichten.

### Aufräumen

```bash
cd ~ && rm -rf oe06 && echo entfernt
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

1. Erklären Sie, woran man ein öffentliches von einem privaten Subnetz unterscheidet.
2. Wie viele nutzbare Adressen hat ein `/24`-Subnetz in AWS und warum?
3. Nennen Sie fünf Unterschiede zwischen Security Group und Network ACL.
4. Wozu dient ein NAT Gateway, wo muss es stehen, und welches Risiko entsteht bei nur einem einzigen für zwei Zonen?
5. Was ist der Unterschied zwischen Gateway Endpoint und Interface Endpoint? Für welche Dienste gibt es Gateway Endpoints?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Ein Subnetz ist öffentlich, wenn seine Routing-Tabelle eine Route `0.0.0.0/0` zu einem Internet Gateway enthält (und die Ressourcen eine öffentliche Adresse haben). Ohne diese Route ist es privat.

**Kontrollfrage 2:** 251, denn AWS reserviert in jedem Subnetz fünf Adressen: Netzwerkadresse, VPC-Router, DNS, reserviert für künftige Nutzung und Broadcast-Adresse.

**Kontrollfrage 3:** Ebene (Schnittstelle gegen Subnetz), Regeltyp (nur Allow gegen Allow und Deny), Zustand (stateful gegen stateless), Auswertung (alle Regeln gegen nummerierte Reihenfolge), Quelle kann eine Security Group sein (nur bei SG), Standard (eingehend verboten gegen Standard-NACL erlaubt alles).

**Kontrollfrage 4:** Es ermöglicht ausgehenden Internetzugang für private Subnetze, ohne Erreichbarkeit von außen. Es muss in einem öffentlichen Subnetz stehen (mit Elastic IP). Mit nur einem NAT Gateway ist eine Zone Single Point of Failure: Fällt sie aus, verlieren die Server der anderen Zone ihren ausgehenden Zugang; zudem fällt Zonen-übergreifender Datenverkehr an.

**Kontrollfrage 5:** Gateway Endpoint: Eintrag in der Routing-Tabelle, kostenlos, nur für S3 und DynamoDB. Interface Endpoint: Netzwerkschnittstelle mit privater IP (PrivateLink), für viele Dienste und eigene Angebote, kostenpflichtig, mit Security Group.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 06, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

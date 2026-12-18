# Übung Modul 03: Identität, Zugriff und Account-Struktur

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 03.

## Hintergrund

Dieses Modul behandelt: Root User und Account-Schutz, IAM Users, Groups und Roles, Policies und Berechtigungen, Least Privilege, MFA und Passwortregeln, AWS Organizations, IAM Identity Center, Zugriffs-Troubleshooting. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe03`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Schreiben Sie eine Policy, die nur das Lesen von Objekten im Bucket `berichte-2026` erlaubt und nur über HTTPS gilt.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie CLI-Befehle, die eine Gruppe `auswertung` anlegen, ihr die AWS-Policy `ReadOnlyAccess` geben und den Benutzer `bernd` aufnehmen.

### Aufgabe 8 (praktisch)

**Praxis:** Ein Benutzer erhält `AccessDenied` beim Aufruf von `aws ec2 describe-instances`. Beschreiben Sie Schritt für Schritt, wie Sie vorgehen, und nennen Sie mindestens vier mögliche Ursachen.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 3 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe03 && cd ~/oe03 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/03/oe03
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Lege das JSON-Dokument als `aufgabe6_1.json` an und prüfe die Syntax.

```bash
cat > aufgabe6_1.json <<'JEOF'
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Action": "s3:GetObject",
    "Resource": "arn:aws:s3:::berichte-2026/*",
    "Condition": {"Bool": {"aws:SecureTransport": "true"}}
  }]
}
JEOF
python3 -m json.tool aufgabe6_1.json > /dev/null && echo 'JSON gueltig'
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
JSON gueltig
```

Zum Auflisten des Buckets bräuchte man zusätzlich `s3:ListBucket` auf dem Bucket-ARN.

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Beispiellösung:

Eingabe laut Musterlösung (`bash`):

```bash
aws iam create-group --group-name auswertung
aws iam attach-group-policy --group-name auswertung \
  --policy-arn arn:aws:iam::aws:policy/ReadOnlyAccess
aws iam add-user-to-group --user-name bernd --group-name auswertung
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Vorgehen: (1) Fehlermeldung genau lesen (implizit oder ausdrücklich?). (2) `aws sts get-caller-identity`: richtige Identität und richtiges Konto? (3) Policies der Identität prüfen und mit dem Policy Simulator `ec2:DescribeInstances` testen. (4) SCP, Permissions Boundary und Bedingungen prüfen. (5) CloudTrail-Ereignis ansehen. Mögliche Ursachen: keine Erlaubnis in der Policy; SCP verbietet EC2 oder die Region; Permissions Boundary; falsches Profil oder falsches Konto; Bedingung wie MFA oder IP nicht erfüllt; Anfrage in einer nicht aktivierten Region.

### Aufräumen

```bash
cd ~ && rm -rf oe03 && echo entfernt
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

1. Nennen Sie drei Schutzmaßnahmen für den Root User und zwei Aufgaben, für die er notwendig ist.
2. Erklären Sie den Unterschied zwischen IAM-Benutzer und IAM-Rolle. Warum sind temporäre Zugangsdaten sicherer?
3. Welche Bestandteile hat eine Policy-Anweisung? Was bedeutet “impliziter Deny” und warum überstimmt ein ausdrückliches Deny jedes Allow?
4. Eine SCP in einer OU verbietet `ec2:*`; im Konto hat ein Administrator `Action: *`. Darf er EC2 nutzen? Begründen Sie.
5. Was ist der Unterschied zwischen einer Identity-based und einer Resource-based Policy? Nennen Sie ein Beispiel für beide.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Schutz: MFA aktivieren (am besten Sicherheitsschlüssel), keine Zugriffsschlüssel anlegen, langes einzigartiges Passwort und geschütztes Gruppenpostfach, Alarm bei Anmeldung. Aufgaben: Schließen des eigenen Kontos, Ändern der Root-Einstellungen, Wiederherstellen von IAM-Rechten, Aktivieren des Billing-Zugriffs für IAM.

**Kontrollfrage 2:** Ein Benutzer hat langlebige Zugangsdaten (Passwort, Schlüssel); eine Rolle hat keine eigenen und wird angenommen, wobei STS temporäre Zugangsdaten ausstellt. Ein gestohlenes temporäres Token ist nur kurz nutzbar, ein Schlüssel dagegen unbegrenzt, bis jemand ihn bemerkt.

**Kontrollfrage 3:** Bestandteile: Effect, Action, Resource, optional Condition (und Principal bei Resource-based). Impliziter Deny: Ohne ausdrückliche Erlaubnis ist alles verboten. Ein ausdrückliches Deny gewinnt immer, damit Sicherheitsvorgaben nicht durch zusätzliche Erlaubnisse ausgehebelt werden können.

**Kontrollfrage 4:** Nein. Die SCP ist eine Obergrenze; was sie verbietet, kann keine Policy im Konto erlauben, auch nicht Administratorrechte.

**Kontrollfrage 5:** Identity-based hängt an einer Identität (Benutzer, Gruppe, Rolle) und sagt, was sie darf, zum Beispiel `AmazonS3ReadOnlyAccess` an einer Rolle. Resource-based hängt an einer Ressource und enthält einen Principal, zum Beispiel eine Bucket-Policy, die einem anderen Konto Lesezugriff gibt.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 03, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

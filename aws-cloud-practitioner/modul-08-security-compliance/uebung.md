# Übung Modul 08: Security, Compliance und Governance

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

Siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md). Skript des Moduls 08.

## Hintergrund

Dieses Modul behandelt: Security-by-Design, Verschlüsselung und KMS, Secrets Management, Threat Detection, Security Hub, Compliance Programme, Governance mit Policies, Security-Troubleshooting. Die Übung führt durch die praktischen Aufgaben am Kapitelende des Skripts; die Wissensfragen stehen als Kontrollfragen mit Musterlösung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Musterlösung** | Lösungsvorschlag des Skripts; andere Wege sind möglich |
| **Nicht ausgeführt** | im Container nicht verfügbar; Schritt aus dem Skript übernommen |

## Material

Arbeitsordner `~/oe08`.

## Aufgabe

### Aufgabe 6 (praktisch)

**Praxis:** Legen Sie per CLI einen Kundenschlüssel mit Alias an, aktivieren Sie die Rotation und stellen Sie einen Bucket auf Standardverschlüsselung mit diesem Schlüssel um.

### Aufgabe 7 (praktisch)

**Praxis:** Schreiben Sie eine SCP, die jede Aktion des Root Users in Mitgliedskonten verbietet und das Abschalten von GuardDuty untersagt. Erläutern Sie, wo sie wirkt und wo nicht.

### Aufgabe 8 (praktisch)

**Praxis:** Ein Upload in einen KMS-verschlüsselten Bucket scheitert mit `AccessDenied`. Beschreiben Sie Ihre Analyse mit Befehlen und nennen Sie vier mögliche Ursachen.

## Schritt für Schritt

*Erstellt am 18.12.2026. JSON-Dokumente wurden auf gültige Syntax geprüft; AWS-Konsole und AWS CLI wurden nicht ausgeführt (kein AWS-Konto im Container). Ausgeführt wurden 3 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Lege einen Arbeitsordner an. Es gab im Container kein AWS-Konto und keine AWS CLI; Konsolen- und CLI-Schritte wurden nicht ausgeführt. JSON-Dokumente wurden auf gültige Syntax geprüft.

```bash
mkdir -p ~/oe08 && cd ~/oe08 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/tmp/lsw/08/oe08
```

### Aufgabe 6

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Eingabe laut Musterlösung (`bash`):

```bash
KEY=$(aws kms create-key --query KeyMetadata.KeyId --output text)
aws kms create-alias --alias-name alias/daten --target-key-id $KEY
aws kms enable-key-rotation --key-id $KEY
aws s3api put-bucket-encryption --bucket mein-lernbucket-2026-12345 \
  --server-side-encryption-configuration '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"aws:kms","KMSMasterKeyID":"alias/daten"}}]}'
```

*[nicht ausgeführt]* Nicht ausgeführt: Es gab im Container kein AWS-Konto und keine AWS CLI

### Aufgabe 7

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Lege das JSON-Dokument als `aufgabe7_1.json` an und prüfe die Syntax.

```bash
cat > aufgabe7_1.json <<'JEOF'
{
  "Version": "2012-10-17",
  "Statement": [
    {"Sid": "KeinRoot", "Effect": "Deny", "Action": "*", "Resource": "*",
     "Condition": {"StringLike": {"aws:PrincipalArn": "arn:aws:iam::*:root"}}},
     {"Sid": "GuardDutyAn", "Effect": "Deny",
     "Action": ["guardduty:DeleteDetector", "guardduty:DisassociateFromMasterAccount",
                "guardduty:UpdateDetector"],
     "Resource": "*"}
  ]
}
JEOF
python3 -m json.tool aufgabe7_1.json > /dev/null && echo 'JSON gueltig'
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
JSON gueltig
```

Wirkung: in den Mitgliedskonten der OU, an die die SCP gehängt ist, auch für Administratoren. Nicht wirksam: im Verwaltungskonto der Organisation (SCPs gelten dort nicht) und für Aktionen, die die SCP nicht nennt. Hinweis: Wer Root-Aufgaben in Mitgliedskonten doch braucht, nutzt die zentrale Verwaltung des Root-Zugriffs über das Verwaltungskonto; die SCP sollte vor dem Einsatz in einer Test-OU geprüft werden.

### Aufgabe 8

Arbeite die Aufgabe in den folgenden Schritten ab. Die Befehle und Dokumente stammen aus der Musterlösung des Skripts. Führe sie nur in einem eigenen Übungskonto aus und beachte mögliche Kosten.

Analyse: (1) `aws sts get-caller-identity`, richtige Rolle? (2) CloudTrail: Welche Aktion scheitert, S3 oder KMS (`aws cloudtrail lookup-events --lookup-attributes AttributeKey=EventName,AttributeValue=GenerateDataKey`)? (3) Key Policy mit `aws kms get-key-policy --key-id ... --policy-name default` prüfen. (4) Policy Simulator für `kms:GenerateDataKey`. (5) SCPs, Endpunkt-Richtlinien und Bucket-Policy prüfen. Ursachen: Key Policy erlaubt die Rolle nicht; IAM-Rolle hat keine KMS-Rechte; SCP verbietet die KMS-Aktion oder Region; Schlüssel deaktiviert oder zur Löschung vorgemerkt; Bucket-Policy verlangt eine andere Verschlüsselung; Schlüssel in einer anderen Region.

### Aufräumen

```bash
cd ~ && rm -rf oe08 && echo entfernt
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

1. Erklären Sie Defense in Depth und nennen Sie fünf Schutzschichten einer AWS-Umgebung.
2. Worin unterscheiden sich AWS-eigene, AWS-verwaltete und vom Kunden verwaltete KMS-Schlüssel? Wann wählt man den Kundenschlüssel?
3. Wann nimmt man Secrets Manager, wann den Parameter Store? Nennen Sie einen Vorteil der Rotation.
4. Ordnen Sie zu: (a) Kryptomining auf einer Instanz erkennen, (b) Schwachstellen in einem Container-Image finden, (c) personenbezogene Daten in S3 aufspüren, (d) Ergebnisse mehrerer Dienste zentral prüfen, (e) SOC-Bericht von AWS herunterladen.
5. Warum bedeutet ein ISO-27001-Zertifikat von AWS nicht automatisch, dass die eigene Anwendung konform ist?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Kontrollfrage 1:** Mehrere unabhängige Schutzschichten, sodass der Ausfall einer Schicht nicht zum Totalschaden führt. Schichten: Identität und Zugriff (IAM, MFA), Netzwerk (VPC, Security Groups, NACLs, WAF), Rechenressourcen (Patches, Inspector), Daten (Verschlüsselung, Backups), Erkennung und Reaktion (CloudTrail, GuardDuty, Security Hub).

**Kontrollfrage 2:** AWS-eigene: für Dienste intern, unsichtbar. AWS-verwaltete: im Konto sichtbar, Rotation und Richtlinie von AWS. Kundenverwaltet: volle Kontrolle über Key Policy, Rotation, Löschung und Nutzungsnachweis. Kundenschlüssel wählt man bei Nachweispflichten, feingranularer Zugriffskontrolle, kontoübergreifender Nutzung oder Trennung nach Datenklassen.

**Kontrollfrage 3:** Secrets Manager für Zugangsdaten mit automatischer Rotation (zum Beispiel Datenbank), kostet pro Geheimnis. Parameter Store für Konfigurationen und einfache verschlüsselte Werte (SecureString), Standardstufe kostenlos. Rotation begrenzt den Schaden gestohlener Zugangsdaten, weil sie nur eine begrenzte Zeit gültig sind.

**Kontrollfrage 4:** \(a\) GuardDuty, (b) Inspector, (c) Macie, (d) Security Hub, (e) AWS Artifact.

**Kontrollfrage 5:** Das Zertifikat belegt die Kontrollen von AWS für die Infrastruktur und die abgedeckten Dienste (Sicherheit *der* Cloud). Konfiguration, Daten, Zugriffsrechte und Prozesse des Kunden (Sicherheit *in* der Cloud) muss der Kunde selbst absichern und belegen; außerdem muss der genutzte Dienst im Geltungsbereich liegen.

**Aufgabe 6:** siehe Schritte oben.

**Aufgabe 7:** siehe Schritte oben.

**Aufgabe 8:** siehe Schritte oben.

</details>

## Erweiterungen

- Wiederhole die Aufgabe mit anderen Beispieldaten.
- Schreibe die Schritte als Checkliste für dich auf.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 08, Übungsaufgaben und Lösungen.
- Aufgaben und Musterlösungen am Ende des Kapitels in `skript.md`.

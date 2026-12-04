# Werkzeuge einrichten (P28)

*Erstellt am 04.12.2026. Die Installationsschritte wurden nicht auf deinem System ausgeführt.*

## Für Teil A (Modell)

Ubuntu (VM oder WSL) mit `python3`, PyJWT und cryptography:

```bash
sudo apt update
sudo apt install python3 python3-venv
python3 -m venv ~/p28-venv
source ~/p28-venv/bin/activate
pip install pyjwt cryptography
```

Die Azure CLI ist freiwillig; ohne sie überspringen die Skripte die Befehlsprüfung. Die Skripte arbeiten nur unter `/tmp/p28` und räumen selbst auf.

Test:

```bash
cd 01-entra-id-aufbau
bash aufbau.sh
```

## Für Teil B (Test-Tenant, freiwillig)

```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
Connect-MgGraph -Scopes "User.Read.All"
Get-MgContext
Disconnect-MgGraph
```

Nur ein eigener **Test-Tenant**, Testbenutzer mit Präfix `test-`, keine echten Daten. Welche Funktionen deine Lizenz freischaltet, vorher bei Microsoft prüfen.

## Aufräumen

Testobjekte im Tenant löschen; `deactivate` und bei Bedarf `rm -rf ~/p28-venv`.

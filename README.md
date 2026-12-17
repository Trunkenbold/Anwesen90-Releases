# Anwesen 90 · Am Mühlenhof

**Version 1.0.1** bringt automatische Updates. Spielinhalte und Spielregeln bleiben unverändert.

[Windows x64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.0.1/Anwesen90-1.0.1-windows-x64.zip) · [Raspberry Pi / Linux ARM64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.0.1/Anwesen90-1.0.1-linux-arm64.zip)

Für die Installation genügt das ZIP deiner Plattform. Die Dateien „Source code“ enthalten kein Spiel.

## Wechsel von 1.0.0

Beende das Spiel. Sichere zur Vorsicht deinen Profilordner und behalte den alten Programmordner. Entpacke die neue Version einmalig in einen **neuen, beschreibbaren Ordner**. Beim Start mit demselben Benutzerkonto übernimmt das Spiel deine bisherigen Spielstände und Einstellungen. Stelle vorhandene Verknüpfungen und Autostart auf den neuen Starter um.

## Windows x64

1. Lade das Windows-ZIP herunter und wähle per Rechtsklick **Alle extrahieren**.
2. Öffne den entpackten Ordner und starte **anwesen90.exe** neben dem Ordner `game`. Lass den gesamten Ordner zusammen.
3. Öffne die Einstellungen im Spiel. Unter **Updates** siehst du die installierte Version und den Status.

Windows kann einen unbekannten Herausgeber melden. Die Pakete sind mit Ed25519 signiert, die EXE hat kein Authenticode-Zertifikat. Dein Profil liegt unter `%APPDATA%\Godot\app_userdata\Anwesen 90`.

## Raspberry Pi / Linux ARM64

Benötigt wird ein 64-Bit-ARM-System mit grafischer Oberfläche. Öffne im Downloadordner ein Terminal und führe als normaler Benutzer aus:

```sh
unzip Anwesen90-1.0.1-linux-arm64.zip -d "$HOME/Anwesen90-1.0.1"
cd "$HOME/Anwesen90-1.0.1"
```

**Bereits installiert?** Öffne ein Terminal im entpackten Spielordner neben `run.sh`. Für Version 1.0.1 lädst du das [Installationsskript](https://raw.githubusercontent.com/Trunkenbold/Anwesen90-Releases/bb116db384c351f1531aebcba58758717f7b0522/install.sh) einmalig nach. Führe diesen Block ohne sudo aus:

```sh
curl -fsSL 'https://raw.githubusercontent.com/Trunkenbold/Anwesen90-Releases/bb116db384c351f1531aebcba58758717f7b0522/install.sh' -o install.sh &&
echo '2dfe61c1dcc06cd7260fe493bc04cf5f0b9594f21b3bf21e320ca42e93cf8778  install.sh' | sha256sum -c - &&
sh install.sh
```

Starte das Spiel per Doppelklick auf **Anwesen 90** auf dem Desktop. Falls gefragt, wähle „Start erlauben“. Lass den Spielordner am selben Ort. Bei späteren Paketen mit enthaltenem Skript reicht nach dem Entpacken `sh install.sh`. Das Profil liegt standardmäßig unter `~/.local/share/godot/app_userdata/Anwesen 90`. Die ARM64-Dateien wurden geprüft. Der Test auf echter Raspberry-Pi-Hardware steht noch aus.

## Künftige Updates

Der Starter prüft beim Start und alle sechs Stunden auf stabile Versionen. Du brauchst kein GitHub-Konto. Das Spiel funktioniert offline. Sobald ein Update bereitsteht, beende das Spiel regulär. Der Starter prüft Signatur und Prüfsumme, sichert das Profil und startet die neue Version automatisch. Bei fehlgeschlagenem Probestart stellt er den vorherigen Stand wieder her. Nach einem Stromausfall öffne denselben Starter erneut.

## Integrität

Die jeweils passende `.zip.sig` findest du bei den [Release-Dateien](https://github.com/Trunkenbold/Anwesen90-Releases/releases/tag/anwesen90-v1.0.1). Für die Erstinstallation kannst du die SHA-256-Prüfsumme mit `Get-FileHash` in PowerShell oder `sha256sum` unter Linux vergleichen.

| Paket | SHA-256 |
| --- | --- |
| Windows x64 | `623e7dba7a2a543e07d0c87401bfa8e78f04727bf11e6be5e8beed5aa7617e91` |
| Linux ARM64 | `31131902be0a762dba7e99b21bcee366c9f1e783eed673e758ec1857dff5dea8` |

Öffentlicher Ed25519-Schlüssel · `hO+BIVlIve220W79ZOZDy24aGLCexS03iEqQMIekpqg=`

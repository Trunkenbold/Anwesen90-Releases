# Anwesen 90 · Am Mühlenhof

**Version 1.1.1** · Führe deine Familie durch vier Jahreszeiten und halte den Mühlenhof 90 Echtzeittage am Leben.

[Windows x64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.1.1/Anwesen90-1.1.1-windows-x64.zip) · [Raspberry Pi / Linux ARM64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.1.1/Anwesen90-1.1.1-linux-arm64.zip)

## Neu in Anwesen 90 · 1.1.1

- Beim Start begrüßt dich der Mühlenhof für etwa zehn Sekunden.
- Hausuhr, Spielleiste und Menü zeigen die Ortszeit deines Geräts, auch in der Pause. Für Aufträge gilt weiterhin die Spielzeit.
- Wenn du zwischen Hof und Herrenhaus wechselst, bleiben die Familienmitglieder an ihrem Arbeitsplatz. Wer unterwegs ist, geht auch außerhalb deiner Ansicht weiter.

## Automatisch von 1.0.1 oder 1.1.0 aktualisieren

1. Starte die bisherige Version mit Internet über **anwesen90.exe** im Hauptordner oder **run.sh** auf dem Pi. Ein vorhandenes Desktop-Symbol funktioniert weiter.
2. Öffne **Einstellungen** und scrolle zu **Updates**. Warte, bis das Update geprüft ist und der automatische Neustart angekündigt wird.
3. Beende das Spiel über **Zum Desktop**. Der Starter sichert das Profil und öffnet die neue Version. Prüfe danach in den Einstellungen, ob **1.1.1** angezeigt wird.

Die Prüfung erfolgt beim Start und alle sechs Stunden. Das Spiel bleibt offline nutzbar. Pausiere vor längeren Unterbrechungen, da die Spielzeit sonst weiterläuft.

## Neuinstallation oder Wechsel von 1.0.0

Wähle die ZIP-Datei deiner Plattform. Die automatisch erzeugten „Source code“-Archive enthalten kein Spiel. Version 1.0.0 benötigt einmalig die manuelle Installation. Beende das Spiel, sichere deinen Profilordner und behalte den bisherigen Programmordner. Entpacke die neue Version in einen eigenen, beschreibbaren Ordner. Das Spiel verwendet dein bisheriges Profil, wenn du mit demselben Benutzerkonto startest.

## Windows x64

1. Klicke mit der rechten Maustaste auf das ZIP und wähle **Alle extrahieren**.
2. Starte **anwesen90.exe** im entpackten Hauptordner. Lass den Ordner `game` und die übrigen Dateien zusammen.
3. Unter **Menü → Erste Schritte** kannst du dir die wichtigsten Orte zeigen lassen.

Dein Profil liegt unter `%APPDATA%\Godot\app_userdata\Anwesen 90`. Windows kann einen unbekannten Herausgeber melden. Die ZIP-Dateien sind mit Ed25519 signiert. Die EXE hat kein Authenticode-Zertifikat.

## Raspberry Pi / Linux ARM64

Auf einem 64-Bit-ARM-System mit grafischer Oberfläche öffnest du ein Terminal im Downloadordner. Führe diese Befehle als normaler Benutzer ohne sudo aus.

```sh
unzip Anwesen90-1.1.1-linux-arm64.zip -d "$HOME/Anwesen90-1.1.1"
cd "$HOME/Anwesen90-1.1.1"
sh install.sh
```

Starte das Spiel über **Anwesen 90** auf dem Desktop. Falls gefragt, wähle „Start erlauben“. Alternativ funktioniert `./run.sh` im Spielordner. Lass den Ordner an seinem Platz. Dein Profil liegt standardmäßig unter `~/.local/share/godot/app_userdata/Anwesen 90`.

Bei einem automatischen Update von 1.0.1 oder 1.1.0 bleibt die bisherige Verknüpfung gültig. Falls sie fehlt, speichere das [Installationsskript](https://raw.githubusercontent.com/Trunkenbold/Anwesen90-Releases/main/install.sh) neben dem ursprünglichen `run.sh` und führe dort `sh install.sh` aus.

Die ARM64-Architektur und das Installationsskript wurden geprüft. Der Test auf echter Raspberry-Pi-Hardware steht aus.

## Wiederherstellung und Prüfsummen

Der Starter prüft Signatur und Prüfsumme vor dem Wechsel. Scheitert der Probestart, kehrt er zur vorherigen Version zurück. Öffne nach einer Unterbrechung denselben Starter erneut. Bewahre die Sicherungen neben dem Profilordner auf.

Für die erste Installation kannst du die SHA-256-Werte mit `Get-FileHash` in PowerShell oder `sha256sum` unter Linux vergleichen. Die zugehörigen Signaturdateien stehen unter [Release 1.1.1](https://github.com/Trunkenbold/Anwesen90-Releases/releases/tag/anwesen90-v1.1.1).

| Paket | SHA-256 |
| --- | --- |
| Windows x64 | `d238837eba02d1705efe8998c0a5ba68b9a68f9a446f8c960ff709a9aaacd615` |
| Linux ARM64 | `659ec496165018322aeacb82710976cc846220f2199432ea1417f436089b8a22` |

Öffentlicher Ed25519-Schlüssel · `hO+BIVlIve220W79ZOZDy24aGLCexS03iEqQMIekpqg=`

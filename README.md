# Anwesen 90 · Am Mühlenhof

**Version 1.2.1** · Führe deine Familie durch vier Jahreszeiten und halte den Mühlenhof 90 Echtzeittage am Leben.

[Windows x64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.2.1/Anwesen90-1.2.1-windows-x64.zip) · [Raspberry Pi / Linux ARM64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.2.1/Anwesen90-1.2.1-linux-arm64.zip)

## Neu in Anwesen 90 · 1.2.1

Nach einem geprüften Download bietet der Starter ab 1.2.1 „Jetzt neu starten“ oder „Später“ an. Unter Einstellungen kannst du das Angebot erneut öffnen. Auch beim normalen Beenden wird das Update installiert und das Spiel neu gestartet.

Alle elf Bereiche sind ohne Menü erreichbar. Tippe auf die Türen im Herrenhaus oder auf die Wegweiser im Freien. Bei Platzmangel kannst du durch die Ziele blättern. Der Lageplan bleibt als Schnellzugriff erhalten.

Die Wanduhr im Herrenhaus zeigt die lokale Gerätezeit wie die Giebeluhr und die Spielleiste. Sie läuft auch während der Pause weiter.

Unter **Einstellungen → Wetter & Standort** Deutschland (DE), Österreich (AT) oder Schweiz (CH) wählen. Postleitzahl über Ziffernfeld oder Tastatur eingeben, **Ort suchen** und den passenden Ort antippen. Erst die Bestätigung aktiviert das Wetter. **Ausschalten und Ort löschen** beendet die Abfragen und entfernt die Auswahl aus dem aktiven Profil. Ältere Profilsicherungen können den Standort enthalten.

Die Ortszeit in den Wetterdetails gilt für den gewählten Ort. Die Hausuhr zeigt weiterhin die Gerätezeit. Das Tageslicht am Hof und im Haus folgt dem Sonnenaufgang und Sonnenuntergang am Ort, auch in der Pause. Die Spielzeit steht in der Pause still. Wolken und Tageslicht ändern den Solarertrag um höchstens 10 Prozent. Wind verändert den Ertrag des Windrads um −5 bis +10 Prozent. Niederschlag und Hitze beeinflussen die Bodenfeuchte. Die simulierten Jahreszeiten, Ereignisse und Schäden laufen unabhängig davon weiter.

Die Ortsauswahl ist freiwillig und zunächst ausgeschaltet. Bei der Suche erhalten [Open-Meteo](https://open-meteo.com/en/docs/geocoding-api) und bei fehlendem Treffer [Zippopotam.us](https://www.zippopotam.us/) Land und PLZ. Nach Aktivierung erhält Open-Meteo etwa alle 15 Minuten Ortskoordinaten und Zeitzone. Die Dienste sehen die IP-Adresse. Das Spiel nutzt keine GPS-Daten. Ort und letzte Antwort liegen lokal in weather.json. Die Wetterwerte sind Modellwerte, keine Messung am Haus. Ohne frische Daten nutzt das Spiel für höchstens zwei Stunden die letzte gültige Antwort, anschließend das Spielwetter. ANWESEN90_OFFLINE=1 verhindert auch die Wetterabfragen.

[Wetterdaten und Sonnenzeiten von Open-Meteo](https://open-meteo.com/en/docs) und [Ortsdaten von GeoNames](https://www.geonames.org/) über Open-Meteo und Zippopotam.us. Für die Spielanzeige gerundet und in Wettereffekte übersetzt. [CC BY 4.0 für Wetterdaten](https://creativecommons.org/licenses/by/4.0/) und [GeoNames CC BY für Ortsdaten](https://www.geonames.org/export/). Die [kostenlose Open-Meteo-API](https://open-meteo.com/en/terms) ist nur für nichtkommerzielle Nutzung vorgesehen.

## Automatisch von 1.0.1, 1.1.0, 1.1.1 oder 1.2.0 aktualisieren

1. Starte die bisherige Version mit Internet über **anwesen90.exe** im Hauptordner oder **run.sh** auf dem Pi. Ein vorhandenes Desktop-Symbol funktioniert weiter.
2. Öffne **Einstellungen** und scrolle zu **Updates**. Warte, bis das Update geprüft ist und der automatische Neustart angekündigt wird.
3. Beende das Spiel über **Zum Desktop**. Der Starter sichert das Profil und öffnet die neue Version. Prüfe danach in den Einstellungen, ob **1.2.1** angezeigt wird.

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
unzip Anwesen90-1.2.1-linux-arm64.zip -d "$HOME/Anwesen90-1.2.1"
cd "$HOME/Anwesen90-1.2.1"
sh install.sh
```

Starte das Spiel über **Anwesen 90** auf dem Desktop. Falls gefragt, wähle „Start erlauben“. Alternativ funktioniert `./run.sh` im Spielordner. Lass den Ordner an seinem Platz. Dein Profil liegt standardmäßig unter `~/.local/share/godot/app_userdata/Anwesen 90`.

Bei einem automatischen Update von 1.0.1, 1.1.0, 1.1.1 oder 1.2.0 bleibt die bisherige Verknüpfung gültig. Falls sie fehlt, speichere das [Installationsskript](https://raw.githubusercontent.com/Trunkenbold/Anwesen90-Releases/main/install.sh) neben dem ursprünglichen `run.sh` und führe dort `sh install.sh` aus.

Die ARM64-Architektur und das Installationsskript wurden geprüft. Der Test auf echter Raspberry-Pi-Hardware steht aus.

## Wiederherstellung und Prüfsummen

Der Starter prüft Signatur und Prüfsumme vor dem Wechsel. Scheitert der Probestart, kehrt er zur vorherigen Version zurück. Öffne nach einer Unterbrechung denselben Starter erneut. Bewahre die Sicherungen neben dem Profilordner auf.

Für die erste Installation kannst du die SHA-256-Werte mit `Get-FileHash` in PowerShell oder `sha256sum` unter Linux vergleichen. Die zugehörigen Signaturdateien stehen unter [Release 1.2.1](https://github.com/Trunkenbold/Anwesen90-Releases/releases/tag/anwesen90-v1.2.1).

| Paket | SHA-256 |
| --- | --- |
| Windows x64 | `4da83caba011292ccacab87fbaab1059b7b5b5b23eac60b1e1ebd1fec2eef2d4` |
| Linux ARM64 | `bb0642f85b2db1baa99df36d92abf8c1c973681bafff98101e3e48a68e264258` |

Öffentlicher Ed25519-Schlüssel · `hO+BIVlIve220W79ZOZDy24aGLCexS03iEqQMIekpqg=`

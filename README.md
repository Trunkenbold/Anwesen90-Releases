# Anwesen 90 · Am Mühlenhof

**Version 1.3.0** · Führe deine Familie durch vier Jahreszeiten und halte den Mühlenhof 90 Echtzeittage am Leben.

[Windows x64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.3.0/Anwesen90-1.3.0-windows-x64.zip) · [Raspberry Pi / Linux ARM64 herunterladen](https://github.com/Trunkenbold/Anwesen90-Releases/releases/download/anwesen90-v1.3.0/Anwesen90-1.3.0-linux-arm64.zip)

## Neu in Anwesen 90 · 1.3.0

- Deine Familie schlägt für Aufträge eine freie Person vor. Du kannst die Auswahl ändern. Erfolgreiche Arbeiten und Suchen fördern sechs Stärken. Die Vorteile reichen bis 10 %. Belegte frühere Abschlüsse aus dem Journal zählen mit.
- Tippe oben auf einen der fünf Werte, um den Verlauf zu verstehen und passende Stationen zu öffnen. Missionen zeigen die erwartete Rückkehr nach Gerätezeit. Bei Pause gilt die Angabe für eine sofortige Fortsetzung. Zeitumstellungen außerhalb Mitteleuropas können die Prognose verschieben.
- Saisonkleidung, zehn sichtbare Arbeitstätigkeiten, Tiere, Wind und Wasser beleben den Hof. Die Familie unterhält sich in Sprechblasen, die du abschalten kannst.
- Nach mindestens 15 Minuten aktiver Abwesenheit fasst das Spiel relevante Änderungen zusammen. Pausierte Zeit zählt nicht.
- Beim ersten Einstieg ohne hinterlegte Entscheidung kannst du einmalig Ortswetter wählen oder später in den Einstellungen aktivieren. Vorhandene Standorte bleiben erhalten.

## Wetter und Sonnenzeiten am Wohnort

Unter **Einstellungen → Wetter & Standort** Deutschland (DE), Österreich (AT) oder Schweiz (CH) wählen. Postleitzahl über Ziffernfeld oder Tastatur eingeben, **Ort suchen** und den passenden Ort antippen. Erst die Bestätigung aktiviert das Wetter. **Ausschalten und Ort löschen** beendet die Abfragen und entfernt die Auswahl aus dem aktiven Profil. Ältere Profilsicherungen können den Standort enthalten.

Die Ortszeit in den Wetterdetails gilt für den gewählten Ort. Die Hausuhr zeigt weiterhin die Gerätezeit. Das Tageslicht am Hof und im Haus folgt dem Sonnenaufgang und Sonnenuntergang am Ort, auch in der Pause. Die Spielzeit steht in der Pause still. Nachts liefert Solarstrom keinen Beitrag. In der Dämmerung ändert sich die Leistung schrittweise. Bei aktivem Ortswetter bestimmen Tageslicht und Bewölkung die Sonnenenergie, Windstärke den Windstrom und Niederschlag und Hitze die Wasserversorgung. Frost verringert das Pflanzenwachstum und erhöht den Komfortverlust. Simulierte Wetterereignisse und ihre Schäden entfallen währenddessen. Für längere Abwesenheiten ohne lückenlose Messreihe gilt das Spielwetter. Die vier Spieljahreszeiten bleiben erhalten.

Die Ortsauswahl ist freiwillig und zunächst ausgeschaltet. Bei der Suche erhalten [Open-Meteo](https://open-meteo.com/en/docs/geocoding-api) und bei fehlendem Treffer [Zippopotam.us](https://www.zippopotam.us/) Land und PLZ. Nach Aktivierung erhält Open-Meteo etwa alle 15 Minuten Ortskoordinaten und Zeitzone. Die Dienste sehen die IP-Adresse. Das Spiel nutzt keine GPS-Daten. Ort und letzte Antwort liegen lokal in weather.json. Die Wetterwerte sind Modellwerte, keine Messung am Haus. Ohne frische Daten nutzt das Spiel für höchstens zwei Stunden die letzte gültige Antwort, anschließend das Spielwetter. ANWESEN90_OFFLINE=1 verhindert auch die Wetterabfragen.

[Wetterdaten und Sonnenzeiten von Open-Meteo](https://open-meteo.com/en/docs) und [Ortsdaten von GeoNames](https://www.geonames.org/) über Open-Meteo und Zippopotam.us. Für die Spielanzeige gerundet und in Wettereffekte übersetzt. [CC BY 4.0 für Wetterdaten](https://creativecommons.org/licenses/by/4.0/) und [GeoNames CC BY für Ortsdaten](https://www.geonames.org/export/). Die [kostenlose Open-Meteo-API](https://open-meteo.com/en/terms) ist nur für nichtkommerzielle Nutzung vorgesehen.

## Automatisches Update von 1.0.1 bis 1.2.1

Starte das Spiel mit Internetverbindung über den bisherigen Starter. In 1.2.1 erscheint nach dem geprüften Download **Jetzt neu starten** oder **Später**. Über die Einstellungen kannst du das Angebot erneut öffnen. In älteren Versionen wartest du unter **Einstellungen → Updates** auf die Meldung und wählst **Zum Desktop**. Auch beim normalen Beenden wird das vorbereitete Update installiert. Der Starter sichert dein Profil und startet das Spiel neu. Prüfe danach unter **Updates** die Version 1.3.0.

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
unzip Anwesen90-1.3.0-linux-arm64.zip -d "$HOME/Anwesen90-1.3.0"
cd "$HOME/Anwesen90-1.3.0"
sh install.sh
```

Starte das Spiel über **Anwesen 90** auf dem Desktop. Falls gefragt, wähle „Start erlauben“. Alternativ funktioniert `./run.sh` im Spielordner. Lass den Ordner an seinem Platz. Dein Profil liegt standardmäßig unter `~/.local/share/godot/app_userdata/Anwesen 90`.

Bei einem automatischen Update von 1.0.1, 1.1.0, 1.1.1 oder 1.2.0 bleibt die bisherige Verknüpfung gültig. Falls sie fehlt, speichere das [Installationsskript](https://raw.githubusercontent.com/Trunkenbold/Anwesen90-Releases/main/install.sh) neben dem ursprünglichen `run.sh` und führe dort `sh install.sh` aus.

Die ARM64-Architektur und das Installationsskript wurden geprüft. Der Test auf echter Raspberry-Pi-Hardware steht aus.

## Wiederherstellung und Prüfsummen

Der Starter prüft Signatur und Prüfsumme vor dem Wechsel. Scheitert der Probestart, kehrt er zur vorherigen Version zurück. Öffne nach einer Unterbrechung denselben Starter erneut. Bewahre die Sicherungen neben dem Profilordner auf.

Für die erste Installation kannst du die SHA-256-Werte mit `Get-FileHash` in PowerShell oder `sha256sum` unter Linux vergleichen. Die zugehörigen Signaturdateien stehen unter [Release 1.3.0](https://github.com/Trunkenbold/Anwesen90-Releases/releases/tag/anwesen90-v1.3.0).

| Paket | SHA-256 |
| --- | --- |
| Windows x64 | `62772c57d4866dc54eacf72137bdacd9f1bc81df583790752c751f20adf074a0` |
| Linux ARM64 | `c5263045b35f9205f8383e3e296585dc1b25a92cb661183184c38ac77655c19c` |

Öffentlicher Ed25519-Schlüssel · `hO+BIVlIve220W79ZOZDy24aGLCexS03iEqQMIekpqg=`

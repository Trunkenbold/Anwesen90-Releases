#!/bin/sh
# Anwesen 90 · benutzerlokales Desktop-Symbol für den stabilen Spielstarter
set -eu
umask 077
fail() { printf '%s\n' "$*" >&2; exit 1; }
[ "$(id -u)" != 0 ] || fail "Bitte ohne sudo ausführen."
[ "$(uname -m)" = aarch64 ] || fail "Bitte Raspberry Pi OS 64-bit verwenden."
CDPATH= cd -P -- "$(dirname -- "$0")"
root=$PWD
if printf '%s' "$root" | LC_ALL=C grep -q '[[:cntrl:]]' || [ "$(printf '%s' "$root" | wc -l)" -ne 0 ]; then
    fail "Der Installationspfad enthält Steuerzeichen."
fi
[ -w . ] && [ ! -L game ] || fail "Bitte in einen eigenen beschreibbaren Ordner entpacken."
for file in run.sh anwesen90 game/agent game/anwesen90.arm64 game/anwesen90.pck SHA256SUMS; do
    [ -f "$file" ] && [ ! -L "$file" ] || fail "Bitte das vollständige Linux-Paket entpacken. Fehler bei $file"
done
# Nach einem Update wurden Starter und Wrapper bereits vom signierten Agenten ersetzt.
if [ ! -f active.json ]; then
    sha256sum --strict --quiet -c SHA256SUMS || fail "Paketprüfung fehlgeschlagen."
fi
chmod u+x run.sh anwesen90 game/agent game/anwesen90.arm64
[ -x run.sh ] && [ -x anwesen90 ] || fail "Dieser Speicherort erlaubt keine Ausführung."
desktop=$(xdg-user-dir DESKTOP 2>/dev/null || :)
if [ -z "$desktop" ]; then
    desktop=$HOME/Desktop
    if [ ! -d "$desktop" ] && [ -d "$HOME/Schreibtisch" ]; then desktop=$HOME/Schreibtisch; fi
fi
case "$desktop" in /*) ;; *) fail "Ungültiger Desktop-Pfad." ;; esac
[ "$desktop" != "$HOME" ] || fail "Desktop deaktiviert. Spiel direkt über ./run.sh starten."
mkdir -p -- "$desktop"
entry=$desktop/Anwesen90.desktop
icon=$root/Anwesen90.svg
tmp=$(mktemp "$root/.anwesen-icon.XXXXXXXX")
link=
trap 'rm -f -- "$tmp"; if [ -n "$link" ]; then rm -f -- "$link"; fi' EXIT
link=$(mktemp "$desktop/.anwesen-link.XXXXXXXX")
cat > "$tmp" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
  <rect x="3" y="3" width="122" height="122" rx="28" fill="#133f41"/>
  <circle cx="92" cy="35" r="16" fill="#ffd675"/>
  <path fill="#61955c" d="M12 83Q42 55 74 75Q96 51 116 70V95Q116 116 94 116H34Q12 116 12 95Z"/>
  <path fill="#ffe5ae" d="M29 91V57L60 30L91 57V91Z"/>
  <path d="M21 62L60 27L99 62" fill="none" stroke="#dd6846" stroke-width="11" stroke-linejoin="round"/>
  <path fill="#183d40" d="M49 91V67H71V91ZM36 68H43V78H36ZM77 68H84V78H77Z"/>
  <circle cx="60" cy="53" r="6" fill="#ba5434"/>
  <path fill="#edc47b" d="M49 91H71Q61 101 87 116H53Q37 103 49 91"/>
</svg>
SVG
# Escape the quoted Exec argument, then escape backslashes for the key file.
exec_path=$(printf '%s\n' "$root/run.sh" | sed 's/["$`\\]/\\&/g;s/%/%%/g;s/\\/\\\\/g')
icon_path=$(printf '%s\n' "$icon" | sed 's/\\/\\\\/g')
cat > "$link" <<EOF
[Desktop Entry]
Type=Application
Name=Anwesen 90
Comment=Am Mühlenhof
Exec=/bin/sh "$exec_path"
Icon=$icon_path
Terminal=false
Categories=Game;
EOF
chmod 700 "$link"
# Atomar anlegen, bestehende Dateien und symbolische Links niemals ersetzen.
publish() {
    ln -T -- "$1" "$2" 2>/dev/null && return 0
    [ ! -L "$2" ] && [ -f "$2" ] && cmp -s -- "$1" "$2" || fail "Datei bleibt unverändert. Ziel prüfen: $2"
}
publish "$tmp" "$icon"
publish "$link" "$entry"
[ -x "$entry" ] || fail "Bitte die vorhandene Verknüpfung zur Ausführung freigeben."
printf 'Desktop-Symbol eingerichtet: %s\n' "$entry"

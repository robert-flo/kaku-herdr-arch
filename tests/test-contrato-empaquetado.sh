#!/usr/bin/env bash
# Verifica el contrato de empaquetado del artefacto kaku-herdr-*.pkg.tar.zst.
set -euo pipefail

PKG_FILE="${PKG_FILE:-$(find . -maxdepth 1 -name 'kaku-herdr-*.pkg.tar.zst' -not -name '*.sig' | sort | tail -n1)}"
[ -n "$PKG_FILE" ] && [ -f "$PKG_FILE" ] || { echo "error: no se encontró kaku-herdr-*.pkg.tar.zst (corre makepkg primero)" >&2; exit 1; }

CONTENTS="$(tar -tf "$PKG_FILE")"

require_entry() {
  local want="$1"
  if grep -Fxq "$want" <<< "$CONTENTS"; then
    printf '  ✓ %s\n' "$want"
  else
    printf '  ✗ falta %s en %s\n' "$want" "$PKG_FILE" >&2
    exit 1
  fi
}

echo "== Verificando contrato de $PKG_FILE =="
require_entry "usr/bin/kaku-herdr-apply"
require_entry "usr/bin/kaku-herdr-bot"
require_entry "usr/share/kaku-herdr/src/herdr-chats/bin/hc"
require_entry "usr/share/kaku-herdr/src/herdr-chats/bin/log-hc.mjs"
require_entry "usr/share/kaku-herdr/src/herdr-chats/bin/log-grokbot.mjs"
if grep -Fxq "usr/bin/hc" <<< "$CONTENTS"; then
  echo "  ✗ no debe empaquetar usr/bin/hc (colisiona con herdr-core)" >&2
  exit 1
fi
echo "  ✓ sin colisión con usr/bin/hc (herdr-core)"
require_entry "usr/share/kaku-herdr/version"
require_entry "usr/share/kaku-herdr/mods.lock.json"
require_entry "usr/share/kaku-herdr/config/keys.personal.json"
require_entry "usr/share/kaku-herdr/config/settings.json"
require_entry "usr/share/kaku-herdr/mods/kaku-leader/mod.json"
require_entry "usr/share/kaku-herdr/mods/kaku-leader/main.js"
require_entry "usr/share/kaku-herdr/shims/pbcopy"
require_entry "usr/share/kaku-herdr/shims/osascript"
require_entry "usr/share/kaku-herdr/src/herdr-inbox/scripts/update.sh"
require_entry "usr/share/kaku-herdr/src/herdr-mentions/mod/mentions/main.js"
require_entry "usr/share/kaku-herdr/src/herdr-chats/mod/chats/main.js"
require_entry "usr/share/kaku-herdr/src/herdr-pilot/mod/pilot/main.js"
require_entry "usr/lib/systemd/user/kaku-herdr-sync.service"
require_entry "usr/lib/systemd/user/kaku-herdr-bootstrap.path"
require_entry "usr/lib/systemd/user/kaku-herdr-bootstrap.service"
require_entry "usr/lib/systemd/user/default.target.wants/kaku-herdr-sync.service"
require_entry "usr/lib/systemd/user/default.target.wants/kaku-herdr-bootstrap.path"
if grep -Fxq "usr/lib/systemd/user/kaku-herdr-sync.path" <<< "$CONTENTS"; then
  echo "  ✗ no debe empaquetar kaku-herdr-sync.path (race mid-pacman)" >&2
  exit 1
fi
echo "  ✓ sin kaku-herdr-sync.path (sincronización race-free en PostTransaction)"
require_entry "usr/share/libalpm/hooks/95-kaku-herdr-activate.hook"
require_entry "usr/lib/kaku-herdr/activate-user-sessions"
require_entry "usr/share/licenses/kaku-herdr/LICENSE"

if grep -Eq '^\.?/?home/' <<< "$CONTENTS"; then
  echo "  ✗ el paquete no debe escribir en /home" >&2
  exit 1
fi
echo "  ✓ sin archivos en /home"

# Verificar permisos world-readable en usr/share/kaku-herdr (sin r para other falla como usuario normal)
BAD_PERMS="$(tar -tvf "$PKG_FILE" | awk '$6 ~ /^usr\/share\/kaku-herdr\// && substr($1, 8, 1) != "r" { print $1, $6 }')"
if [ -n "$BAD_PERMS" ]; then
  echo "  ✗ archivos/dirs sin permiso de lectura para other:" >&2
  printf '%s\n' "$BAD_PERMS" | head -n 10 >&2
  exit 1
fi
echo "  ✓ todos los archivos en usr/share/kaku-herdr/ son world-readable"
echo "Contrato OK."

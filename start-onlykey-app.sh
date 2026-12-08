#!/bin/sh
tmp="${XDG_CONFIG_HOME:-$HOME/.config}/OnlyKey/app-tmp"
mkdir -p "$tmp"
case " $* " in
  *" --hidden "*) ;;
  *) printf '{"command":"show","ts":%s}\n' "$(date +%s%3N)" > "$tmp/tray-command.json" ;;
esac
exec zypak-wrapper /app/lib/onlykey/nw /app/lib/onlykey "$@"

#!/usr/bin/env bash
# Bramka jakości uruchamiana, gdy Claude chce zakończyć pracę.
# Kod 0 = może skończyć. Inny kod = wraca i poprawia.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

baza=""
for galaz in origin/main main; do
  if git rev-parse --verify --quiet "$galaz" >/dev/null; then baza="$galaz"; break; fi
done

# Sama rozmowa, bez zmian w plikach: nie ma czego sprawdzać
if [ -n "$baza" ] && git diff --quiet "$baza" \
  && [ -z "$(git ls-files --others --exclude-standard)" ]; then
  exit 0
fi

[ -d node_modules ] || npm ci
npm run --silent format
npm run --silent check

#!/usr/bin/env bash
# Esegue un lettore su un prompt. Uso: esegui.sh <lettore> <prompt> <uscita>
# Come contributi/lettura_indipendente/scripts/esegui.sh, con una differenza: ogni CLI lascia il suo
# registro d'uso (codex senza --ephemeral, pi senza --no-session) e la cartella vuota ha «dvns-law» nel
# nome, così i token di questa lettura si contano esattamente. I prompt sono testo normativo pubblico.
set -euo pipefail
lettore="$1"
prompt="$(readlink -f "$2")"
uscita="$(readlink -f -m "$3")"
TIMEOUT="${DVNS_LETTURA_TIMEOUT:-1500}"
vuota="$(mktemp -d /tmp/dvns-law-lettore.XXXXXX)"
cd "$vuota"
case "$lettore" in
  astra)
    timeout "$TIMEOUT" codex exec -s read-only --skip-git-repo-check \
      -m gpt-6-astra -c model_reasoning_effort="medium" -o "$uscita" - <"$prompt" >/dev/null
    ;;
  glm54)
    timeout "$TIMEOUT" pi -p --mode text --model zai/glm-5.4 --thinking medium \
      --no-tools --no-extensions --no-mcp --no-skills --no-prompt-templates --no-themes \
      --no-context-files --offline <"$prompt" >"$uscita"
    ;;
  grok47)
    timeout "$TIMEOUT" pi -p --mode text --model xai/grok-4.7 --thinking medium \
      --no-tools --no-extensions --no-mcp --no-skills --no-prompt-templates --no-themes \
      --no-context-files --offline <"$prompt" >"$uscita"
    ;;
  neon)
    timeout "$TIMEOUT" agy --sandbox --dangerously-skip-permissions --print-timeout "${TIMEOUT}s" \
      --model gemini-4-neon-high -p "$(cat "$prompt")" >"$uscita"
    ;;
  *)
    echo "lettore sconosciuto: $lettore" >&2
    exit 2
    ;;
esac
rmdir "$vuota" 2>/dev/null || true

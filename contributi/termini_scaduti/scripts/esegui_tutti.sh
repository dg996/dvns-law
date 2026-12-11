#!/usr/bin/env bash
# Esegue i quattro lettori in parallelo, i blocchi di ciascuno uno dopo l'altro.
# Uso: esegui_tutti.sh <cartella di lavoro> <cartella risposte>
# Un blocco con una risposta non vuota non si rifà. Scrive i tempi in <risposte>/tempi.tsv.
set -uo pipefail
lavoro="$1"
risposte="$2"
qui="$(dirname "$(readlink -f "$0")")"
mkdir -p "$risposte"
for lettore in astra glm54 grok47 neon; do
  (
    mkdir -p "$risposte/$lettore"
    for p in "$lavoro/${lettore}"_*.prompt.txt; do
      k="$(basename "$p" .prompt.txt)"
      out="$risposte/$lettore/$k.tsv"
      [ -s "$out" ] && continue
      t0=$(date +%s)
      "$qui/esegui.sh" "$lettore" "$p" "$out" 2>"$risposte/$lettore/$k.err"
      rc=$?
      printf '%s\t%s\t%s\t%s\n' "$lettore" "$k" "$rc" "$(($(date +%s) - t0))" >>"$risposte/tempi.tsv"
    done
  ) &
done
wait

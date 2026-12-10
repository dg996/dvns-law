#!/usr/bin/env bash
# Esegue tutti i prompt di tutti i lettori. Uso: esegui_tutti.sh <cartella prompt> <cartella risposte>
# Salta le risposte gia' presenti e non vuote; registra tempo ed esito di ogni chiamata in tempi.tsv.
set -uo pipefail
prompt_dir="$(readlink -f "$1")"; out_dir="$(readlink -f -m "$2")"
qui="$(dirname "$(readlink -f "$0")")"
PAR="${DVNS_PARALLELO:-4}"
mkdir -p "$out_dir"
uno() {
  local lettore="$1" p="$2" nome out t0 rc
  nome="$(basename "$p" .prompt.txt)"; out="$out_dir/$lettore/$nome.tsv"
  [ -s "$out" ] && return 0
  mkdir -p "$out_dir/$lettore"
  t0=$(date +%s)
  "$qui/esegui.sh" "$lettore" "$p" "$out" 2>"$out_dir/$lettore/$nome.err"; rc=$?
  printf '%s\t%s\t%s\t%s\n' "$lettore" "$nome" "$(( $(date +%s) - t0 ))" "$rc" >>"$out_dir/tempi.tsv"
  [ -s "$out_dir/$lettore/$nome.err" ] || rm -f "$out_dir/$lettore/$nome.err"
}
export -f uno; export out_dir qui
for lettore in astra glm54 grok47 neon; do
  ( ls "$prompt_dir/$lettore"/*.prompt.txt | xargs -P "$PAR" -I{} bash -c 'uno "$0" "$1"' "$lettore" {} ) &
done
wait

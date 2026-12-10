#!/bin/sh
# State and Union territory Acts from India Code (tools/indiacode_states.py, fetched outside this tree), through the
# same pipeline as the central Acts: text, sections, the official corpus, citations of the repealed criminal codes,
# fines and old names.
#   tools/state_acts.sh <states dir>      (default ~/india-law-states/acts)
# Writes build/states/<state>/{txt,json,corpus}/ and build/states/<state>-{stale,checks}.json, and
# build/states-summary.json. Re-reads a PDF only when its JSON is older than the PDF or the parser.
set -e
SRC="${1:-$HOME/india-law-states/acts}"
for d in "$SRC"/*/; do
  st=$(basename "$d"); out=build/states/$st
  mkdir -p "$out/txt" "$out/json" "$out/corpus"
  find "$d" -name '*.pdf' | while read -r f; do
    j="$out/json/$(basename "$f" .pdf).json"
    [ -f "$j" ] && [ "$j" -nt "$f" ] && [ "$j" -nt tools/parse_indiacode.py ] && [ "$j" -nt tools/indiacode_one.sh ] && continue
    echo "$f"
  done | TD="$out/txt" JD="$out/json" xargs -P 8 -n 1 ./tools/indiacode_one.sh 2>/dev/null || true
  python3 tools/state_titles.py "$d/MANIFEST.tsv" "$out/json"
  python3 tools/load_official_corpus.py "$out/json" "$out/corpus" | sed "s/^/$st: /"
  python3 tools/stale_refs.py "$out/corpus" build/old "build/states/$st-stale.json" | head -1 | sed "s/^/$st: /"
  python3 tools/act_checks.py "$out/corpus" "build/states/$st-checks.json" | head -1 | sed "s/^/$st: /"
done
python3 tools/states_summary.py build/states build/states-summary.json

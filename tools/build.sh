#!/bin/sh
# Rebuild everything from the Gazette PDFs: parse every Act, read references across Acts, check, generate Lean, prove.
set -e
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"
t0=$(date +%s)
./tools/parse_all.sh
python3 tools/refs.py build/acts build/refs.json | head -1
python3 tools/check.py build/acts build/refs.json build/faults.json | head -1
python3 tools/verify_quotes.py
python3 -m unittest discover -s tests
# official India Code text of central Acts: small fines, old names, repealed laws named
if ls sources/indiacode/*.pdf >/dev/null 2>&1; then
  mkdir -p build/indiacode-txt build/indiacode
  for f in sources/indiacode/*.pdf; do
    b=$(basename "$f" .pdf)
    [ "build/indiacode/$b.json" -nt "$f" ] && [ "build/indiacode/$b.json" -nt tools/indiacode_text.py ] && \
      [ "build/indiacode/$b.json" -nt tools/parse_indiacode.py ] && [ "build/indiacode/$b.json" -nt tools/indiacode_one.sh ] && continue
    ./tools/indiacode_one.sh "$f" || continue
  done
  python3 tools/indiacode_titles.py
  # central Acts India Code lacks: the Bill as passed by both Houses (sansad.in), read the same way
  BD="${BILLS_DIR:-$HOME/india-law-bills/out}"
  if [ -f "$BD/bills.json" ]; then
    python3 tools/sansad_acts.py "$BD" sources/indiacode/MANIFEST.tsv build/sansad-acts.json
    mkdir -p sources/sansad-acts
    python3 tools/sansad_acts_load.py
  fi
  python3 tools/act_checks.py build/indiacode build/act-checks-official.json | head -1
  mkdir -p IndiaLaw/Acts && python3 tools/gen_fines_lean.py build/act-checks-official.json IndiaLaw/Acts/Fines.lean
  python3 tools/act_rules_all.py build/indiacode build/act-rules-summary.json
fi
# every central Act in the official India Code text: load (section text split into subdivisions)
# guard: the sections read against each Act's Arrangement of Sections; stops the build if sections are lost
python3 tools/check_parse.py build/indiacode build/parse-check.json > build/parse-check.txt || { cat build/parse-check.txt; exit 1; }
head -1 build/parse-check.txt
python3 tools/load_official_corpus.py build/indiacode build/corpus-official
# Every State and Union territory Act from India Code (tools/indiacode_states.py, fetched outside this tree)
STATES_DIR="${STATES_DIR:-$HOME/india-law-states/acts}"
[ -d "$STATES_DIR" ] && ./tools/state_acts.sh "$STATES_DIR" | tail -1
python3 tools/mentions.py build/corpus-official build/states build/mentions.json | cut -c1-200
# Every amending Bill from sansad.in (tools/sansad_bills.py, fetched outside this tree), checked against the Act it amends
BILLS_DIR="${BILLS_DIR:-$HOME/india-law-bills/out}"
[ -f "$BILLS_DIR/bills.json" ] && python3 tools/pmb_summary.py "$BILLS_DIR/bills.json" build/corpus-official build/pmb.json
if [ -f "$BILLS_DIR/bills.json" ]; then
  python3 tools/bill_check.py "$BILLS_DIR" build/corpus-official build/bill-checks.json
  mkdir -p IndiaLaw/Bills && python3 tools/gen_bill_checks_lean.py build/bill-checks.json IndiaLaw/Bills/Checks.lean
fi
# citations of the repealed codes in other central Acts (official India Code text)
./tools/parse_old.sh
python3 tools/stale_refs.py build/corpus-official build/old build/stale/citations.json | head -1
python3 tools/concord.py build/old build/acts build/stale/citations.json build/stale/candidates.json
python3 tools/concordance.py build/stale/citations.json build/stale/candidates.json data/concordance build/old \
  build/acts build/stale/concordance.json | head -2
# references across every central Act (official India Code text), and fixed checks
python3 tools/refs.py build/corpus-official:build/acts build/corpus-refs.json | head -1
python3 tools/check.py build/corpus-official:build/acts build/corpus-refs.json build/corpus-faults.json | head -1 | cut -c1-120
# the Constitution: Legislative Department, English edition as on 10 September 2026
[ -f sources/constitution/coi.txt ] || pdftotext -layout sources/constitution/coi-2026-en.pdf sources/constitution/coi.txt
python3 tools/load_constitution.py sources/constitution/coi.txt build/constitution.json | tail -2
python3 tools/const_refs.py build/constitution.json build/corpus-official:build/acts build/constitution-refs.json
python3 tools/gen_text_lean.py build/constitution.json build/constitution-refs.json
python3 tools/rules.py build/constitution.json build/constitution-rules.json | tail -1
for a in bns:Bns bnss:Bnss bsa:Bsa; do
  python3 tools/rules.py "build/acts/${a%%:*}.json" "build/${a%%:*}-rules.json" "${a#*:}" | head -1
done
# pending Bills to amend the Constitution: read, apply to today's words, run the invariant tests
python3 - <<'PY'
import json, re
d = json.load(open("build/constitution.json"))
arts = [{"num": s["num"], "text": re.sub(r"\]", "", re.sub(r"\d*\[", "", s["text"]))} for s in d["sections"] if not s["omitted"]]
json.dump({"articles": arts}, open("build/constitution-today-base.json", "w"), ensure_ascii=False)
PY
BILLS=""
for f in sources/bills/bill-*.pdf; do
  n=$(basename "$f" | cut -d- -f2)
  case "$f" in *introduced*) [ -n "$(ls sources/bills/bill-$n-*passed*.pdf 2>/dev/null)" ] && continue;; esac
  python3 tools/amend_parse.py --bill "$f" "$n" "build/bill-$n.json" > /dev/null
  python3 tools/amend_apply.py build/constitution-today-base.json "build/bill-$n.json" build/constitution.json "build/bill-$n-applied.json" > /dev/null
  BILLS="$BILLS $n:build/bill-$n-applied.json"
done
python3 tools/gen_bills_lean.py build/constitution-today-base.json data/constitution/invariants.tsv $BILLS
if [ -f "$BILLS_DIR/bills.json" ]; then
  python3 tools/pmb_const.py "$BILLS_DIR" build/constitution-today-base.json data/constitution/invariants.tsv build/pmb-const.json
  BILLS_OUT=IndiaLaw/Bills/Members.lean BILLS_NS=IndiaLaw.Bills.Members BILLS_SUMMARY=build/pmb-lean-summary.json \
  BILLS_LABELS=build/pmb/labels.json BILLS_HEAD="Private Members' Bills to amend the Constitution that would break an invariant, applied to today's words. Generated by tools/pmb_const.py and tools/gen_bills_lean.py." \
    python3 tools/gen_bills_lean.py build/constitution-today-base.json data/constitution/invariants.tsv $(cat build/pmb/args.txt) > /dev/null
  for f in "$BILLS_DIR"/pdf/ls-2025-104-passed-both.pdf; do [ -f "$f" ] && [ -f "$BILLS_DIR/pdf/ls-2026-3-passed-both.pdf" ] && \
    python3 tools/gen_cess_lean.py "$f" "$BILLS_DIR/pdf/ls-2026-3-passed-both.pdf" IndiaLaw/Cases/Cess.lean; done
fi
# Amendment Acts: read every instruction; chains of time limits and their dates
python3 tools/amend_parse.py sources/amendments build/amendments.json | head -1
python3 tools/sunsets.py build/amendments.json build/constitution-today-base.json build/sunsets.json IndiaLaw/Constitution/Sunsets.lean > /dev/null
python3 tools/gen_constitution_lean.py build/constitution.json build/constitution-refs.json
if [ -f build/constitution1949-merged.json ] && [ -f build/constitution1949b.json ]; then
  python3 tools/load_1949_wikisource.py sources/constitution1949/wikisource-calligraphed build/constitution1949-ws.json
  python3 tools/amend_undo.py build/constitution.json build/amendments.json build/constitution1949-merged.json \
    build/constitution1949b.json build/history-back.json build/constitution1949-ws.json
  python3 tools/footnote_undo.py sources/constitution/coi.txt build/constitution.json build/history-back.json \
    build/constitution1949-ws.json build/constitution1949-merged.json build/constitution1949b.json
  python3 tools/manual_replay.py build/constitution.json build/history-back.json build/constitution1949-ws.json \
    data/constitution/replay-manual.json
  python3 tools/heading_1950.py sources/constitution1949/wikisource-calligraphed build/history-back.json
  python3 tools/gen_replay_lean.py build/history-back.json build/constitution.json IndiaLaw/Replay1950.lean
fi
python3 tools/editor_data.py data/constitution/invariants.tsv build/constitution.json build/editor.json \
  build/constitution-refs.json build/corpus-official
python3 tools/gen_charter_lean.py data/constitution/invariants.tsv IndiaLaw/Charter.lean build/editor.json
command -v node >/dev/null && node tools/editor_agree.mjs tools/site_template.html build/editor.json IndiaLaw/EditorAgree.lean
python3 tools/gen_seats_lean.py data/seats/rp-act-1950-schedules.tsv IndiaLaw/Cases/HalfSeats.lean
[ -f build/Replay1950.json ] && python3 tools/powers.py build/Replay1950.json build/constitution1949-merged.json \
  build/constitution-today-base.json build/amendments.json build/powers.json IndiaLaw/Cases/Powers.lean | tail -1
[ -f build/Replay1950.json ] && python3 tools/gen_limits_lean.py build/constitution1949-merged.json build/Replay1950.json \
  build/history-back.json IndiaLaw/Cases/Limits1949.lean build/limits1949.json
python3 tools/gen_lean.py
python3 tools/parse_bnss_schedule.py >/dev/null && python3 tools/gen_bnss_schedule_lean.py   # after gen_lean, which clears IndiaLaw/Bnss
grep -q '^import IndiaLaw.Bnss.Schedule1' IndiaLaw/Bnss.lean || { echo 'import IndiaLaw.Bnss.Schedule1'; cat IndiaLaw/Bnss.lean; } > IndiaLaw/Bnss.lean.tmp && mv IndiaLaw/Bnss.lean.tmp IndiaLaw/Bnss.lean
python3 tools/gen_stale_lean.py
python3 tools/gen_nosucc_lean.py   # after gen_stale_lean, which clears IndiaLaw/Stale
python3 tools/gen_corpus_lean.py build/corpus-official:build/acts build/corpus-refs.json
t1=$(date +%s)
lake_status=0; lake build > build/lake.log 2>&1 || lake_status=$?
grep -v "^trace\|^✔\|^⣿" build/lake.log | tail -3
[ "$lake_status" -eq 0 ] || { echo "lean build failed"; exit 1; }
t2=$(date +%s)
if grep -rnE "(by|:=)[[:space:]]*sorry|^[[:space:]]+sorry[[:space:]]*$|native_decide|^axiom" IndiaLaw IndiaLaw.lean; then
  echo "audit failed"; exit 1; fi
echo "audit: no sorry, no native_decide, no axioms"
echo "time: python $((t1 - t0))s, lean $((t2 - t1))s"
# the static site (local; publishing is a separate, explicit step)
python3 tools/gen_site.py build/site-full.html
python3 tools/gen_pages.py build/site-full.html build/history-back.json site/

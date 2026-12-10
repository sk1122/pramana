#!/bin/sh
# One India Code PDF -> build/indiacode-txt/<b>.txt and build/indiacode/<b>.json (or <txt dir>/ and <json dir>/).
#   tools/indiacode_one.sh <pdf> [txt dir] [json dir]
# Consolidated PDFs set each heading inline ("12. Heading.—Words"). Gazette-layout PDFs (an Act printed as published,
# side notes in the margin) do not: when the inline reading finds three sections or fewer in a long text, the main
# column is read instead (tools/pdfcol.py) and each "12. Words" line starts a section.
set -e
f="$1"; b=$(basename "$f" .pdf); TD="${2:-${TD:-build/indiacode-txt}}"; JD="${3:-${JD:-build/indiacode}}"
python3 tools/indiacode_text.py "$f" "$TD/$b.txt" 2>/dev/null || : > "$TD/$b.txt"
# a scan without a text layer: read it with tesseract (marked "ocr" in the JSON: not exact enough to quote unchecked)
OCR=""
if [ "$(tr -cd 'A-Za-z' < "$TD/$b.txt" | wc -c)" -lt 200 ] && command -v tesseract >/dev/null; then
  tmp=$(mktemp -d); pdftoppm -r 300 -gray "$f" "$tmp/p"
  for p in "$tmp"/p*.pgm; do tesseract "$p" - -l eng --psm 4 2>/dev/null; printf '\f'; done > "$TD/$b.txt"
  rm -rf "$tmp"; OCR=1
  # keep it only if it reads as English: the commonest words of an Act make up a fair share of it
  python3 -c "import re,sys; w=re.findall(r'[A-Za-z]+',open(sys.argv[1]).read()); c=sum(x.lower() in ('the','of','and','shall','to','in','or','any','section','act','be','by') for x in w); sys.exit(0 if w and c>=0.15*len(w) else 1)" "$TD/$b.txt" || { : > "$TD/$b.txt"; echo "$b" >> "$TD/NOT-ENGLISH"; exit 0; }
fi
python3 tools/parse_indiacode.py "$TD/$b.txt" "$JD/$b.json" --id "$b" --title "$b" >/dev/null 2>&1 || true
n=$(python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print(len(d['sections']) if sum(len(s['text']) for s in d['sections'])>6000 or len(d['sections'])==0 else 99)" "$JD/$b.json" 2>/dev/null || echo 0)
if [ "$n" -le 3 ]; then
  python3 -c "import sys; sys.path.insert(0,'tools'); from pdfcol import main_column_text; open(sys.argv[2],'w').write(main_column_text(sys.argv[1], lo=0.168, hi=0.80))" "$f" "$TD/$b.col.txt"
  python3 tools/parse_indiacode.py "$TD/$b.col.txt" "$JD/$b.json.col" --id "$b" --title "$b" --plain >/dev/null 2>&1 || true
  m=$(python3 -c "import json,sys; print(len(json.load(open(sys.argv[1]))['sections']))" "$JD/$b.json.col" 2>/dev/null || echo 0)
  [ "$m" -gt "$n" ] && mv "$JD/$b.json.col" "$JD/$b.json" || rm -f "$JD/$b.json.col"
fi
[ -n "$OCR" ] && [ -f "$JD/$b.json" ] && python3 -c "import json,sys; p=sys.argv[1]; a=json.load(open(p)); a['ocr']=True; json.dump(a,open(p,'w'),ensure_ascii=False)" "$JD/$b.json"
exit 0

#!/bin/sh
# Parse every Act listed in data/acts.tsv (id, folder, gazette pdf, title, number, gazette id).
set -e
cd "$(dirname "$0")/.."
mkdir -p build/acts
tail -n +2 data/acts.tsv | while IFS='	' read -r id dir pdf title no gz; do
  mkdir -p "src/$dir"
  [ -f "src/$dir/$pdf" ] || curl -sSL -A "Mozilla/5.0" -o "src/$dir/$pdf" "https://egazette.gov.in/WriteReadData/2023/$pdf"
  [ -f "src/$dir/${pdf%.pdf}.bbox.html" ] || pdftotext -bbox-layout "src/$dir/$pdf" "src/$dir/${pdf%.pdf}.bbox.html"
  python3 tools/parse_gazette.py "src/$dir/${pdf%.pdf}.bbox.html" "build/acts/$id.json" --id "$id" --title "$title" --no "$no" --gazette "$gz" | head -1
done

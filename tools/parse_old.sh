#!/bin/sh
# The repealed codes from India Code, split into sections (build/old/<code>.json).
set -e
cd "$(dirname "$0")/.."
mkdir -p src/old build/old
get() { [ -f "src/old/$1.pdf" ] || curl -sSL -m 300 -o "src/old/$1.pdf" "$2"; pdftotext -layout "src/old/$1.pdf" "src/old/$1.txt"; }
get ipc "https://www.indiacode.nic.in/bitstream/123456789/4219/1/THE-INDIAN-PENAL-CODE-1860.pdf"
get crpc "https://www.indiacode.nic.in/bitstream/123456789/15272/1/the_code_of_criminal_procedure,_1973.pdf"
get iea "https://www.indiacode.nic.in/bitstream/123456789/15351/1/iea_1872.pdf"
[ -f src/old/civictech/ipc.json ] || { mkdir -p src/old/civictech; curl -sSL -m 120 -o src/old/civictech/ipc.json \
  https://raw.githubusercontent.com/civictech-India/Indian-Law-Penal-Code-Json/main/ipc.json; }
python3 tools/parse_indiacode.py src/old/ipc.txt build/old/ipc.json --id ipc --title "Indian Penal Code, 1860" \
  --supplement src/old/civictech/ipc.json | cut -c1-60
python3 tools/parse_indiacode.py src/old/crpc.txt build/old/crpc.json --id crpc --title "Code of Criminal Procedure, 1973" | cut -c1-60
python3 tools/parse_indiacode.py src/old/iea.txt build/old/iea.json --id iea --title "Indian Evidence Act, 1872" | cut -c1-60

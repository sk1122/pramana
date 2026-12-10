"""Check, word for word, every quote in data/ch17_reading.json against the parsed Gazette text (build/bns.json).

    python3 tools/verify_quotes.py      # exit 1 if any quote is not found in its section
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
import glob
READINGS = [json.load(open(f, encoding="utf-8")) for f in sorted(glob.glob(str(ROOT / "data/readings/*.json")))]


def found(sec, words, path=None):
    for x in ACT["sections"][sec - 1]["subs"]:
        if (path is None or x["path"] == path) and words in re.sub(r"\s+", " ", x["text"]):
            return True
    return False


bad, n = [], 0
for C in READINGS:
  ACT = json.load(open(ROOT / f"build/acts/{C['act']}.json", encoding="utf-8"))
  n += len(C["offences"]) + len(C["aggravations"]) + len(C["faults"])
  for o in C["offences"]:
    if not found(o["sec"], o["words"]):
        bad.append(("offence", o["id"], o["words"]))
  for a in C["aggravations"]:
    if not found(int(re.match(r"\d+", a[0]).group()), a[2]):
        bad.append(("aggravation", a[0], a[2]))
  for f in C["faults"]:
    if not found(f["sec"], f["words"], f["path"]):
        bad.append(("fault", f["sec"], f["words"]))
print(f"{n - len(bad)}/{n} quotes found word for word")
for b in bad:
    print("  NOT FOUND:", b)
sys.exit(1 if bad else 0)

"""Load every central Act from the official India Code text (build/indiacode/*.json, from tools/parse_indiacode.py) into
the Act JSON that refs.py and check.py read, with each section split into its subdivisions by the same parser as
tools/load_corpus.py.

    python3 tools/load_official_corpus.py build/indiacode build/corpus-official

This replaces the unofficial lexifina copy as the source of the reference checks: every reference proved, and every
fault found, is then about the text India Code publishes. Acts whose ids start with "the-" keep the rest of the slug
as the id, so the three Bharatiya Acts (taken from the Gazette in build/acts) are skipped by the same rule.
"""
import json, re, sys, glob, os
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from load_corpus import parse_section, SKIP  # noqa: E402

src, out = Path(sys.argv[1]), Path(sys.argv[2])
out.mkdir(parents=True, exist_ok=True)
for f in out.glob("*.json"):
    f.unlink()
n_acts = n_secs = n_subs = 0
for p in sorted(src.glob("*.json")):
    a = json.load(open(p))
    aid = re.sub(r"^the-", "", p.stem)
    if SKIP.match(aid):
        continue
    title = re.sub(r"^The\s+", "", a.get("act") or aid)
    title = re.sub(r"\s*\((?:Act|Regulation|Ordinance)\b[^)]*\)\s*$", "", title).strip()
    secs = []
    for s in a["sections"]:
        num = str(s["num"])
        heading = s.get("heading") or ""
        omitted = bool(s.get("repealed")) or bool(re.match(r"\s*\[?\s*(?:Omitted|Repealed)\b", heading + " " + (s.get("text") or "")[:40], re.I))
        subs = parse_section(num, heading, s.get("text") or "")
        secs.append({"num": num, "chapter": None, "heading": heading, "omitted": omitted,
                     "text": " ".join(x["text"] for x in subs), "subs": subs})
    no = re.search(r"\bACT\s+NO\.?\s*(\d+)\s+OF\s+(\d{4})", a.get("source", "") + " " + json.dumps(a.get("act", "")), re.I)
    json.dump({"id": aid, "act": title, "act_no": a.get("act_no") or (f"{no.group(1)} of {no.group(2)}" if no else ""),
               "source": a.get("source_note") or f"India Code {p.stem}", "chapters": [], "sections": secs},
              open(out / f"{aid}.json", "w", encoding="utf-8"), ensure_ascii=False)
    n_acts += 1
    n_secs += len(secs)
    n_subs += sum(len(s["subs"]) for s in secs)
print(f"{n_acts} Acts, {n_secs} sections, {n_subs} subdivisions -> {out}")

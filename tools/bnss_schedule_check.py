"""Check the BNSS First Schedule (build/bnss-schedule1.json) against the Bharatiya Nyaya Sanhita (build/acts/bns.json).

    python3 tools/bnss_schedule_check.py [build/bnss-schedule1.json] [build/acts/bns.json] [build/bnss-schedule1-check.json]

1. Coverage: BNS sections whose words punish ("punished", "liable to fine", "punishable with") with no Schedule row,
   and Schedule rows for sections without such words. Each gap is listed with the section heading, to be read by eye.
2. Labels: every row label ("61(2)(a)") names a section and a subdivision that exist in the BNS.
3. Severity: the class of column 3 (death, life, >7 years, 3-7 years, <3 years, fine only) against the classes of the
   punishment clauses of the provision the label names. Explanatory note (1) says column 3 is only an indication of the
   substance of the section, so a row is flagged only when its class is not the class of any clause of that provision;
   a flag is a candidate for reading, not a finding. Rows whose column 3 is relative ("same as for offence abetted")
   are skipped. For BNS Chapter XVII the hand reading (data/readings/bns-ch17.json) is used as well.
"""
import json, re, sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from parse_bnss_schedule import read_punishment, severity  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
SCH = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "build/bnss-schedule1.json"
BNS = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / "build/acts/bns.json"
OUT = Path(sys.argv[3]) if len(sys.argv) > 3 else ROOT / "build/bnss-schedule1-check.json"
READING = ROOT / "data/readings/bns-ch17.json"
PUNISH = re.compile(r"punished|liable to fine|punishable with")
RANK = {"community": 0, "fine": 1, "<3y": 2, "3-7y": 3, ">7y": 4, "life": 5, "death": 6}


def clauses(text):
    """Each punishing clause: from 'punished with' (or 'liable to fine') to the next clause or sentence end."""
    out = []
    for m in re.finditer(r"(punished|punishable)\s+(with|by)\s+|shall (also )?be liable to fine", text):
        rest = text[m.end():]
        stop = re.search(r"(?<!\d)[.:;](\s|$)|\s+and in case of|\s+Explanation|\s+Provided", rest)
        out.append((m.group(0) + rest[:stop.start() if stop else 400]).strip())
    return out


def clause_class(c):
    p = read_punishment(c.replace("punished with", "").replace("punishable with", ""))
    p["relative"] = False
    if re.search(r"liable to fine", c) and not re.search(r"imprisonment|death", c):
        return "fine"
    return severity(p)


def main():
    sch = json.load(open(SCH, encoding="utf-8"))
    bns = json.load(open(BNS, encoding="utf-8"))
    S = {s["num"]: s for s in bns["sections"]}
    rows = sch["part1"]
    covered = {r["section"] for r in rows}
    punishing = {n for n, s in S.items() if PUNISH.search(s["text"])}

    # labels
    bad_labels = []
    for r in rows:
        if r["label"]:
            path = r["label"][len(str(r["section"])):]
            paths = {x["path"] for x in S.get(r["section"], {"subs": []})["subs"]}
            if r["section"] not in S or (path and path not in paths):
                bad_labels.append(r["label"])

    # severity
    reading = defaultdict(list)
    if READING.exists():
        for o in json.load(open(READING, encoding="utf-8"))["offences"]:
            reading[o["sec"]].append(o)
    flags, last_path = [], {}
    for r in rows:
        if r["heading"] or r["severity"] in ("relative", "unknown", "heading"):
            continue
        sec = S[r["section"]]
        path = r["label"][len(str(r["section"])):] if r["label"] else last_path.get(r["section"], "")
        if r["label"]:
            last_path[r["section"]] = path
        top = re.match(r"\(\d+\)", path)
        texts = [x for x in sec["subs"] if not path or x["path"] == path or x["path"].startswith(path)
                 or (top and x["path"].startswith(top.group(0)))]
        if not texts or not any(PUNISH.search(x["text"]) for x in texts):
            texts = sec["subs"]                     # punishment in another subdivision of the section
        cls = []
        for x in texts:
            for c in clauses(x["text"]):
                cls.append((x["path"], clause_class(c), c))
        kinds = {k for _, k, _ in cls}
        if not kinds or r["severity"] in kinds:
            continue
        flags.append({"label": r["label"] or f"{r['section']} (row {r['row_index']})", "section": r["section"],
                      "row_index": r["row_index"], "page": r["page"], "schedule_class": r["severity"],
                      "schedule_text": r["punishment_text"], "offence": r["offence"],
                      "bns_classes": sorted(kinds, key=lambda k: RANK.get(k, -1)),
                      "bns_clauses": [{"path": p, "class": k, "words": c} for p, k, c in cls],
                      "reading": [o for o in reading.get(r["section"], [])]})

    # the hand reading of Chapter XVII: its class must be the class of some row of that provision
    reading_flags, lastp, at = [], {}, []
    for r in rows:
        if r["label"]:
            lastp[r["section"]] = r["label"][len(str(r["section"])):]
        at.append((r["section"], lastp.get(r["section"], ""), r))
    for secs in reading.values():
        for o in secs:
            c = severity({"death": o.get("death", False), "life": o.get("life", False), "maxMonths": o.get("max", 0),
                          "fineOnly": False})
            m = [r for s, pa, r in at if s == o["sec"] and (pa == "" or pa == o["path"] or o["path"].startswith(pa))]
            if m and c not in {r["severity"] for r in m} and not any(r["severity"] in ("relative", "min-only")
                                                                   for r in m):
                reading_flags.append({"reading": o, "reading_class": c,
                                      "rows": [{"label": r["label"], "row_index": r["row_index"],
                                                "class": r["severity"], "text": r["punishment_text"]} for r in m]})

    doc = {
        "rows": len(rows), "headings": sum(r["heading"] for r in rows),
        "sections_covered": sorted(covered),
        "punishing_sections_without_row": [{"section": n, "heading": S[n]["heading"]} for n in sorted(punishing - covered)],
        "rows_for_sections_without_punishing_words": [{"section": n, "heading": S[n]["heading"]}
                                                       for n in sorted(covered - punishing)],
        "rows_for_missing_sections": sorted(covered - set(S)),
        "bad_labels": bad_labels,
        "severity_flags": flags,
        "reading_flags": reading_flags,
    }
    OUT.write_text(json.dumps(doc, indent=1, ensure_ascii=False), encoding="utf-8")
    print(f"{OUT}: {len(rows)} rows, {len(covered)} sections; punishing sections without a row: "
          f"{[x['section'] for x in doc['punishing_sections_without_row']]}; bad labels: {len(bad_labels)}; "
          f"severity flags: {len(flags)}; Chapter XVII reading flags: {len(reading_flags)}")


if __name__ == "__main__":
    main()

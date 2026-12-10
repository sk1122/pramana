"""The 1950 marginal headings, from the side notes of the signed original, put into the replay.

    python3 tools/heading_1950.py sources/constitution1949/wikisource-calligraphed build/history-back.json

The routes that take an article back to 1950 (amend_undo, footnote_undo, manual_replay) take its words back but keep
today's marginal heading, or none at all: the transcription's text has no headings, since the original sets them as side
notes beside the article. Here each page's side notes are paired, top to bottom, with the articles that begin on that
page, and each replayed article's 1950 text is given its 1950 heading:

- where an Act later substituted the article whole (its first change spans the heading), that change now carries the
  heading as well, and the replay still reaches today's text;
- where no change spans the heading, today's heading was not made by any instrument we hold: the article no longer
  reaches today's text from 1950 and is set aside, with both headings, under "headings" (as a difference of the print).
"""
import glob, json, os, re, sys

wiki_dir, hb_p = sys.argv[1:3]
HB = json.load(open(hb_p))


def side_notes():
    out, last = {}, None
    for f in sorted(glob.glob(os.path.join(wiki_dir, "page-*.wiki"))):
        w = open(f).read()
        items = re.findall(r"\| item(\d+)\s*=\s*\{\{block center\s*\|width=(\d+)px\s*\|(.*?)\n\s*\}\}\s*\| x\1\s*=\s*(\d+)"
                           r"\s*\| y\1\s*=\s*(\d+)", w, re.S)
        body = "\n".join(t for _, wd, t, _, _ in items if int(wd) >= 200)
        notes = [(int(y), t) for _, wd, t, _, y in items if int(wd) < 200]
        notes = [re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", re.sub(r"\{\{fine block\|(.*)\}\}", r"\1", t, flags=re.S))).strip()
                 for _, t in sorted(notes)]
        arts = re.findall(r"(?:^|\n)\s*(?:\{\{[^}]*\}\})*\s*'*(\d+[A-Z]*)\.'*\s+(?=\(|[A-Z‘\"])", body)
        if not notes:
            continue
        if len(notes) == len(arts) + 1:
            # a heading carried over from the page before ("…Proclamation of" / "Emergency is in operation."), or a
            # page whose first article began on the page before
            if last and not out[last].endswith("."):
                out[last] += " " + notes[0]
            notes = notes[1:]
        if len(notes) == len(arts):
            for a, n in zip(arts, notes):
                out.setdefault(a, n)
                last = a
    return out


SN = side_notes()
# page 9 sets its three articles in a form the pairing does not read
SN.setdefault("1", "Name and territory of the Union.")
SN.setdefault("2", "Admission or establishment of new States.")
SN.setdefault("3", "Formation of new States and alteration of areas, boundaries or names of existing States.")

loose = lambda s: re.sub(r"[^a-z]", "", s.lower())
HEAD = re.compile(r"(\d+[A-Z]*)\.\s*(.{0,400}?)\.?—")


def apply(x, st):
    b = x.encode()
    if st["op"] == "create":
        return st["new"]
    o = st["old"].encode()
    assert b[st["pos"]:st["pos"] + len(o)] == o
    return (b[:st["pos"]] + st["new"].encode() + b[st["pos"] + len(o):]).decode()


def splice(st, before, after):
    p = 0
    while p < min(len(before), len(after)) and before[p] == after[p]:
        p += 1
    q = 0
    while q < min(len(before), len(after)) - p and before[-1 - q] == after[-1 - q]:
        q += 1
    return dict(st, pos=len(before[:p].encode()), old=before[p:len(before) - q], new=after[p:len(after) - q])


fixed, carried, unexplained = [], [], {}
for a, r in HB["articles"].items():
    if r.get("created") or "base" not in r or a.startswith("S") or a not in SN:
        continue
    if r.get("back_to") != 0 or r.get("diffs") or "scan" in r:
        continue                               # not replayed from 1950
    h50 = re.sub(r"\.$", "", SN[a]).strip()
    base = r["base"]
    num = a + ". "
    if not base.startswith(num):
        if r["steps"] and r["steps"][0]["pos"] == 0:
            # wholly substituted later, its 1950 words given without number: put the number back
            base = num + r["base"]
            # (only the first change moves: the later ones stand on text that already has the number)
            r = dict(r, steps=[dict(r["steps"][0], old=num + r["steps"][0]["old"])] + r["steps"][1:], base=base)
            HB["articles"][a] = r
        else:
            continue
    m = HEAD.match(base)
    if m and loose(m.group(2)) == loose(h50):
        continue                               # already the 1950 heading (read by hand, with the Acts that changed it)
    today_head = (HEAD.match(r["today"]) or [None, None, ""])[2]
    # the base's heading, if it has one: today's heading copied back (a body never starts with today's heading words)
    has = bool(m and m.group(2) and loose(m.group(2)) == loose(today_head))
    cur_h = m.group(2) if has else ""
    if loose(cur_h) == loose(h50):
        continue
    body = base[m.end():] if has else base[len(num):]
    nb = f"{num}{h50}.—{body}"
    texts = [base]
    for st in r["steps"]:
        texts.append(apply(texts[-1], st))
    assert texts[-1] == r["today"], a
    # the first change whose span reaches into the heading
    hend = len((base[:m.end()] if has else num).encode())
    k = next((i for i, st in enumerate(r["steps"]) if st["pos"] <= hend), None)
    if k is None:
        unexplained[a] = {"1950": h50, "today": today_head}
        r["diffs"] = [{"derived": today_head, "scan": h50, "context": "the marginal heading (1950 side note)"}]
        continue
    op, np_ = base[:len(base) - len(body)], nb[:len(nb) - len(body)]
    if not all(t.startswith(op) for t in texts[:k + 1]):
        unexplained[a] = {"1950": h50, "today": today_head, "why": "an earlier change touches the opening"}
        r["diffs"] = [{"derived": today_head, "scan": h50, "context": "the marginal heading (1950 side note)"}]
        continue
    new_texts = [np_ + t[len(op):] for t in texts[:k + 1]]
    new_texts.append(texts[k + 1])
    steps = [splice(r["steps"][i], new_texts[i], new_texts[i + 1]) for i in range(k + 1)] + r["steps"][k + 1:]
    x = nb
    for st in steps:
        x = apply(x, st)
    assert x == r["today"], a
    r["base"], r["steps"] = nb, steps
    r["heading_1950"] = h50 + " (side note of the signed original)"
    (carried if has else fixed).append(a)

HB["headings"] = unexplained
HB["counts"]["1950 headings from the side notes"] = {"put in": len(fixed) + len(carried),
                                                      "today's heading made by no instrument we hold": len(unexplained)}
json.dump(HB, open(hb_p, "w"), ensure_ascii=False, indent=1)
print(f"1950 headings: {len(fixed) + len(carried)} put in, carried by the Act that substituted the article; "
      f"{len(unexplained)} differ from today's with no instrument: {sorted(unexplained)}")

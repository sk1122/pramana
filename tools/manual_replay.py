"""Articles whose history the print's footnotes cannot give, replayed from steps read by hand.

    python3 tools/manual_replay.py build/constitution.json build/history-back.json build/constitution1949-ws.json \
        data/constitution/replay-manual.json

Each entry in the data file lists, for one article, the changes made since 1950 in date order: the Act, its section,
the date the change took effect, the words it replaced and the words it put in, and where that was read (the Act's own
words, or the official print's footnote). The 1950 text is the Wikisource transcription of the signed original, in the
print's spelling and punctuation wherever the two agree word for word (case and punctuation aside); "base_fix" corrects
a transcription slip only where both scans of the 1949 Government print read otherwise (each fix names its evidence).

The steps are applied to the 1950 text in order; each `old` must occur exactly once (or at `nth`). The result must be
today's official text exactly, or the article is refused. An article inserted later ("create") is worked back from
today's text through its later steps, which must each be undone exactly once.

Accepted articles are written into history-back.json (via "manual"); gen_replay_lean.py proves them like the rest.
"""
import os, difflib, json, re, sys

con_p, hb_p, ws_p, man_p = sys.argv[1:5]
_src = open(__file__.replace("manual_replay.py", "amend_apply.py")).read()
_ns = {"re": re, "json": json}
exec(_src[_src.index("def canon"):_src.index("# ------")], _ns)
canon, strip_markers = _ns["canon"], _ns["strip_markers"]

C = json.load(open(con_p))
SEC = {s["num"]: s for s in C["sections"] if not s.get("omitted")}
HB = json.load(open(hb_p))
_W = json.load(open(ws_p))
WS = {a["num"]: a["text"] for a in _W["articles"]}
MAN = json.load(open(man_p))

# Schedule provisions, keyed as footnote_undo keys them: "S7_II_24" (Seventh Schedule, List II, entry 24), "S6_20B"
# (a paragraph of a Schedule). Today's words are the entry's own; the 1950 words the transcription's entry.
for l_, es_ in C["schedules"][6]["lists"].items():
    for e_ in es_:
        if not e_.get("omitted"):
            SEC[f"S7_{l_}_{e_['num']}"] = {"text": e_["num"] + ". " + e_["text"], "schedule": 7}
for sc_ in C["schedules"]:
    for it_ in sc_.get("items", []):
        if not it_.get("omitted"):
            SEC[f"S{sc_['num']}_{it_['num']}"] = {"text": it_["num"] + ". " + it_["text"], "schedule": sc_["num"]}
# the Fifth and Sixth Schedules' paragraphs as the transcription has them (read as footnote_undo reads them)
_fu = open(__file__.replace("manual_replay.py", "footnote_undo.py")).read()
_g = {"re": re, "json": json, "os": __import__("os")}
exec(_fu[_fu.index("def ws_schedule"):_fu.index("s56 = collections.Counter()")], _g)
for sn_, hd_, sp_ in ((5, "Fifth Schedule", "Sixth Schedule"), (6, "Sixth Schedule", "Seventh Schedule")):
    for n_, t_ in _g["ws_schedule"](hd_, sp_).items():
        WS[f"S{sn_}_{n_}"] = t_
for l_, es_ in _W.get("sched7", {}).items():
    for n_, t_ in es_.items():
        WS[f"S7_{l_}_{n_}"] = t_


def loose(t):
    return re.sub(r"[^a-z0-9]+", "", t.replace("’", "'").lower())


def aligned(ws, today):
    """The transcription's words, spelt and punctuated as today's print wherever a word matches (case and
    punctuation aside); where they differ, the transcription's own words."""
    # an oath's two forms ("swear in the name of God/solemnly affirm") stand one above the other in the print, which
    # sets "solemnly affirm" within the next line: where they stand is the page's layout, not the words, so the
    # transcription's "/solemnly affirm" is taken at the place the print gives it
    oath = len(re.findall(r"God\s*/\s*solemnly affirm", ws)) == 1 and today.count("solemnly affirm") == 1
    if oath:
        ws = re.sub(r"God\s*/\s*solemnly affirm", "God", ws)
    A, B = ws.split(" "), today.split(" ")
    # a word matches if its letters and figures do, unless it is an omission mark, or both end in different stops
    key = lambda x: ("*" + x) if "*" in x else re.sub(r"[^a-z0-9()]", "", x.lower()) + (x[-1] if x[-1:] in ".:" else "")
    kb = [key(x) for x in B]
    ka = [key(x) for x in A]
    for i, x in enumerate(A):           # a stop the print lacks is the transcription's style ("(1)." for "(1)")
        if re.search(r"\(\w+\)[.:]$", x) and ka[i][:-1] in kb and ka[i] not in kb:
            ka[i] = ka[i][:-1]
    out = []
    for o, i1, i2, j1, j2 in difflib.SequenceMatcher(None, ka, kb, autojunk=False).get_opcodes():
        if oath and o == "insert" and B[j1:j2] == ["solemnly", "affirm"]:
            out += B[j1:j2]
            continue
        out += B[j1:j2] if o == "equal" else A[i1:i2]
    return canon(" ".join(x for x in out if x))


def find(x, old, nth):
    occ = [m.start() for m in re.finditer(re.escape(old), x)]
    if nth:
        return occ[nth - 1] if len(occ) >= nth else None
    return occ[0] if len(occ) == 1 else None


def splice_step(st, before, after):
    p = 0
    while p < min(len(before), len(after)) and before[p] == after[p]:
        p += 1
    q = 0
    while q < min(len(before), len(after)) - p and before[-1 - q] == after[-1 - q]:
        q += 1
    return {"act": st["act"], "sec": st["sec"], "date": st["date"], "op": "splice", "pos": len(before[:p].encode()),
            "old": before[p:len(before) - q], "new": after[p:len(after) - q], "how": "read by hand: " + st["src"]}


if len(sys.argv) > 5:          # show the 1950 text the steps start from, and today's, for the articles named
    for a in sys.argv[5:]:
        today = canon(strip_markers(SEC[a]["text"]))
        m = re.match(r"\d+[A-Z]*\.\s*(.{0,250}?)\.?—", today)
        print("== 1950", a, "\n" + aligned((today[:m.end()] if m and not a.startswith("S") else a.split("_")[-1] + ". ") + re.sub(r"^\d+[A-Z]*\.\s*", "", canon(WS.get(a, ""))), today))
        print("== today", a, "\n" + today)
    sys.exit()
done, refused = [], {}
for a, e in MAN.items():
    if a.startswith("_"):
        continue
    if a not in SEC:
        refused[a] = "not in today's text"
        continue
    if "dates" in e:
        # the steps were read already (amend_undo / footnote_undo); only their dates were not: each is read here from
        # the print's footnote, which the loader did not attach to the article
        h = HB["articles"].get(a)
        got = 0
        for st in (h or {}).get("steps", []):
            d = next((x for x in e["dates"] if (x["act"], x["sec"]) == (st["act"], st["sec"])), None)
            if d and not st.get("date"):
                st["date"], st["how"] = d["date"], (st.get("how", "") + "; dated by hand: " + d["src"]).lstrip("; ")
            if d and st.get("date") == d["date"]:
                got += 1
        if not h or got != len(e["dates"]) or any(not s.get("date") for s in h["steps"]):
            refused[a] = "dates not all placed"
            continue
        done.append(a)
        continue
    today = canon(strip_markers(SEC[a]["text"]))
    for r in e.get("refs", []):
        # a figure the print sets after a word to refer to an editorial note ("rules1": "See the … Rules, 1950"): not
        # words of the article, so not in the text Lean replays
        k = find(today, r["print"], None)
        if k is None:
            break
        today = today[:k] + r["is"] + today[k + len(r["print"]):]
    else:
        r = None
    if r is not None:
        refused[a] = f"note reference {r['print']!r} not found once"
        continue
    if any(e["steps"][i]["date"] > e["steps"][i + 1]["date"] for i in range(len(e["steps"]) - 1)):
        refused[a] = "steps not in date order"
        continue
    if "create" in e:
        x, back = today, []
        ok = True
        for st in reversed(e["steps"]):
            k = find(x, st["new"], st.get("nth"))
            if k is None:
                refused[a] = f"undoing: {st['new'][:60]!r} not found once"
                ok = False
                break
            x = x[:k] + st["old"] + x[k + len(st["new"]):]
        if not ok:
            continue
        cr = e["create"]
        steps, cur = [{"act": cr["act"], "sec": cr["sec"], "date": cr["date"], "op": "create", "new": x,
                       "how": "read by hand: " + cr["src"]}], x
        for st in e["steps"]:
            k = find(cur, st["old"], st.get("nth"))
            nxt = cur[:k] + st["new"] + cur[k + len(st["old"]):]
            steps.append(splice_step(st, cur, nxt))
            cur = nxt
        assert cur == today, a
        if any(s["date"] < cr["date"] for s in steps):
            refused[a] = "a change before the insertion"
            continue
        HB["articles"][a] = {"back_to": cr["act"], "created": True, "steps": steps, "today": today, "via": "manual"}
        if "schedule" in SEC[a]:
            HB["articles"][a]["schedule"] = SEC[a]["schedule"]
        done.append(a)
        continue
    if "ws" in e:
        WS[a] = e["ws"]["text"]
    if a not in WS:
        refused[a] = "no 1949 text"
        continue
    m = re.match(r"\d+[A-Z]*\.\s*(.{0,250}?)\.?—", today)
    num = a.split("_")[-1]
    head = today[:m.end()] if m and not e.get("no_heading") and not a.startswith("S") else f"{num}. "
    base = aligned(head + re.sub(r"^\d+[A-Z]*\.\s*", "", canon(WS[a])), today)
    for f in e.get("base_fix", []):
        k = find(base, f["was"], None)
        if k is None:
            refused[a] = f"base fix {f['was'][:40]!r} not found once"
            break
        base = base[:k] + f["is"] + base[k + len(f["was"]):]
    else:
        cur, steps, bad = base, [], None
        for st in e["steps"]:
            if st["old"] == "*BODY*":
                # the whole article substituted: everything after its number, for today's words after its number
                # (the steps after this one, if any, must start from today's words as substituted)
                n0 = len(a.split("_")[-1]) + 2
                nw = today[n0:] if st["new"] == "*TODAY*" else st["new"]
                for x_, y_ in st.get("today_sub", []):      # what a later step changed in it, as it stood then
                    assert nw.count(x_) == 1, (a, x_)
                    nw = nw.replace(x_, y_)
                st = dict(st, old=cur[n0:], new=nw)
            k = find(cur, st["old"], st.get("nth"))
            if k is None:
                bad = f"{st['old'][:60]!r} not found once (Act {st['act']})"
                if os.environ.get("SHOW") == a:            # SHOW=<key>: the text the step was looked for in
                    print(cur)
                break
            nxt = cur[:k] + st["new"] + cur[k + len(st["old"]):]
            steps.append(splice_step(st, cur, nxt))
            cur = nxt
        if bad:
            refused[a] = bad
            continue
        if cur != today:
            sm = difflib.SequenceMatcher(None, cur, today, autojunk=False)
            d = [(cur[max(0, i1 - 25):i2 + 5], today[max(0, j1 - 25):j2 + 5]) for o, i1, i2, j1, j2 in sm.get_opcodes() if o != "equal"]
            refused[a] = f"does not reach today's text: {d[:2]}"
            continue
        HB["articles"][a] = {"back_to": 0, "base": base, "steps": steps, "today": today, "via": "manual",
                             "note_refs": [r["print"] + ": " + r["note"] for r in e.get("refs", [])],
                             "witness": ("both 1949 scans (the transcription lacks it)" if "ws" in e else "transcription")
                             + (" (corrected by both scans)" if e.get("base_fix") else "")}
        if "schedule" in SEC[a]:
            HB["articles"][a]["schedule"] = SEC[a]["schedule"]
        done.append(a)

HB["counts"]["replayed from steps read by hand"] = len(done)
for a in done:                       # read by hand now: no longer among the provisions the footnotes could not replay
    HB.get("unreplayed", {}).pop(a, None)
    HB.get("unreplayed_1949", {}).pop(a, None)
json.dump(HB, open(hb_p, "w"), ensure_ascii=False, indent=1)
print(len(done), "articles replayed from steps read by hand;", len(refused), "refused")
for a, why in refused.items():
    print("  refused", a, why)

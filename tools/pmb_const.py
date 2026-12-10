"""What the Private Members' Bills to amend the Constitution ask for: read each one we hold and apply it to today's text.

    python3 tools/pmb_const.py <bills dir> build/constitution-today-base.json data/constitution/invariants.tsv \
        build/pmb-const.json

For each Private Member's Bill whose title is "The Constitution (… Amendment) Bill" (Orders excluded):

  asks      the articles and Schedules named in its title ("Amendment of articles 302 and 304", "Insertion of new
            article 51B") — sansad.in's own description
  read      its introduced text (PDF from sansad.in), parsed by tools/amend_parse.py --bill and applied to today's
            official text by tools/amend_apply.py, the same pipeline as the Government Bills in IndiaLaw.Constitution.Bills
  applies   every instruction read was placed in today's text; "old words gone" means a quoted word or unit the Bill
            changes is no longer in today's text (the Constitution moved on since the Bill was introduced)
  breaks    invariants of data/constitution/invariants.tsv whose words no longer stand after the Bill

A reading by scripts; Lean proves the Bills that break an invariant (tools/gen_pmb_lean.py).
"""
import collections, json, os, re, subprocess, sys, tempfile

bdir, base_p, inv_p, out = sys.argv[1:5]
recs = json.load(open(os.path.join(bdir, "bills.json")))
man = {}
for ln in open(os.path.join(bdir, "MANIFEST.tsv")):
    f = ln.rstrip("\n").split("\t")
    if len(f) >= 2 and f[0].startswith("http"):
        man[f[0]] = os.path.join(bdir, f[1].split("out/", 1)[-1])
TOOLS = os.path.dirname(os.path.abspath(__file__))


def canon(t):  # the canonical form of tools/gen_bills_lean.py
    t = t.replace("“", '"').replace("”", '"').replace("‘", "'").replace("’", "'").replace("`", "'")
    t = re.sub(r"\s*(?:—|–|-{2,3})\s*", "—", t)
    t = re.sub(r"([.:,;])\s*-(?=\s|[A-Z(\"'])", r"\1—", t)
    t = re.sub(r"\s+", " ", t)
    t = re.sub(r"\s+([,;:.)])", r"\1", t).replace("( ", "(")
    return t.strip()


base = {a["num"]: canon(a["text"]) for a in json.load(open(base_p))["articles"]}
inv = []
for ln in open(inv_p):
    if ln.startswith("#") or not ln.strip():
        continue
    i, a, w, m = ln.rstrip("\n").split("\t")
    inv.append((i, a, canon(w), m))

ART = re.compile(r"(?:articles?|Schedules?|Part)\s+((?:[\dIVXL]+[A-Z]*(?:\s*\(\d+\))?(?:,\s*|\s+and\s+)?)+)", re.I)


def asks(name):
    m = re.search(r"\((?:[^()]*(?:Amendment|Insertion|Omission|Substitution)[^()]*)\)\s*$", name) or \
        re.search(r"Bill,\s*\d{4}\.?\s*\((.*)\)", name)
    t = m.group(0) if m else ""
    arts = []
    for g in ART.finditer(t):
        kind = g.group(0).split()[0].lower().rstrip("s")
        for x in re.split(r",\s*|\s+and\s+", g.group(1)):
            x = re.sub(r"\s*\(\d+\)", "", x.strip())
            if x:
                arts.append(x if kind == "article" else f"{kind.capitalize()} {x}")
    verb = "insert" if re.search(r"Insertion", t) else "omit" if re.search(r"Omission", t) else "amend"
    return verb, arts


seen, rows = set(), []
for r in recs:
    n = r.get("billName") or ""
    if r.get("billType") != "Private Member" or not re.search(r"Constitution\b[^()]*\)?\s*\(?[^()]*Amendment", n) \
            or re.search(r"\bOrders?\b", n):
        continue
    k = (re.sub(r"[^a-z0-9]+", " ", n.lower()).strip(), r.get("billIntroducedFile") or n)
    if k in seen:
        continue
    seen.add(k)
    verb, arts = asks(n)
    row = {"bill": n, "house": r["_listedIn"], "year": r.get("billYear"), "no": r.get("billNumber"),
           "member": r.get("billIntroducedBy"), "status": r.get("status") or "not given", "verb": verb, "asks": arts}
    pdf = man.get(r.get("billIntroducedFile") or "")
    if pdf and os.path.exists(pdf):
        with tempfile.TemporaryDirectory() as td:
            pj, aj = os.path.join(td, "b.json"), os.path.join(td, "a.json")
            p = subprocess.run(["python3", os.path.join(TOOLS, "amend_parse.py"), "--bill", pdf, "0", pj],
                               capture_output=True, text=True)
            if p.returncode == 0 and os.path.exists(pj):
                b = json.load(open(pj))
                ch = [c for a in b.get("acts", [b]) for c in a.get("changes", [])] if isinstance(b, dict) else []
                row["instructions"] = len(ch)
                q = subprocess.run(["python3", os.path.join(TOOLS, "amend_apply.py"), base_p, pj, os.path.join(os.path.dirname(base_p), "constitution.json"), aj],
                                   capture_output=True, text=True)
                if q.returncode == 0 and os.path.exists(aj):
                    a = json.load(open(aj))
                    res = a.get("results", {})
                    row["placed"], row["skipped"] = res.get("ok", 0), res.get("skip", 0)
                    row["touched"] = sorted(set(a.get("differ", [])) | set(a.get("extra", [])))
                    fin = {x: canon(a["state"][x]) for x in row["touched"] if x in a.get("state", {})}
                    row["omits"] = [x for x in a.get("missing", [])]
                    row["breaks"] = [i for i, art, w, _ in inv if (art in fin and w not in fin[art]) or art in row["omits"]]
                    if row["breaks"] and res.get("skip", 0) == 0:
                        os.makedirs("build/pmb", exist_ok=True)
                        row["applied"] = f"build/pmb/m{len(rows)}.json"
                        json.dump(a, open(row["applied"], "w"), ensure_ascii=False)
                else:
                    row["apply_error"] = (q.stderr or "").strip().splitlines()[-1:] or ["no output"]
            else:
                row["parse_error"] = (p.stderr or "").strip().splitlines()[-1:] or ["no output"]
    else:
        row["text"] = "not downloaded"
    rows.append(row)

c = collections.Counter()
for r in rows:
    c["bills"] += 1
    c["text held"] += "text" not in r
    c["read"] += r.get("instructions", 0) > 0
    c["applies"] += r.get("instructions", 0) > 0 and r.get("skipped", 1) == 0 and r.get("placed", 0) > 0
    c["applies in part"] += r.get("placed", 0) > 0 and r.get("skipped", 0) > 0
    c["breaks an invariant"] += bool(r.get("breaks"))
arts = collections.Counter(a for r in rows for a in r["asks"])
json.dump({"counts": c, "most_asked": arts.most_common(40), "bills": rows}, open(out, "w"), ensure_ascii=False, indent=1)
print(dict(c)); print(arts.most_common(15))
# The Bills that break an invariant, for tools/gen_bills_lean.py (IndiaLaw/Bills/Members.lean)
lab, args = {}, []
for k, r in enumerate(rows):
    if r.get("applied"):
        m = os.path.basename(r["applied"])[:-5]
        lab[m] = f"{r['bill'].strip()} ({r['house']}, Bill No. {r['no']}, introduced by {r['member']}; {r['status'].lower()})"
        args.append(f"{m}:{r['applied']}")
os.makedirs("build/pmb", exist_ok=True)
json.dump(lab, open("build/pmb/labels.json", "w"), ensure_ascii=False, indent=1)
open("build/pmb/args.txt", "w").write(" ".join(args))

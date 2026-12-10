"""Read the rules of every central Act in the official India Code text and generate their Lean modules.

    python3 tools/act_rules_all.py build/indiacode build/act-rules-summary.json

Each Act gets IndiaLaw/Acts/Rules/<Name>/ (its rules, the section texts they quote, and theorems that every quote
stands in its section and every kind follows from its modal phrase), by tools/rules.py in Act mode.
IndiaLaw/Acts/AllRules.lean imports them all. Acts with no rule read are left out.
The three criminal codes keep their Gazette-text modules (Bns, Bnss, Bsa) and are not repeated here.
"""
import json, os, re, shutil, subprocess, sys, glob
from concurrent.futures import ThreadPoolExecutor

src, out = sys.argv[1], sys.argv[2]
ROOT = "IndiaLaw/Acts/Rules"
SKIP = re.compile(r"^the-bharatiya-(nyaya|nagarik|sakshya)")


def name(slug):
    w = re.sub(r"[^a-z0-9]+", " ", slug.lower()).split()
    if w and w[0] == "the":
        w = w[1:]
    n = "".join(x.capitalize() for x in w)
    return ("A" + n if n[:1].isdigit() else n)[:90] or "Act"


files = [f for f in sorted(glob.glob(os.path.join(src, "*.json"))) if not SKIP.match(os.path.basename(f))]
names, seen = {}, set()
for f in files:
    n = name(os.path.basename(f)[:-5])
    while n in seen or n in ("Bns", "Bnss", "Bsa"):
        n += "X"
    seen.add(n)
    names[f] = n
# remove modules of Acts no longer in the corpus (only generated folders, never the three codes)
for d in glob.glob(os.path.join(ROOT, "*")):
    b = os.path.basename(d)
    if os.path.isdir(d) and b not in seen and b not in ("Bns", "Bnss", "Bsa"):
        shutil.rmtree(d)


def run(f):
    n = names[f]
    tmp = f"build/act-rules/{n}.json"
    p = subprocess.run([sys.executable, "tools/rules.py", f, tmp, n], capture_output=True, text=True)
    m = re.match(r"(\d+) rule phrases, (\d+) rules", p.stdout)
    if p.returncode != 0 or not m or m.group(1) == "0":
        shutil.rmtree(os.path.join(ROOT, n), ignore_errors=True)
        return f, n, 0, (p.stderr.strip().splitlines() or [""])[-1][:200]
    return f, n, int(m.group(2)), ""


os.makedirs("build/act-rules", exist_ok=True)
with ThreadPoolExecutor(max_workers=os.cpu_count() or 4) as ex:
    res = list(ex.map(run, files))
ok = [(f, n, k) for f, n, k, e in res if k]
errs = [(os.path.basename(f), e) for f, n, k, e in res if not k and e]
with open("IndiaLaw/Acts/AllRules.lean", "w") as fh:
    fh.write("".join(f"import IndiaLaw.Acts.Rules.{n}.Rules\n" for _, n, _ in ok))
    fh.write("\n/-! The rules of every central Act read from the official India Code text (tools/act_rules_all.py); "
             "each Act's module proves its quotes and kinds. -/\n")
json.dump({"acts": len(ok), "rules": sum(k for _, _, k in ok), "errors": errs,
           "by_act": {os.path.basename(f)[:-5]: {"module": n, "rules": k} for f, n, k in ok}},
          open(out, "w"), indent=1)
print(f"{len(ok)} Acts with rules, {sum(k for _, _, k in ok)} rules; {len(files) - len(ok)} without "
      f"({len(errs)} errors)")
for e in errs[:5]:
    print("  error:", e)

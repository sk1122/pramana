"""Read the central Acts India Code lacks (build/sansad-acts.json, from tools/sansad_acts.py) from sansad.in's text of
the Bill as passed by both Houses, into build/indiacode/<slug>.json like any India Code Act.

Bill pages print side notes in the left or the right margin; the main column (tools/pdfcol.py) is read on every page and
each "12. Words" line starts a section (tools/parse_indiacode.py --plain).
"""
import json, os, shutil, subprocess, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pdfcol import main_column_text  # noqa: E402

os.makedirs("sources/sansad-acts", exist_ok=True)
for r in json.load(open("build/sansad-acts.json")):
    if not (r["principal"] and r["pdf"]):
        continue
    dst = f"sources/sansad-acts/{r['slug']}.pdf"
    shutil.copyfile(r["pdf"], dst)
    t = f"build/indiacode-txt/{r['slug']}.col.txt"
    open(t, "w").write(main_column_text(dst, lo=0.168, hi=0.80))
    p = f"build/indiacode/{r['slug']}.json"
    subprocess.run(["python3", "tools/parse_indiacode.py", t, p, "--id", r["slug"], "--title", r["title"], "--plain"],
                   capture_output=True)
    if not os.path.exists(p):
        continue
    a = json.load(open(p))
    a.update(act=r["title"], act_no=r["act_no"],
             source_note=f"sansad.in, {r['house']} Bill No. {r['bill_no']} as passed by both Houses (India Code lacks this Act)")
    json.dump(a, open(p, "w"), ensure_ascii=False)
    print(r["slug"], len(a["sections"]), "sections")

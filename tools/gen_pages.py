"""The site as several pages with one menu: Home, Constitution, Bills, Central laws, States, How sure.

    python3 tools/gen_pages.py build/site-full.html build/history-back.json site/

build/site-full.html is the one long page tools/gen_site.py writes (every finding, its script and its data). This
script splits it: the data goes to site/data.js and the script to site/app.js (loaded once, cached by every page), and
each page carries only its own sections. A few summary charts are added from the same data; nothing here computes a
new finding. Each section keeps its line saying how sure it is.
"""
import collections, html, json, math, os, re, subprocess, sys

full_p, hb_p, out = sys.argv[1:4]
src = open(full_p).read()
i = src.index("const D=")
D = json.loads(src[i + 8:src.index("\n", i)].rstrip(";"))
HB = json.load(open(hb_p))["articles"] if os.path.exists(hb_p) else {}
CON_P = os.path.join(os.path.dirname(hb_p), "constitution.json")
E = lambda x: html.escape(str(x))

# --- how sure each finding is: graded from evidence by tools/grade_findings.py into data/finding-grades.json ---------
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GR_P = os.path.join(ROOT, "data", "finding-grades.json")
subprocess.run([sys.executable, os.path.join(ROOT, "tools", "grade_findings.py"), os.path.abspath(full_p), GR_P], check=True, cwd=ROOT)
GR = json.load(open(GR_P))


def glab_def(g):
    return f'<span class="gr gr-{g}">{ {"p": "proved", "m": "proved of a model", "c": "checked by program", "r": "read"}[g]}</span>'


def glab(key):
    """The small label for a finding: its grade, with the theorem or script behind it on hover."""
    f = GR["findings"][GR["labels"].get(key, key)]
    return f'<span class="gr gr-{f["g"]}" title="{E(f["evidence"])}">{E(f["grade"])}</span>'


# the rows the page's script draws carry their grade too: [grade code, evidence], in the order of the rows in D
D["grades"] = {k: GR["rows"][k] for k in ("dead", "omitted", "wrong", "pending", "limits", "bills", "pmbc", "billrows", "fines")}
D["grades"]["flagkind"], D["grades"]["wrongk"] = GR["flagkind"], GR["wrongk"]


def fmt(n):
    """Indian digit grouping, as the script's toLocaleString('en-IN'): 1,54,900."""
    s_ = str(int(n))
    if len(s_) > 3:
        head, tail = s_[:-3], s_[-3:]
        head = ",".join([head[max(0, k - 2):k] for k in range(len(head), 0, -2)][::-1])
        s_ = head + "," + tail
    return s_


# --- the parts of the long page ----------------------------------------------------------------------------------
SECT = {m.group(1): m.group(0) for m in re.finditer(r'<section class="f" id="([\w-]+)">.*?</section>', src, re.S)}
script = src[src.index("<script>", src.index("<footer")) + 8:src.rindex("</script>")]
script = script.replace(script[script.index("const D="):script.index("\n", script.index("const D=")) + 1], "")
# a section's element may be on another page: $ then gives a detached element, so every drawing runs harmlessly
script = ("const GL=g=>g?`<span class=\"gr gr-${g[0]}\" title=\"${g[1].replace(/\"/g,'&quot;')}\">${{p:'proved',m:'proved of a model',c:'checked by program',r:'read'}[g[0]]}</span>`:'';\n" + script)
for _old, _new in [
        ("D.stale.dead.map(d=>`<tr><td>${d.t}, s.${d.sec}</td>", "D.stale.dead.map((d,i)=>`<tr><td>${d.t}, s.${d.sec} ${GL(D.grades.dead[i])}</td>"),
        ("(wAll?D.wrong:D.wrong.slice(0,8)).map(w=>", "(wAll?D.wrong:D.wrong.slice(0,8)).map((w,i)=>"),
        (r"<td>${w.r.replace(/^as worded it names [\w-]+ /,'names ')}</td>", r"<td>${w.r.replace(/^as worded it names [\w-]+ /,'names ')} ${GL(D.grades.wrong[i])}</td>"),
        ('D.omitted_refs.map(r=>`<tr><td>${r.src}${r.path}</td><td class="q">${r.raw}</td><td class="red">article ${r.to}, deleted</td>',
         'D.omitted_refs.map((r,i)=>`<tr><td>${r.src}${r.path}</td><td class="q">${r.raw}</td><td class="red">article ${r.to}, deleted ${GL(D.grades.omitted[i])}</td>'),
        ("hov(r,`<b>${p.act} Amendment, ${p.year}</b><br>${p.note}`)", "hov(r,`<b>${p.act} Amendment, ${p.year}</b> ${GL(D.grades.pending[i])}<br>${p.note}`)"),
        ("L.map(r=>`<tr><td>${r.art}</td>", "L.map((r,i)=>`<tr><td>${r.art}</td>"),
        ("<td>${T[r.today]}</td></tr>`)", "<td>${T[r.today]} ${GL(D.grades.limits[i])}</td></tr>`)"),
        ("${b.broken.map(x=>`<tr><td>${x.says}</td>", "${b.broken.map(x=>`<tr><td>${x.says} ${GL(D.grades.bills[b.n+'|'+x.id])}</td>"),
        ("C.breaks.map(b=>`<tr><td>${b.bill}<br>", "C.breaks.map((b,i)=>`<tr><td>${b.bill} ${GL(D.grades.pmbc[i])}<br>"),
        ("b.rows.slice(0,200).map(r=>", "b.rows.slice(0,200).map((r,i)=>"),
        ("<td class=\"red\">not in the Act's text: to be read by a person</td>", "<td class=\"red\">not in the Act's text: to be read by a person ${GL(D.grades.billrows[i])}</td>"),
        ("<td>${f.s}</td></tr>`).join('')", "<td>${f.s} ${GL(D.grades.fines[f.t+'|'+f.s+'|'+f.r])}</td></tr>`).join('')"),
        ("${f[3]=='proved'?'<span class=\"pill p\">proved</span>':'<span class=\"pill\">flag</span>'}",
         "${GL(f[0]=='wrong level word'?D.grades.wrongk[x.t+'|'+f[1]]:D.grades.flagkind[f[0]])}")]:
    assert script.count(_old) == 1, _old
    script = script.replace(_old, _new)
script = script.replace("const $=id=>document.getElementById(id)", "const $=id=>document.getElementById(id)||Object.assign(document.createElement('div'),{value:'',checked:false})", 1)
FOOT = re.search(r"<footer>.*?</footer>", src, re.S).group(0)
PIECES0 = [x for x in re.split(r"\n(?=// )", script) if x.strip()]
ALLIDS = set(re.findall(r'id="([\w-]+)"', src))
PIECE_IDS = [set(re.findall(r"'([\w-]+)'", x)) & ALLIDS - {"tip"} for x in PIECES0]


DECL = [set(re.findall(r"(?m)^(?:function |const |let )([A-Za-z_$][\w$]*)", x)) for x in PIECES0]


def needed(body, inline=""):
    """The script pieces a page needs: the first (shared helpers), those that draw an element on it or none at all,
    and any piece whose functions or constants a needed piece (or the page's own inline script) uses."""
    here = set(re.findall(r'id="([\w-]+)"', body))
    need = {k for k in range(len(PIECES0)) if k == 0 or not (PIECE_IDS[k] or DECL[k]) or PIECE_IDS[k] & here}
    while True:
        text = inline + "".join(PIECES0[k] for k in need)
        more = {k for k in range(len(PIECES0)) if k not in need and any(re.search(r"\b" + re.escape(n) + r"\b", text) for n in DECL[k])}
        if not more:
            return sorted(need)
        need |= more


def apps(body, inline=""):
    return "".join(f'<script src="app-{k}.js"></script>' for k in needed(body, inline))


PAGES = [  # file, English, Hindi, sections from the long page
    ("index.html", "Home", "मुखपृष्ठ", []),
    ("constitution.html", "Constitution", "संविधान", ["onday", "powers", "limits", "pending", "refs", "write"]),
    ("bills.html", "Bills", "विधेयक", ["bills", "allbills"]),
    ("laws.html", "Central laws", "केंद्रीय क़ानून", ["codes", "checked", "names", "fines", "power", "repeal", "lookup", "flags"]),
    ("states.html", "States", "राज्य", []),
    ("method.html", "How sure", "पद्धति", ["trust"]),
    ("use.html", "Use it", "उपयोग", []),
]
PAGEOF = {s: p for p, _, _, ss in PAGES for s in ss}
PAGEOF.update({"pmb": "bills.html", "states": "states.html", "replay": "constitution.html", "amend": "constitution.html"})

# --- the look: Jaipur, kept quiet. Off-white paper, blue-pottery cobalt for ink, the pink of the old city's walls as the one
# accent, marigold and turquoise only inside charts. A jharokha arch drawn in a single line, and a block-print buti.
# Light is the default whatever the system says; dark is there only for those who ask for it with the button.
PINK, COBALT = "#c2574b", "#1f3d7a"
BUTI = ("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='%23c2574b'%3E"
        "%3Ccircle cx='8' cy='3.6' r='2.3'/%3E%3Ccircle cx='8' cy='12.4' r='2.3'/%3E%3Ccircle cx='3.6' cy='8' r='2.3'/%3E%3Ccircle cx='12.4' cy='8' r='2.3'/%3E"
        "%3C/g%3E%3Ccircle cx='8' cy='8' r='1.6' fill='%23faf8f4'/%3E%3C/svg%3E")
LIGHT = ("--paper:#faf8f4;--ink:#1f2a44;--soft:#5f6474;--rule:#e7e1d9;--card:#ffffff;--red:#b2412f;--gold:#c48a1e;--teal:#2a7c8c;"
         "--blue:#1f3d7a;--saffron:#c2574b;--green:#2a7c8c;--indigo:#1f3d7a")
DARK = ("--paper:#14182a;--ink:#eeeae4;--soft:#a3a7b6;--rule:#2a3048;--card:#1a1f35;--red:#e98b78;--gold:#e2b55a;--teal:#6cc0cc;"
        "--blue:#9db4ee;--saffron:#e78f82;--green:#6cc0cc;--indigo:#9db4ee")
CSS = src[src.index("<style>") + 7:src.index("</style>")]
CSS = re.sub(r":root\{[^}]*\}", ":root{" + LIGHT + "}", CSS, count=1)
CSS = re.sub(r"@media \(prefers-color-scheme:dark\)\{:root\{[^}]*\}\}", "", CSS, count=1)
CSS += """
html[data-theme=dark]{%DARK%}
body{background:var(--paper)}
.dev{font-family:"Kohinoor Devanagari","Noto Sans Devanagari","Devanagari Sangam MN",sans-serif}
header.top{background:var(--paper);border-bottom:1px solid var(--rule);position:sticky;top:0;z-index:5}
header.top .wrap{display:flex;align-items:stretch;height:64px;padding-top:0;padding-bottom:0;gap:28px;flex-wrap:nowrap}
header.top .wrap>a{display:flex;align-items:center}
header.top nav{align-items:stretch}
header.top nav a{display:flex;align-items:center;margin-bottom:-1px!important}
.sbox{margin-left:auto;align-self:center}
button.theme{align-self:center;margin-left:0!important}
@media (max-width:900px){header.top .wrap{flex-wrap:wrap;height:auto;padding-top:10px;gap:8px 20px}header.top nav{order:3;flex-basis:100%;overflow-x:auto;scrollbar-width:none}header.top nav::-webkit-scrollbar{display:none}button.theme{order:1;margin-left:auto!important}.sbox{order:2;flex-basis:100%;margin:0!important}.sbox input{width:100%!important}.sres{width:100%!important}header.top nav a{padding:10px 9px}}
header.top b{color:var(--ink);font:600 16px "Iowan Old Style",Palatino,Georgia,serif;display:flex;align-items:center;gap:10px}
header.top b svg{flex:none}
.nm{display:flex;flex-direction:column;line-height:1.1;font-size:19px;letter-spacing:.01em}
.nm small{font:400 12px -apple-system,system-ui,sans-serif;color:var(--soft);letter-spacing:0;margin-top:2px}
header.top nav{display:flex;flex-wrap:nowrap;gap:2px}
header.top .wrap{max-width:1240px}header.top b{white-space:nowrap}
@media (max-width:1240px){header.top nav a .dev{display:none}}

header.top nav a{color:var(--soft);margin:0;padding:0 9px;white-space:nowrap;font-size:14px;border-bottom:2px solid transparent}
header.top nav a:hover{color:var(--ink)}
header.top nav a.on{color:var(--ink);border-bottom-color:var(--saffron)}
header.top nav a .dev{font-size:11px;color:var(--saffron);margin-left:5px}
.sbox{position:relative}.sbox input{background:var(--card);border:1px solid var(--rule);color:var(--ink);border-radius:6px;padding:6px 10px;width:190px;font-size:14px}
.sbox input::placeholder{color:var(--soft)}.sbox input:focus{outline:2px solid var(--saffron);outline-offset:1px}
.sres{position:absolute;right:0;top:38px;width:380px;max-height:420px;overflow:auto;background:var(--card);color:var(--ink);
 border:1px solid var(--rule);border-radius:6px;box-shadow:0 12px 30px rgba(31,42,68,.12);display:none;z-index:9}
.sres a{display:flex;justify-content:space-between;gap:10px;padding:8px 12px;color:var(--ink);text-decoration:none;font-size:14px;border-bottom:1px solid var(--rule)}
.sres a:hover{background:var(--paper)}.sres a span{color:var(--soft);font-size:12px;flex:none}
button.theme{background:none;border:1px solid var(--rule);color:var(--soft);border-radius:6px;padding:5px 10px;font-size:13px;cursor:pointer;margin-left:auto}
.band{height:8px;background:url("%BUTI%") repeat-x center/12px 8px;opacity:.55;margin-top:10px}
.phero{position:relative;padding:44px 0 34px;min-height:260px}
.phero>*{position:relative}
.phero .dev{font-size:20px;color:var(--saffron);margin:0 0 6px}
.phero h1{font-size:44px;line-height:1.1;margin:0 0 14px;font-weight:600;max-width:720px;font-family:"Iowan Old Style",Palatino,Georgia,serif}
.phero p{font-size:19px;color:var(--soft);max-width:620px;margin:0}
.arch{position:absolute!important;right:10px;top:18px;width:190px;height:250px}
.nums{border-top:1px solid var(--rule)}
.nums b{color:var(--blue)}
section.f{border-top:0;padding:36px 0 10px;position:relative}
section.f:before{content:"";display:block;height:14px;margin:0 0 28px;
 background:url("%BUTI%") center/12px 12px no-repeat,linear-gradient(var(--rule),var(--rule)) left center/calc(50% - 16px) 1px no-repeat,
 linear-gradient(var(--rule),var(--rule)) right center/calc(50% - 16px) 1px no-repeat}
.kicker{color:var(--saffron)}
h2{font-size:30px;font-family:"Iowan Old Style",Palatino,Georgia,serif}
.lede{font-size:18px}
.lede.cut{max-height:5.1em;overflow:hidden;-webkit-mask-image:linear-gradient(#000 55%,transparent);mask-image:linear-gradient(#000 55%,transparent)}
button.more{display:inline-block;margin:-8px 0 16px;background:none;border:1px solid var(--saffron);color:var(--saffron);border-radius:6px;padding:4px 12px;cursor:pointer}
details.how{margin:14px 0 0}details.how summary{font:600 13px -apple-system,system-ui,sans-serif;color:var(--blue);cursor:pointer}
details.how .proof{margin-top:6px}
.proof{border-left-color:var(--rule)}.proof code{color:var(--blue)}
.badge{border-radius:4px}.b-proved{background:var(--blue);color:var(--paper)}.b-mixed{border-color:var(--blue);color:var(--blue)}.b-read{border-color:var(--gold);color:var(--gold)}
.card{border-radius:6px}
.gr{display:inline-block;font:600 11px/1.6 -apple-system,system-ui,sans-serif;letter-spacing:.02em;padding:0 6px;border:1px solid;border-radius:3px;margin-left:6px;vertical-align:middle;white-space:nowrap;text-transform:none}
.gr-p{background:var(--blue);border-color:var(--blue);color:var(--paper)}.gr-m{border-color:var(--blue);color:var(--blue)}
.gr-c{border-color:var(--teal);color:var(--teal)}.gr-r{border-color:var(--gold);color:var(--gold)}
details.case{border-top:1px solid var(--rule);margin:0;padding:14px 0;max-width:860px}
details.case summary{cursor:pointer;font:600 16px -apple-system,system-ui,sans-serif;list-style:none}
details.case summary::-webkit-details-marker{display:none}
details.case summary:before{content:"+";display:inline-block;width:22px;color:var(--saffron);font-weight:700}
details.case[open] summary:before{content:"-"}
details.case summary span{display:block;font:400 14px/1.45 -apple-system,system-ui,sans-serif;color:var(--soft);margin:4px 0 0 22px}
details.case[open] summary span{display:none}
details.case p{margin:10px 0 2px 22px}
.tiles{display:grid;grid-template-columns:repeat(3,1fr);gap:0;margin:30px 0;border-top:1px solid var(--rule)}
.tile{display:block;text-decoration:none;color:var(--ink);padding:20px 22px 16px 0;border-bottom:1px solid var(--rule)}
.tile:hover h3{color:var(--saffron)}
.tile .dev{color:var(--saffron);font-size:14px}
.tile h3{font:600 21px/1.2 "Iowan Old Style",Palatino,Georgia,serif;margin:2px 0 6px}
.tile .n{font:600 30px -apple-system,system-ui,sans-serif;letter-spacing:-.02em;color:var(--blue)}
.tile .s{font:13px/1.4 -apple-system,system-ui,sans-serif;color:var(--soft);min-height:36px}
.tile svg{display:block;width:100%;height:56px;margin-top:10px;opacity:.85}
.finds{list-style:none;padding:0;margin:10px 0 0;counter-reset:f}
.finds li{counter-increment:f;display:grid;grid-template-columns:40px 1fr;gap:10px;padding:12px 0;border-bottom:1px solid var(--rule);font-size:17px}
.finds li:before{content:counter(f);font:600 17px "Iowan Old Style",Palatino,Georgia,serif;color:var(--saffron)}
.finds a{color:var(--ink);text-decoration:none;border-bottom:1px solid var(--rule)}.finds a:hover{border-color:var(--saffron)}
.finds small{display:block;font:13px -apple-system,system-ui,sans-serif;color:var(--soft);margin-top:3px}
.bars{margin:14px 0 6px}.bars .r{display:grid;grid-template-columns:250px 1fr 120px;gap:12px;align-items:center;padding:5px 0;font:14px -apple-system,system-ui,sans-serif}
.bars .t{height:10px}.bars .t i{display:block;height:100%;background:var(--saffron);border-radius:2px}
.bars .t i.teal{background:var(--teal)}.bars .t i.blue{background:var(--blue)}.bars .t i.gold{background:var(--gold)}
.bars .v{text-align:right;color:var(--soft)}
.mean{font:15px/1.55 -apple-system,system-ui,sans-serif;border-left:2px solid var(--saffron);padding:2px 0 2px 14px;margin:16px 0 0;max-width:760px}
.story{display:grid;grid-template-columns:220px 1fr;gap:20px;align-items:end;padding:22px 0;margin:26px 0 0;border-top:1px solid var(--rule);border-bottom:1px solid var(--rule)}
.story .slab b{display:block;font:600 52px "Iowan Old Style",Palatino,Georgia,serif;color:var(--saffron);font-variant-numeric:tabular-nums}
.story .slab span{display:block;font:15px -apple-system,system-ui,sans-serif}.story .slab .dev{color:var(--blue);font-size:14px}
.story small{display:block;color:var(--soft);font:12px/1.4 -apple-system,system-ui,sans-serif;margin:6px 0 8px}.story svg{width:100%;height:160px}
@media (max-width:560px){.story{grid-template-columns:1fr}}
.heads{display:grid;grid-template-columns:1fr 1fr;gap:20px;margin:22px 0 0}
.head{display:block;text-decoration:none;color:var(--ink);background:var(--card);border:1px solid var(--rule);border-radius:8px;padding:22px 24px 18px;transition:border-color .2s}
.head:hover{border-color:var(--saffron)}
.head:first-child{grid-column:1/3}
.hk{display:flex;gap:8px;align-items:center;flex-wrap:wrap}.hk code{font-size:11px;color:var(--soft)}
.hn{font:600 52px/1 "Iowan Old Style",Palatino,Georgia,serif;color:var(--saffron);margin:14px 0 8px;font-variant-numeric:tabular-nums}
.head:first-child .hn{font-size:72px}
.head h3{font:600 22px/1.25 "Iowan Old Style",Palatino,Georgia,serif;margin:0 0 8px}
.head p{font:15px/1.5 -apple-system,system-ui,sans-serif;color:var(--soft);margin:0 0 10px;max-width:720px}
.hv{width:100%;height:auto;max-height:230px;display:block;margin:4px 0 6px}
.head:first-child{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1.25fr);column-gap:28px;align-items:center}
.head:first-child>*:not(.hv):not(.yrs):not(.bars){grid-column:1}.head:first-child :is(.hv,.yrs,.bars){grid-column:2;grid-row:1/6;max-height:none}
.hs{font:12px -apple-system,system-ui,sans-serif;color:var(--blue)}
.fines{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin:6px 0 10px}.fines div{border-top:1px solid var(--rule);padding:10px 0 0}
.fines b{display:block;font:600 30px "Iowan Old Style",Palatino,Georgia,serif;color:var(--saffron)}.fines span{font:12px/1.35 -apple-system,system-ui,sans-serif;color:var(--soft)}
@media (max-width:760px){.heads{grid-template-columns:1fr}.head:first-child{grid-column:auto;display:block}.head:first-child .hn{font-size:54px}.fines{grid-template-columns:1fr}}
.yrs{width:100%;height:auto;display:block;margin:12px 0}
footer{border-top:1px solid var(--rule);background:none;color:var(--soft);margin-top:60px}footer a{color:var(--blue)}
footer .wrap{padding-top:28px}
.pairb{margin:8px 0 6px}.pairb .r{display:grid;grid-template-columns:130px 1fr 80px;gap:10px;align-items:center;padding:4px 0;font:13px -apple-system,system-ui,sans-serif}
.pairb .t i{display:block;height:6px;background:var(--saffron);border-radius:2px;margin:2px 0}.pairb .t i.was{background:var(--rule)}.pairb .v{text-align:right;color:var(--soft)}
.ins .head{color:var(--ink)}.ins .hn{font-size:46px}.ins .head:first-child .hn{font-size:64px}.ins .head .hv,.ins .head .yrs{margin-top:6px}
.ins .head:last-child:nth-child(even){grid-column:auto}.ins .heads>.head:nth-child(n+2):last-child:nth-child(even){grid-column:1/3}
.fullhead{margin:56px 0 0;padding:28px 0 0;border-top:1px solid var(--rule)}.fullhead h2{margin:0 0 6px}.fullhead p{color:var(--soft);margin:0}
section.fold:not(.open)>*:not(.kicker):not(h2):not(button.open){display:none}
section.fold{padding-bottom:4px}section.fold:before{margin-bottom:18px}section.fold h2{font-size:24px;cursor:pointer}
button.open{background:none;border:1px solid var(--saffron);color:var(--saffron);border-radius:6px;padding:4px 12px;font-size:14px;cursor:pointer;margin:4px 0 12px}
@media (max-width:860px){.tiles{grid-template-columns:1fr 1fr}.arch{opacity:.35}}
@media (max-width:560px){header.top{position:static}header.top nav a{padding:5px 8px}.arch{display:none}.phero{min-height:0}.tiles{grid-template-columns:1fr}.phero h1{font-size:31px}.bars .r{grid-template-columns:1fr 80px}.bars .t{grid-column:1/3;order:3}}
""".replace("%BUTI%", BUTI).replace("%DARK%", DARK)


def arch_path(w, h, top, cusps=5):
    """A cusped (multifoil) arch: two straight jambs, then a pointed arch whose edge is a run of small scallops."""
    r = w * 0.8                                   # each half is an arc of radius r, centred on the far side's spring line
    ta = math.pi - math.acos((r - w / 2) / r)     # angle of the apex seen from the left arc's centre (r, top)
    left = [(r + r * math.cos(t), top - r * math.sin(t)) for t in (math.pi + (ta - math.pi) * k / cusps for k in range(cusps + 1))]
    right = [(w - x, y) for x, y in reversed(left)]
    d, rr = f"M0 {h} L0 {top:.1f}", w / cusps / 3.4
    for x, y in left[1:] + right[1:]:
        d += f" A{rr:.1f} {rr:.1f} 0 0 0 {x:.1f} {y:.1f}"
    return d + f" L{w} {h}", left[-1]


def rangoli(size=0):
    """The jharokha: a cusped arch in a single line, an inner arch, and a buti at the apex."""
    W, H = 190, 250
    d1, (ax, ay) = arch_path(170, 240, 120)
    d2, _ = arch_path(130, 240, 135)
    return (f'<svg class="arch" viewBox="-10 -10 {W} {H + 10}" aria-hidden="true" fill="none" stroke="var(--saffron)" stroke-width="1.4">'
            f'<path d="{d1}" opacity=".75"/><g transform="translate(20 0)"><path d="{d2}" opacity=".4"/></g>'
            f'<g fill="var(--saffron)" stroke="none" opacity=".8">' + "".join(
                f'<circle cx="{ax + dx:.1f}" cy="{ay - 14 + dy:.1f}" r="3"/>' for dx, dy in ((0, -5), (0, 5), (-5, 0), (5, 0))) +
            f'</g><line x1="-6" x2="176" y1="240" y2="240" stroke="var(--rule)"/></svg>')


MARK = (f'<svg width="22" height="26" viewBox="0 0 22 26" aria-hidden="true" fill="none" stroke="{PINK}" stroke-width="1.8">'
        '<path d="M2 25V11C2 6 6.5 2.5 11 1 15.5 2.5 20 6 20 11v14"/><path d="M6 25V13c0-3 2.4-5.4 5-6.6 2.6 1.2 5 3.6 5 6.6v12" opacity=".55"/></svg>')

TIDY = r"""
(()=>{const q=document.getElementById('sq'),r=document.getElementById('sres');
 q.onfocus=()=>{if(typeof SEARCH!=='undefined'||q.dataset.l)return;q.dataset.l=1;const sc=document.createElement('script');sc.src='search.js';sc.onload=()=>q.oninput();document.head.appendChild(sc)};
 q.oninput=()=>{const w=q.value.trim().toLowerCase();if(w.length<2){r.style.display='none';return}if(typeof SEARCH==='undefined'){q.onfocus();return}
 const words=w.split(/\s+/),hits=SEARCH.filter(x=>words.every(k=>x[0].toLowerCase().includes(k))).slice(0,40);
 r.innerHTML=hits.length?hits.map(x=>`<a href="${x[1]}">${x[0].replace(/</g,'&lt;')}<span>${x[2]}</span></a>`).join(''):'<a>No match</a>';r.style.display='block'};
 document.addEventListener('click',e=>{if(!e.target.closest('.sbox'))r.style.display='none'})})();
// arriving from search: fill the Act search, or pick the provision
(()=>{const u=new URLSearchParams(location.search),qq=document.getElementById('q'),od=document.getElementById('odart');
 if(u.get('q')&&qq){qq.value=u.get('q');qq.oninput&&qq.oninput()}
 if(u.get('a')&&od&&[...od.options].some(o=>o.value===u.get('a'))){od.value=u.get('a');od.onchange&&od.onchange()}})();
document.getElementById('themebtn').textContent=document.documentElement.getAttribute('data-theme')==='dark'?'Light':'Dark';
document.getElementById('themebtn').onclick=()=>{const r=document.documentElement,cur=r.getAttribute('data-theme')||'light',
 nx=cur==='dark'?'light':'dark';r.setAttribute('data-theme',nx);localStorage.setItem('theme',nx);location.reload()};
// less text: long paragraphs fold behind "Read more"; each proof line moves into "How sure is this?"
document.querySelectorAll('p.lede').forEach(p=>{if(p.textContent.length>260){p.classList.add('cut');const b=document.createElement('button');
 b.className='more';b.textContent='Read more';b.onclick=()=>{p.classList.remove('cut');b.remove()};p.after(b)}});
document.querySelectorAll('section.f > p.proof').forEach(p=>{const d=document.createElement('details');d.className='how';
 d.innerHTML='<summary>How sure is this?</summary>';p.before(d);d.appendChild(p)});
// a sub-heading with a long paragraph under it becomes a card that opens on a click
document.querySelectorAll('section.f h3.sub').forEach(h=>{const p=h.nextElementSibling;if(!p||p.tagName!=='P'||p.textContent.length<300)return;
 const d=document.createElement('details');d.className='case';d.innerHTML='<summary>'+h.innerHTML+'<span>'+p.textContent.split(/(?<=\.)\s/)[0].slice(0,150)+'</span></summary>';
 h.replaceWith(d);d.appendChild(p)});
document.querySelectorAll('.kicker').forEach(k=>k.childNodes.forEach(n=>{if(n.nodeType===3)n.textContent=n.textContent.replace(/^Finding \d+ · /,'')}));
// pages with insight cards: each section below folds to its heading until opened; a link to it opens it
(()=>{if(!document.querySelector('.ins'))return;
 document.querySelectorAll('section.f:not(.ins)').forEach(sec=>{sec.classList.add('fold');const h=sec.querySelector('h2'),b=document.createElement('button');
  b.className='open';b.textContent='Show the data';b.onclick=()=>{const o=sec.classList.toggle('open');b.textContent=o?'Hide the data':'Show the data'};
  (h||sec.firstElementChild).after(b);if(h)h.onclick=()=>b.click()});
 const go=()=>{const id=decodeURIComponent(location.hash.slice(1)),el=id&&document.getElementById(id),sec=el&&el.closest('section.fold');
  if(sec&&!sec.classList.contains('open')){sec.querySelector('button.open').click();setTimeout(()=>el.scrollIntoView(),0)}};
 addEventListener('hashchange',go);go()})();
"""


PAGE_KEYS = {}


def data_file(name, body):
    """Each page loads only the parts of D its own scripts read; where a script reads only D.x.y, only y of x."""
    inline = TIDY + (PHRASE_JS if name == "constitution.html" else "") + (STORY_JS if name == "index.html" else "")
    js = inline + "".join(PIECES0[k] for k in needed(body, inline))
    keys = {}
    for k, sub in re.findall(r"\bD\.([A-Za-z_]\w*)(?:\.([A-Za-z_]\w*))?", js):
        if k in D:
            keys.setdefault(k, set()).add(sub or None)
    PAGE_KEYS[name] = {k: (None if None in subs or not isinstance(D[k], dict) else sorted(subs)) for k, subs in keys.items()}
    return "data-" + name.replace(".html", ".js")


def shell(name, title, hindi, h1, lead, body):
    nav = "".join(f'<a href="{p}"{" class=on" if p == name else ""}>{E(t)}</a>' for p, t, h, _ in PAGES)
    router = ("const PAGEOF=" + json.dumps(PAGEOF) + ";document.addEventListener('click',e=>{const a=e.target.closest('a[href^=\"#\"]');"
              "if(!a)return;const id=a.getAttribute('href').slice(1);if(id&&!document.getElementById(id)&&PAGEOF[id]){e.preventDefault();"
              "location.href=PAGEOF[id]+'#'+id}});")
    return f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{E(title)} · Pramana: India's law, formally proved</title>
<style>{CSS}</style><script>(t=>t&&document.documentElement.setAttribute('data-theme',t))(localStorage.getItem('theme'))</script></head><body>
<div class="tip" id="tip"></div>
<header class="top"><div class="wrap"><a href="index.html" style="text-decoration:none"><b>{MARK}<span class="nm">Pramana<small>India's law, formally proved</small></span></b></a><nav>{nav}</nav><div class="sbox"><input id="sq" type="search" placeholder="Search Acts, articles" aria-label="Search the site"><div class="sres" id="sres"></div></div><button class="askbtn" id="askbtn" type="button">Ask the law</button><button class="theme" id="themebtn" title="Switch between light and dark" aria-label="Switch between light and dark">Dark</button></div></header>
<div class="wrap">
<div class="phero">{rangoli()}<h1>{E(h1)}</h1><p>{lead}</p></div>
{body}
</div>
{FOOT}
<script src="{data_file(name, body)}"></script>{apps(body, TIDY + (PHRASE_JS if name == "constitution.html" else "") + (STORY_JS if name == "index.html" else ""))}{'<script src="unchanged.js"></script>' if name == "constitution.html" else ""}
<script>{router}{TIDY}{PHRASE_JS if name == "constitution.html" else ""}{STORY_JS if name == "index.html" else ""}</script>
{'<script src="https://challenges.cloudflare.com/turnstile/v0/api.js" async defer></script>' if TURNSTILE_SITEKEY else ''}<script src="chat.js"></script>
</body></html>"""


# --- small helpers for the summary blocks ------------------------------------------------------------------------
def bars(rows, color="", fmtv=None, maxv=None):
    mx = maxv or max((v for _, v, _ in rows), default=1) or 1
    return '<div class="bars">' + "".join(
        f'<div class="r"><span>{E(lab)}</span><span class="t"><i class="{color}" style="width:{100 * v / mx:.1f}%"></i></span>'
        f'<span class="v">{E(fmtv(v) if fmtv else fmt(v))}{(" " + E(note)) if note else ""}</span></div>' for lab, v, note in rows) + "</div>"


def table(head, rows):
    return ('<table style="margin-top:14px"><tr>' + "".join(f"<th>{E(h)}</th>" for h in head) + "</tr>"
            + "".join("<tr>" + "".join(f"<td>{c}</td>" for c in r) + "</tr>" for r in rows) + "</table>")


def block(sid, kicker, h, lede, inner, mean, sure, proved=False, grade=None):
    b = '<span class="badge b-proved">Proved in Lean</span>' if proved else '<span class="badge b-read">Read by our scripts, not proved</span>'
    b += glab(grade) if grade else ""
    return (f'<section class="f" id="{sid}"><div class="kicker">{E(kicker)}{b}</div><h2>{E(h)}</h2><p class="lede">{lede}</p>{inner}'
            f'<p class="mean"><b>What this means:</b> {mean}</p><p class="proof">{sure}</p></section>')


SECT_GRADE = {"bills": "bill132", "limits": "lapse1980", "pending": "pending", "codes": "codes", "checked": "checkedpair", "refs": "omitted",
              "names": "oldnames", "fines": "finesmall", "power": "actpowers", "pmb": "pmbnone", "flags": "flags"}
SUB_GRADE = [("bills", '<h3 class="sub">Half a seat', "halfseats"), ("bills", '<h3 class="sub">Twenty-nine days in every thirty', "custody"),
             ("bills", '<h3 class="sub">No House gets five years again', "unexpired"), ("bills", '<h3 class="sub">The raise that leaves you poorer', "cess"),
             ("checked", "<h4>Company Secretaries Act, 1980", "compsec"), ("checked", "<h4>Constitution, Sixth Schedule, paragraph 20BA", "sixth20ba")]


def graded(sid, h):
    """Put the grade label at the end of the section's kicker (not in its h2, which the search index reads)."""
    if sid in SECT_GRADE:
        k = h.index('<div class="kicker">')
        e = h.index("</div>", k)
        h = h[:e] + glab(SECT_GRADE[sid]) + h[e:]
    for s_, head, key in SUB_GRADE:
        if s_ == sid:
            assert head in h, head
            h = h.replace(head, head + glab(key), 1)
    return h


SECT = {k: graded(k, v) for k, v in SECT.items()}


def sections(ids):
    return "\n".join(SECT[s] for s in ids if s in SECT)


ONES = "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen".split()
TENS = "_ _ twenty thirty forty fifty sixty seventy eighty ninety".split()
ORDW = {"one": "first", "two": "second", "three": "third", "five": "fifth", "eight": "eighth", "nine": "ninth", "twelve": "twelfth"}


def words(n):
    if n < 20:
        return ONES[n]
    if n < 100:
        return TENS[n // 10] + ("" if n % 10 == 0 else "-" + ONES[n % 10])
    return "one hundred" + ("" if n % 100 == 0 else " and " + words(n % 100))


def amendment(n):
    w = words(n)
    last = re.split(r"[- ]", w)[-1]
    o = ORDW.get(last, last[:-1] + "ieth" if last.endswith("y") else last + "th")
    return (w[:len(w) - len(last)] + o).capitalize() + " Amendment"


# --- Constitution: the changes, year by year ---------------------------------------------------------------------
year_n, by_act, act_dates = collections.Counter(), collections.Counter(), collections.defaultdict(set)
OD = D.get("onday") or {}
proved = {a for a, _ in OD.get("versions", [])}
for a, vs in OD.get("versions", []):
    for d, _ in vs[1:]:
        year_n[int(str(d)[:4])] += 1
for a, r in HB.items():
    if a in proved:
        for s in r.get("steps", []):
            if s.get("date") and s.get("act"):
                by_act[s["act"]] += 1
                act_dates[s["act"]].add(s["date"])


act_years = collections.defaultdict(collections.Counter)
for a, r in HB.items():
    if a in proved:
        for s in r.get("steps", []):
            if s.get("date") and s.get("act"):
                act_years[s["act"]][str(s["date"])[:4]] += 1


def when(a):
    """The year most of the Act's changes took effect (a stray step dated elsewhere does not stretch it)."""
    return f" ({act_years[a].most_common(1)[0][0]})" if act_years[a] else ""


def year_svg():
    if not year_n:
        return ""
    y0, y1 = 1950, max(max(year_n), 2026)
    mx, bw = max(year_n.values()), 950 / (y1 - y0 + 1)
    r = "".join(f'<rect x="{40 + (y - y0) * bw:.1f}" y="{190 - 170 * n / mx:.1f}" width="{max(bw - 2, 1):.1f}" height="{170 * n / mx:.1f}" rx="2" '
                f'fill="var(--saffron)"><title>{y}: {n} changes</title></rect>' for y, n in year_n.items())
    t = "".join(f'<text x="{40 + (y - y0) * bw:.1f}" y="210" font-size="13" fill="var(--soft)">{y}</text>' for y in range(1950, y1 + 1, 10))
    return f'<svg class="yrs" viewBox="0 0 1000 220" role="img" aria-label="Changes to the Constitution, by year">{r}{t}</svg>'


nprov = len(OD.get("versions", [])) + OD.get("unchanged", 0)
RP_P = os.path.join(os.path.dirname(hb_p), "Replay1950.json")
UNCH = []
if os.path.exists(RP_P):
    _R = json.load(open(RP_P))
    UNCH = [[a, _R["versions"][a][0][1]] for a in _R["articles"] if len(_R["versions"].get(a, [])) == 1 and _R["versions"][a][0][1]]
phrase_block = block(
    "phrase", "Search the history", "When did a phrase enter or leave the Constitution?",
    f"Type a few words. We search the {fmt(len(OD.get('versions', [])) + len(UNCH))} provisions whose history Lean replays ({fmt(len(UNCH))} of them proved unchanged since they began) and show when the words first appeared and, if they are gone, when they left. The Preamble is not yet replayed.",
    '<div class="ctl"><label>Words <input id="phq" value="Rajpramukh" style="min-width:260px"></label></div><div id="phres"></div>',
    "every date here is the day a proved version took effect; provisions whose history is not yet replayed are not searched.",
    "Each version and its date are proved in <code>IndiaLaw.Replay1950</code>.", proved=True)
PHRASE_JS = r"""
(()=>{const q=document.getElementById('phq');if(!q||!D.onday)return;const V=D.onday.versions,
 dd=n=>String(n).replace(/(\d{4})(\d\d)(\d\d)/,(m,y,mo,d)=>`${+d} ${['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][+mo-1]} ${y}`),
 lab=a=>a.startsWith('S7_')?'Seventh Schedule '+a.slice(3).replace('_',', entry '):/^S\d/.test(a)?'Schedule '+a.slice(1).replace('_',', '):'Article '+a;
 const ALL=V.concat(typeof UNCH!=='undefined'?UNCH.map(([a,t])=>[a,[[19500126,t]]]):[]);
 const run=()=>{const w=q.value.trim().toLowerCase();const out=[];if(w.length<3){document.getElementById('phres').innerHTML='';return}
  for(const [a,vs] of ALL){let inn=null,gone=null;for(let i=0;i<vs.length;i++){const has=(vs[i][1]||'').toLowerCase().includes(w);
   if(has&&inn===null)inn=vs[i][0];if(!has&&inn!==null&&gone===null)gone=vs[i][0];if(has)gone=null}
   if(inn!==null)out.push([a,inn,gone])}
  out.sort((x,y)=>x[1]-y[1]);
  document.getElementById('phres').innerHTML=out.length?`<p class="soft">${out.length} provision${out.length>1?'s':''}</p><table><tr><th>Where</th><th>Words in</th><th>Words out</th></tr>`+
   out.slice(0,60).map(([a,i,g])=>`<tr><td>${lab(a)}</td><td>${i<=19500126?'from the start (1950)':dd(i)}</td><td>${g?dd(g):'still there'}</td></tr>`).join('')+'</table>':'<p class="soft">Not found in the replayed provisions.</p>'};
 q.oninput=run;run()})();"""
amend_block = block(
    "amend", "Since 1950", "How the Constitution has changed, year by year",
    f"Lean replays the history of {fmt(nprov)} provisions, change by change. Each bar is the number of changes that took effect that year.",
    year_svg() + ('<h3 class="sub">The Amendments that changed the most provisions</h3>'
                  + bars([(amendment(a) + when(a), n, "") for a, n in by_act.most_common(10) if a], color="teal") if by_act else ""),
    "a handful of Amendments did most of the work: the Seventh (1956) redrew the States, the Forty-second (1977) rewrote much of the text "
    "during the Emergency, and the Ninth Schedule grew in large batches.",
    "Proved in <code>IndiaLaw.Replay1950</code>: each history is replayed step by step and ends in today's official text.", proved=True, grade="replayed")

# --- Bills: the Members' Bills, in charts --------------------------------------------------------------------------
P, C = D.get("pmb") or {}, D.get("pmbc") or {}
means = {x["id"]: x["means"] for x in (D.get("editor") or {}).get("tests", [])}
heads, allnums = {}, set()
if os.path.exists(CON_P):
    for s in json.load(open(CON_P))["sections"]:
        allnums.add(s["num"])
        m = re.match(r"\d+[A-Z]*\.\s*(.{0,160}?)\.?—", s.get("text", ""))
        if m:
            heads[s["num"]] = m.group(1)
pmb_block = ""
if P:
    last = max(int((l.get("assent") or "0")[-4:]) for l in P["law"])
    inner = ('<div class="grid2"><div><h3 class="sub">What happened to them</h3>'
             + bars([({"not given": "Status not recorded"}.get(k, k), v, "") for k, v in P["constitution_by_status"]], color="blue")
             + '</div><div><h3 class="sub">Members\' Bills of every kind, by decade</h3>'
             + bars([(f"{d}s", n, "") for d, n in P["by_decade"]], color="gold") + "</div></div>")
    if C:
        inner += ('<h3 class="sub">The articles Members most often try to change</h3>'
                  + bars([(f"Art. {a}" + (f" · {heads[a]}" if a in heads else (" · a new article" if allnums and a not in allnums else "")), n, "")
                          for a, n in C["most_asked"][:10]], color="teal")
                  + '<h3 class="sub">Members\' Bills that would end a rule of today</h3>'
                  + table(["Bill", "By", "Would end"],
                          [[f"{E(b['bill'])}<br><span class='soft'>{E(b['house'])}, {E(b['year'])} · {E(b['status']).lower()}</span>",
                            E(b.get("member") or ""), "<br>".join(E(means.get(x, x)) for x in b["breaks"])] for b in C.get("breaks", [])]))
    dec = dict(P["by_decade"])
    grow = f"from {fmt(dec.get(1950, 0))} in the 1950s to {fmt(max(dec.values()))} in the busiest decade" if dec else ""
    pmb_block = block(
        "pmb", "Private Members' Bills", f"{fmt(P['constitution'])} Members' Bills tried to amend the Constitution. None became law.",
        f"Any MP may bring a Bill. Of {fmt(P['total'])} Private Members' Bills since 1952, {len(P['law'])} became Acts, the last in {last}.",
        inner, f"these Bills rarely pass, but they show what MPs want changed, and many more are brought now: {grow}.",
        "Counts from sansad.in's records; each rule a Bill would end is proved in <code>Bills.Members</code> by applying the Bill to today's text.", grade="pmbnone")

# --- States ------------------------------------------------------------------------------------------------------
S = D.get("states") or {"total": {}, "by": []}
t = S["total"]
by = [(re.sub(r"\b(And|Of|The)\b", lambda m: m.group(1).lower(), n), v) for n, v in S["by"] if v.get("acts")]
pc = lambda a, b: round(100 * a / b, 1) if b else 0
state_body = ""
if by:
    state_body += block(
        "st-codes", "Old criminal codes", "Many State laws still name the codes replaced in 2024",
        f"Of {fmt(t['acts'])} State and Union territory Acts read so far, {fmt(t['old_code_acts'])} still cite the Penal Code, the old "
        "Criminal Procedure Code or the Evidence Act. For central Acts, section 8 of the General Clauses Act, 1897 reads such a citation as "
        "one of the new code; for a State Act, the State's own General Clauses Act decides, and we have not yet checked each State's.",
        bars(sorted(((n, pc(v["old_code_acts"], v["acts"]), f"({fmt(v['old_code_acts'])} of {fmt(v['acts'])})") for n, v in by), key=lambda r: -r[1]),
             fmtv=lambda v: f"{v:g}%", maxv=100),
        "most of these citations probably still work, but a reader must find the matching section of the new code, and where there is none the citation points at nothing.",
        "Citations found by reading each Act's text from India Code.", grade="states-codes")
    state_body += block(
        "st-names", "Old names and small fines", "Names that are gone, and fines of ₹100 or less",
        "States and offices are renamed; fines are fixed in rupees. Neither changes in an Act until the Act is amended.",
        '<div class="grid2"><div><h3 class="sub">Old names per 100 Acts</h3>'
        + bars(sorted(((n, pc(v["old_names"], v["acts"]), "") for n, v in by), key=lambda r: -r[1]), color="gold", fmtv=lambda v: f"{v:g}")
        + '</div><div><h3 class="sub">Fines of ₹100 or less</h3>' + bars(sorted(((n, v["small_fines"], "") for n, v in by), key=lambda r: -r[1]), color="blue")
        + "</div></div>",
        "the law still works, but it is harder to read, and a ₹100 fine set long ago no longer deters.",
        "Names and amounts read from each Act's text.", grade="states-names")
    state_body += block(
        "states", "Every State and Union territory read so far", "The whole table",
        "Acts come from India Code, the Government's official collection. The download is still running; more States will appear.",
        table(["State or UT", "Acts", "Sections", "Acts citing old codes", "Fines ≤ ₹100", "Old names"],
              [[E(n), fmt(v["acts"]), fmt(v["sections"]), fmt(v["old_code_acts"]), fmt(v["small_fines"]), fmt(v["old_names"])]
               for n, v in sorted(by, key=lambda x: -x[1]["acts"])]),
        f"a partial picture so far: {len(by)} States and Union territories. Acts only in a regional language, or scanned without text, are counted but not read.",
        "Counts from our reading scripts.")


# --- Home ----------------------------------------------------------------------------------------------------------
def spark(vals, color):
    vals = list(vals) or [0]
    mx, w = max(vals) or 1, 300 / max(len(vals), 1)
    return ('<svg viewBox="0 0 300 70" preserveAspectRatio="none" aria-hidden="true">'
            + "".join(f'<rect x="{k * w + 1:.1f}" y="{68 - 64 * v / mx:.1f}" width="{max(w - 2, 1):.1f}" height="{64 * v / mx:.1f}" rx="2" fill="{color}"/>'
                      for k, v in enumerate(vals)) + "</svg>")


st = D.get("stale") or {}
tiles = [
    ("constitution.html", "Constitution", "संविधान", "var(--saffron)", fmt(nprov), "provisions whose whole history since 1950 Lean replays",
     spark([year_n.get(y, 0) for y in range(1950, 2027)], "var(--saffron)")),
    ("bills.html", "Bills", "विधेयक", "var(--teal)", fmt(P.get("total", 0)), f"Members' Bills since 1952; {len(P.get('law', []))} became law",
     spark([n for _, n in P.get("by_decade", [])], "var(--teal)")),
    ("laws.html", "Central laws", "केंद्रीय क़ानून", "var(--blue)", fmt(D.get("acts", 0)), "central Acts read from the official text",
     spark([v for _, v in sorted(D.get("kinds", {}).items(), key=lambda x: -x[1])], "var(--blue)")),
    ("states.html", "States", "राज्य", "var(--gold)", fmt(t.get("acts", 0)), "State and UT Acts read so far",
     spark([pc(v["old_code_acts"], v["acts"]) for _, v in sorted(by, key=lambda x: -pc(x[1]["old_code_acts"], x[1]["acts"]))], "var(--gold)")),
    ("method.html", "How sure", "पद्धति", "var(--green)", fmt(D.get("theorems", 0)), "theorems checked by the Lean kernel",
     spark([D.get("mutants", 0), D.get("survivors", 0)], "var(--green)")),
    ("use.html", "Use it", "उपयोग", "var(--red)", "14", "tools your AI assistant can call over MCP, for lawyers, CAs and builders", ""),
]
tile_html = '<div class="tiles">' + "".join(
    f'<a class="tile" href="{p}" style="--c:{c}"><h3>{E(n)}</h3><div class="n">{v}</div><div class="s">{E(s)}</div>{sp}</a>'
    for p, n, h, c, v, s, sp in tiles) + "</div>"
# --- the proved headline findings -------------------------------------------------------------------------------
# the income-tax rule exactly as IndiaLaw.Cases.Cess defines it (units: ten-thousandths of a rupee)
def _slab(i):
    if i <= 400000: return 0
    if i <= 800000: return 500 * (i - 400000)
    if i <= 1200000: return 200000000 + 1000 * (i - 800000)
    return 600000000 + 1500 * (i - 1200000)
def _after(i):
    if i <= 1200000: return _slab(i) - min(_slab(i), 600000000)
    return 10000 * (i - 1200000) if _slab(i) > 10000 * (i - 1200000) else _slab(i)
def _r10(x): return x - x % 10 + 10 if x % 10 >= 5 else x - x % 10
def payR(i): p_ = _after(_r10(i)); return _r10((p_ + p_ * 4 // 100) // 10000)
assert payR(1200000) == 0 and all(i - payR(i) < 1200000 for i in (1200125, 1250000, 1273929)) and 1273930 - payR(1273930) >= 1200000


def tax_svg():
    xs = list(range(1195000, 1290001, 250))
    lo = min(range(1200001, 1273930), key=lambda i: i - payR(i)); low = lo - payR(lo)
    X = lambda i: 30 + 540 * (i - xs[0]) / (xs[-1] - xs[0])
    Y = lambda k: 150 - 130 * (min(max(k, 1195000), 1210000) - 1195000) / 15000
    pts = " ".join(f"{X(i):.1f},{Y(i - payR(i)):.1f}" for i in xs)
    dip = " ".join(f"{X(i):.1f},{Y(i - payR(i)):.1f}" for i in xs if 1200000 <= i <= 1273929)
    return (f'<svg viewBox="0 0 580 180" class="hv"><line x1="30" x2="570" y1="{Y(1200000):.1f}" y2="{Y(1200000):.1f}" stroke="var(--soft)" stroke-dasharray="4 4"/>'
            f'<polygon points="{X(1200000):.1f},{Y(1200000):.1f} {dip} {X(1273929):.1f},{Y(1200000):.1f}" fill="var(--red)" opacity=".25"/>'
            f'<polyline points="{pts}" fill="none" stroke="var(--saffron)" stroke-width="3"/>'
            f'<text x="34" y="{Y(1200000) - 7:.1f}" font-size="12" fill="var(--soft)">take-home at ₹12 lakh: ₹12,00,000</text>'
            f'<circle cx="{X(lo):.1f}" cy="{Y(low):.1f}" r="4" fill="var(--red)"/>'
            f'<text x="{X(lo):.1f}" y="{Y(low) + 18:.1f}" font-size="12" fill="var(--red)" text-anchor="middle">earn ₹{fmt(lo)}, take home ₹{fmt(low)}</text>'
            + "".join(f'<text x="{X(v):.1f}" y="176" font-size="11" fill="var(--soft)" text-anchor="middle">₹{fmt(v)}</text>' for v in (1200000, 1250000, 1273929))
            + '</svg>')


_LO = min(range(1200001, 1273930), key=lambda i: i - payR(i))
L334 = [x for x in D.get("sunsets", []) if x["art"] == "334"]
ends = [1960]
if L334:
    for l in L334[0]["links"]:
        m = re.search(r"(\w+(?:-\w+)?) years", l["new"].split(" in respect of clause (b)")[0].replace("ect of clause (a) and", ""))
        w = {"twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60, "seventy": 70, "eighty": 80}
        nums = [w[x] for x in re.findall(r"(twenty|thirty|forty|fifty|sixty|seventy|eighty) years", l["new"])]
        ends.append(1950 + (max(nums) if nums else 0))
if L334 and len(ends) == 8 and ends[-1] == 2020:
    ends[-1] = 2030  # the 104th Amendment: "eighty years in respect of clause (a)"; the generator's snippet is cut


def seats_svg():
    e = ends
    bw = 560 / len(e)
    out = "".join(f'<rect x="{10 + k * bw:.1f}" y="{150 - 140 * (y - 1950) / 80:.1f}" width="{bw - 8:.1f}" height="{140 * (y - 1950) / 80:.1f}" rx="3" '
                  f'fill="{"var(--teal)" if k else "var(--gold)"}"/><text x="{10 + k * bw + (bw - 8) / 2:.1f}" y="168" font-size="11" fill="var(--soft)" text-anchor="middle">{y}</text>'
                  for k, y in enumerate(e))
    return f'<svg viewBox="0 0 580 175" class="hv">{out}</svg>'


def gap_svg():
    return ('<svg viewBox="0 0 580 110" class="hv"><line x1="20" x2="560" y1="50" y2="50" stroke="var(--rule)" stroke-width="10" stroke-linecap="round"/>'
            '<line x1="150" x2="430" y1="50" y2="50" stroke="var(--red)" stroke-width="10"/>'
            '<circle cx="150" cy="50" r="8" fill="var(--red)"/><circle cx="430" cy="50" r="8" fill="var(--teal)"/>'
            '<text x="150" y="85" font-size="13" fill="var(--ink)" text-anchor="middle">25 Jan 1980: time runs out</text>'
            '<text x="430" y="85" font-size="13" fill="var(--ink)" text-anchor="middle">14 Apr 1980: 45th Amendment signed</text>'
            '<text x="290" y="30" font-size="13" fill="var(--red)" text-anchor="middle">no reserved seats in the Constitution</text></svg>')


B132 = next((b for b in D.get("bills", []) if b["n"] == "132"), None)
NT = len((D.get("editor") or {}).get("tests", [])) or 44


def dots_svg(bad, n):
    out = "".join(f'<circle cx="{18 + (k % 22) * 25}" cy="{25 + (k // 22) * 32}" r="9" fill="{"var(--red)" if k < bad else "var(--rule)"}"/>' for k in range(n))
    return f'<svg viewBox="0 0 580 90" class="hv">{out}</svg>'


def fine_svg():
    rows = [("Delhi: a parent who ignores a school attendance order", 2), ("Hindu Marriage Act: breaking a marriage-registration rule", 25),
            ("Ancient Monuments Act: breaking a monument rule", 20)]
    return ('<div class="fines">' + "".join(f'<div><b>₹{v}</b><span>{E(t)}</span></div>' for t, v in rows) + "</div>")


HEAD = [
    ("var(--red)", "₹73,929", "A raise can leave you poorer.",
     f"Earn ₹{fmt(_LO)} and you take home ₹{fmt(_LO - payR(_LO))}: ₹{fmt(1200000 - (_LO - payR(_LO)))} less than someone on exactly ₹12 lakh. "
     "Under the Income-tax Act, 2025 this is true of every income from ₹12,00,125 to ₹12,73,929; up to ₹12,70,588 each extra rupee costs ₹1.04 in tax and cess.",
     tax_svg(), "IndiaLaw.Cases.Cess.rounded_poorer", "bills.html#bills", "for every income in the band, not a sample"),
    ("var(--teal)", "10 → 80 years", "A ten-year promise, extended seven times.",
     "Reserved seats for Scheduled Castes and Tribes in Parliament were to end in 1960. Every decade an Amendment moved the date; it now stands at 2030.",
     seats_svg(), "IndiaLaw.Constitution.Sunsets", "constitution.html#limits", "each Amendment replaces exactly the words the one before put there"),
    ("var(--saffron)", "11 weeks", "In 1980 the reserved seats lapsed.",
     "The thirty years ran out on 25 January 1980. The Amendment that extended them was signed on 14 April and declared itself in force from January.",
     gap_svg(), "IndiaLaw.Constitution.Sunsets.a334_1_45_revived", "constitution.html#limits", "the deadline had passed before the assent"),
]
if B132:
    HEAD.append(("var(--blue)", f"{len(B132['broken'])} of {NT}", "The Bill Parliament passed this month breaks the census freeze.",
                 "The 132nd Amendment Bill, passed by both Houses on 1 and 3 December 2026, applied word for word to today's Constitution: "
                 + "; ".join(x["says"].rstrip(".") for x in B132["broken"][:3]) + " — no longer true.",
                 dots_svg(len(B132["broken"]), NT), "IndiaLaw.Constitution.Bills", "bills.html#bills", "each test proved to fail on the amended text"))
HEAD.append(("var(--gold)", "₹2", "Fines Parliament set and never raised.",
             "These are the most a court may fine, word for word from Acts India Code prints today.",
             fine_svg(), "IndiaLaw.Acts.Fines", "laws.html#fines", "the words stand in the section; Lean reads the amount"))

HEADKEY = {"IndiaLaw.Cases.Cess.rounded_poorer": "cess", "IndiaLaw.Constitution.Sunsets": "sunsets",
           "IndiaLaw.Constitution.Sunsets.a334_1_45_revived": "lapse1980", "IndiaLaw.Constitution.Bills": "bill132", "IndiaLaw.Acts.Fines": "fine2"}
headline = '<div class="heads">' + "".join(
    f'<a class="head" href="{u}" style="--c:{c}"><div class="hk">{glab(HEADKEY[thm])}<code>{E(thm)}</code></div>'
    f'<div class="hn">{E(n)}</div><h3>{E(h)}</h3><p>{E(t)}</p>{v}<div class="hs">{E(sure)}</div></a>'
    for c, n, h, t, v, thm, u, sure in HEAD) + "</div>"
also = [  # (link, words, grade key)
    ("laws.html#codes", f"The old criminal codes are cited {fmt(st.get('n', 0))} times in central Acts; {len({(d['t'], d['sec']) for d in st.get('dead', [])})} citations point at nothing the new codes have", "codes"),
    ("bills.html#pmb", f"{fmt(P.get('constitution', 0))} Members' Bills tried to amend the Constitution; none became law", "pmbnone"),
    ("constitution.html#pending", "Parts of Amendments passed decades ago were never brought into force", "pending"),
    ("states.html", f"{fmt(t.get('old_code_acts', 0))} of {fmt(t.get('acts', 0))} State Acts read so far still name the old codes", "states-codes"),
]
YS = [[y, year_n.get(y, 0)] for y in range(1950, 2027)]
story = ('<div class="story"><div class="slab"><b id="sy">1950</b><span id="sc">0 changes</span>'
         '<small>Every change to the replayed provisions, year by year, as Lean proves them</small><button id="sp" class="more">Play again</button></div>'
         '<svg id="sv" viewBox="0 0 770 160" preserveAspectRatio="none" aria-label="Changes to the Constitution by year, animated"></svg></div>')
STORY_JS = "const YS=" + json.dumps(YS) + r""";
(()=>{const sv=document.getElementById('sv');if(!sv)return;const mx=Math.max(...YS.map(x=>x[1]))||1,bw=770/YS.length,NS='http://www.w3.org/2000/svg';
 const bars=YS.map(([y,n],i)=>{const r=document.createElementNS(NS,'rect');r.setAttribute('x',i*bw+1);r.setAttribute('width',Math.max(bw-2,1));r.setAttribute('rx',2);
  r.setAttribute('y',158);r.setAttribute('height',0);r.setAttribute('fill',n>=mx*.5?'var(--red)':'var(--saffron)');const t=document.createElementNS(NS,'title');t.textContent=y+': '+n+' changes';r.appendChild(t);sv.appendChild(r);return r});
 const set=(i,h)=>{bars[i].setAttribute('y',158-h);bars[i].setAttribute('height',h)};let tot=0,timer;
 const play=()=>{clearInterval(timer);tot=0;bars.forEach((_,i)=>set(i,0));let i=0;
  if(matchMedia('(prefers-reduced-motion: reduce)').matches){YS.forEach(([y,n],k)=>{set(k,150*n/mx);tot+=n});document.getElementById('sy').textContent='1950–2026';document.getElementById('sc').textContent=tot.toLocaleString('en-IN')+' changes';return}
  timer=setInterval(()=>{if(i>=YS.length){clearInterval(timer);return}const [y,n]=YS[i];set(i,150*n/mx);tot+=n;
   document.getElementById('sy').textContent=y;document.getElementById('sc').textContent=tot.toLocaleString('en-IN')+' changes so far';i++},70)};
 document.getElementById('sp').onclick=play;new IntersectionObserver((e,o)=>{if(e[0].isIntersecting){play();o.disconnect()}}).observe(sv)})();"""
home = ('<section class="f"><div class="kicker">What Lean proves</div><h2>Five things the law says that most people would not believe</h2>' + headline + "</section>"
        + '<div class="nums" id="nums"></div>' + story + tile_html
        + '<section class="f"><div class="kicker">Also found</div><h2>More findings, each marked with how it was found</h2><ol class="finds">'
        + "".join(f'<li><span><a href="{u}">{E(h)}</a>{glab(g)}</span></li>' for u, h, g in also) + "</ol></section>")

# --- each page opens with its findings as cards; the sections behind them fold away until asked for ------------------
BASIS = {"proved": ("b-proved", "Proved in Lean"), "part": ("b-mixed", "Part proved in Lean"), "read": ("b-read", "Read from the official text"), "test": ("b-mixed", "A test of the checker")}


def cards(title, items):
    out = "".join(f'<a class="head" href="#{u}"><div class="hk">' + (glab(g[0]) if g else f'<span class="badge {BASIS[b][0]}">{BASIS[b][1]}</span>') + '</div>'
                  f'<div class="hn">{n}</div><h3>{E(h)}</h3><p>{t}</p>{v}<div class="hs">See the data</div></a>'
                  for n, h, t, v, b, u, *g in items)
    title = title.replace("{n}", words(len(items)))
    return (f'<section class="f ins"><div class="kicker">What we found</div><h2>{E(title)}</h2><div class="heads">{out}</div></section>'
            '<div class="fullhead"><h2>All the data</h2><p>Each section below holds the charts, tables and tools behind these findings. Open any of them.</p></div>')


def pair_bars(rows):  # (label, then, now): two thin bars per row, then in grey and now in the accent
    mx = max(max(a, b) for _, a, b in rows) or 1
    return ('<div class="pairb">' + "".join(
        f'<div class="r"><span>{E(l)}</span><span class="t"><i class="was" style="width:{100 * a / mx:.1f}%"></i><i style="width:{100 * b / mx:.1f}%"></i></span>'
        f'<span class="v">{a} → {b}</span></div>' for l, a, b in rows) + "</div>")


# Constitution
nchg = sum(year_n.values())
stands = [x for x in D.get("limits", []) if x.get("today") == "stands"]
om = D.get("omitted_refs", [])
pend = D.get("pending", [])
ser = (D.get("powers") or {}).get("series", {})
pw = [(k, ser[k]["may"][0][1], ser[k]["may"][-1][1]) for k in ("President", "Parliament", "State Legislature", "Governor") if k in ser]
con_ins = cards("The Constitution, in {n} findings", [
    (f"{fmt(nchg)}", "changes since 1950, each one replayed",
     f"Lean starts from the text of 26 January 1950 and applies every Amendment in turn, reaching today's official text for {fmt(nprov)} provisions. "
     "Two years stand out: 1956, when the States were redrawn, and 1977, the Emergency.", year_svg(), "proved", "amend", "replayed"),
    (f"{pw[0][1]} → {pw[0][2]}" if pw else "", f"The President's powers grew from {pw[0][1]} to {pw[0][2]}" if pw else "",
     "Counting the places where the text says the President “may” act, in 1950 and today. Parliament and the State Legislatures grew too.",
     pair_bars(pw), "part", "powers", "presidentpowers"),
    (f"{len(stands)}", "deadlines that ran out in the 1950s and 60s are still in the text",
     f"The 1950 text set {len(D.get('limits', []))} time limits. Most expired long ago, yet {len(stands)} of the clauses still stand, word for word.",
     "", "proved", "limits", "limits"),
    (f"{len({x['to'] for x in om})}", "articles the Constitution still cites, though they are gone",
     "Articles " + ", ".join(sorted({x['src'] for x in om})) + " still refer to articles that were omitted.", "", "proved", "refs", "omitted"),
    (f"{len(pend)}", "changes passed in 1976 and 1978, never brought into force",
     f"Parts of the 42nd and 44th Amendments touching {len({x['art'] for x in pend})} articles were never brought into force.", "", "read", "pending", "pending"),
])

# Bills
bl = {b["n"]: b for b in D.get("bills", [])}
bc = (D.get("billchk") or {}).get("counts", {})
bill_items = []
if "132" in bl:
    bill_items.append((f"{len(bl['132']['broken'])} of {NT}", "rules of today's Constitution the passed seat Bill would end",
                       "The 132nd Amendment Bill, passed by both Houses on 1 and 3 December 2026, applied word for word to the official text. "
                       + (f"The 131st, rejected in April, would have ended {len(bl['131']['broken'])}." if "131" in bl else ""),
                       dots_svg(len(bl["132"]["broken"]), NT), "proved", "bills", "bill132"))
if P:
    bill_items.append((fmt(P["constitution"]), "Members' Bills tried to amend the Constitution. None passed.",
                       f"Of {fmt(P['total'])} Private Members' Bills since 1952, {len(P['law'])} became Acts, the last in {last}.",
                       bars([(k.capitalize() if k != "not given" else "Not recorded", v, "") for k, v in P["constitution_by_status"][:4]], color="blue"),
                       "read", "pmb", "pmbnone"))
if C:
    bill_items.append((str(C["counts"].get("breaks an invariant", 0)), "Members' Bills would end a rule the Constitution has today",
                       f"We applied {fmt(C['counts'].get('applies', 0))} of them to today's text. Article {C['most_asked'][0][0]} is the one MPs most try to change.",
                       "", "proved", "pmb", "pmbbreaks"))
if bc:
    bill_items.append((fmt(bc.get("new words not in today's India Code text", 0)), "amendments whose new words are not in today's official text",
                       f"For {fmt(bc.get('new words stand', 0))} changes made by amending Bills, the new words stand in India Code. For these, they do not.",
                       "", "read", "allbills", "billnewwords"))
bill_ins = cards("Bills, in {n} findings", bill_items)

# Central laws
cc = collections.Counter(d["c"] for d in st.get("dots", []))
lab = {"crpc": "Criminal Procedure Code, 1973", "ipc": "Indian Penal Code", "iea": "Evidence Act", "crpc1898": "Criminal Procedure Code, 1898"}
small = [f for f in D.get("fines", []) if f["r"] <= 100]
ap = D.get("act_powers", [])[:5]
old0 = (D.get("old") or [{}])[0]
laws_ins = cards("Central law, in {n} findings", [
    (fmt(st.get("n", 0)), "citations of the criminal codes replaced in 2024",
     f"In {fmt(st.get('acts', 0))} central Acts. The General Clauses Act carries most of them over to the new codes; "
     f"{len({(d['t'], d['sec']) for d in st.get('dead', [])})} provisions point at something the new codes do not have.",
     bars([(lab.get(k, k), v, "") for k, v in cc.most_common()], color="blue"), "part", "codes", "codes"),
    ("2", "provisions in force point at law that does not exist",
     "The Company Secretaries Act cites sections never brought into force, and the Sixth Schedule cites a sub-paragraph Assam never had.",
     "", "proved", "checked", "checkedpair"),
    ("₹2", "the smallest fine in central law",
     f"{len(small)} offences carry a fine of ₹100 or less, set by Parliament decades ago and never raised.", fine_svg(), "part", "fines", "finesmall"),
    (fmt(ap[0][1]) if ap else "", "powers held by the Central Government",
     f"More than any other holder. Next come a “person” ({fmt(ap[1][1])}) and the courts ({fmt(ap[2][1])})." if len(ap) > 2 else "", bars([(k[:1].upper() + k[1:], v, "") for k, v in ap], color="blue"), "part", "power", "actpowers"),
    (fmt(old0.get("n", 0)), f"places that still say “{E(old0.get('was', ''))}”",
     f"In {fmt(old0.get('acts', 0))} Acts, though it became {E(old0.get('now', ''))} in {old0.get('since', '')}. "
     f"Across central law, {fmt(D.get('old_total', 0))} uses of names that are gone.", "", "read", "names", "oldnames"),
])

# States
stop = sorted(((n, pc(v["old_code_acts"], v["acts"]), "") for n, v in by if v["acts"] >= 50), key=lambda r: -r[1])[:6]
states_ins = cards("State law, in {n} findings", [
    (fmt(t.get("old_code_acts", 0)), f"of {fmt(t.get('acts', 0))} State Acts still name the old criminal codes",
     "Whether those citations still work depends on each State's own General Clauses Act, which we have not yet checked. The States with most:",
     bars(stop, fmtv=lambda v: f"{v:g}%", maxv=100), "read", "st-codes", "states-codes"),
    (fmt(t.get("old_names", 0)), "uses of names of States and offices that are gone", "Across the State Acts read so far.", "", "read", "st-names", "states-names"),
    (fmt(t.get("small_fines", 0)), "State offences with a fine of ₹100 or less", f"In {len(by)} States and Union territories read so far.", "", "read", "st-names", "states-fines"),
]) if by else ""

# How sure
method_ins = cards("How sure, in {n} numbers", [
    (fmt(D.get("theorems", 0)), "theorems, each checked by the Lean kernel",
     "Every finding labelled “proved” or “proved of a model” on this site rests on them.", "", "proved", "trust"),
    (f"{fmt(D.get('mutants', 0))} / {D.get('survivors', 0)}", "times we damaged the text on purpose, and times the checker missed it",
     "We altered the copy of the law that Lean reads, again and again, to see whether the proofs would notice. Every time, a proof failed.", "", "test", "trust"),
    (fmt(D.get("refs_ok", 0)), "cross-references proved to point at a provision that exists", f"Across {fmt(D.get('acts', 0))} central Acts.", "", "proved", "trust"),
])

GC, FC = GR["counts"], collections.Counter()
for k_, n_ in GR["flag_counts"].items():
    FC[k_.rsplit(": ", 1)[1]] += n_
grades_sec = (
    '<section class="f" id="grades"><div class="kicker">Four grades</div><h2>How each finding was found</h2>'
    '<p class="lede">Every finding on this site carries one of four labels. ' + glab_def("p") + ': a Lean theorem states the fault itself, about the '
    'words of the law as we hold them. ' + glab_def("m") + ': a theorem proves it of a model of a rule that we wrote by hand, not of the words. '
    + glab_def("c") + ': a Python check over the official text found it, and no theorem states it. ' + glab_def("r") + ': found by reading, '
    'with no mechanical check. Hover over a label to see the theorem or script behind it.</p>'
    + bars([(n_, GC.get(n_, 0), "") for n_ in ("proved", "proved of a model", "checked by program", "read")], color="blue")
    + f'<p class="proof">{fmt(sum(GC.values()))} findings, graded by <code>tools/grade_findings.py</code> into <code>data/finding-grades.json</code>, '
      f'which names the theorem or script for each. The {fmt(sum(FC.values()))} flags of the fixed checks are not findings and are counted apart: '
    + ", ".join(f"{fmt(v)} {k}" for k, v in FC.most_common()) + ".</p></section>")
PAGEOF["grades"] = "method.html"


# --- Use it: the MCP server, with examples taken from its live answers ---------------------------------------------
MCP_URL = "https://pramana.satyam.fyi/mcp"
USE_CSS = """<style>
.uc{display:grid;grid-template-columns:1fr 1fr;gap:28px 36px;margin-top:22px}
.uc .case{border-top:2px solid var(--c,var(--blue));padding-top:14px}
.uc .wide{grid-column:1/-1}
.uc h3{margin:0 0 6px;font-size:19px}
.uc .q{color:var(--soft);margin:0 0 10px}
.uc .q b{color:var(--ink);font-weight:600}
.uc pre,.conn pre{background:var(--card);border:1px solid var(--rule);border-radius:6px;padding:12px 14px;overflow:auto;font-size:12.5px;line-height:1.5;margin:0;white-space:pre-wrap}
.uc .tool{font-size:12px;color:var(--soft);margin-top:8px}.uc .tool code{color:var(--blue)}
.conn{display:grid;grid-template-columns:1.1fr 1fr;gap:28px;margin-top:18px;align-items:start}
.conn .plans{display:grid;grid-template-columns:repeat(3,1fr);border-top:1px solid var(--rule);margin-top:14px}
.conn .plans div{padding:12px 10px 0 0}.conn .plans b{display:block;font-size:22px}
.tl{columns:2;column-gap:40px;margin-top:16px}
.tl div{break-inside:avoid;padding:9px 0;border-top:1px solid var(--rule)}
.tl code{color:var(--blue);font-size:13px}.tl span{display:block;color:var(--soft);font-size:14px;margin-top:2px}
@media (max-width:860px){.uc,.conn{grid-template-columns:1fr}.tl{columns:1}.conn .plans{grid-template-columns:1fr 1fr 1fr}}
</style>"""

USE_CASES = [  # (colour, who, title, what you ask, tool, answer excerpt as the server returned it, wide)
    ("var(--blue)", "Lawyers", "Check every citation in a draft",
     "Paste a petition or judgment. Each citation comes back checked against the law in force on the date you give.",
     "check_citations",
     "“Section 420 of the IPC”\n  status: repealed_code (IPC repealed from 1 July 2024)\n  successor: BNS 318(4), read by hand against both texts\n\n“Section 438 of the CrPC”\n  status: repealed_code\n  successor: BNSS 482 (anticipatory bail; CrPC 482 is now BNSS 528)\n\n“section 17(5)(b) of the CGST Act, 2017”\n  status: ok", True),
    ("var(--blue)", "Lawyers", "Old code to new, with what changed",
     "Ask for the successor of any IPC, CrPC or Evidence Act section.",
     "old_to_new",
     "Evidence Act 133 → BSA 138\n  changed words: “not illegal merely because it proceeds upon\n  the uncorroborated testimony of an accomplice” became\n  “not illegal if it proceeds upon the corroborated testimony”\n\nIPC 377 → no successor (the BNS has no such offence)", False),
    ("var(--blue)", "Lawyers", "Is it bailable? Which court?",
     "The BNSS First Schedule row for the exact sub-section.",
     "offence_classification",
     "BNS 318(4): Cheating and dishonestly inducing\n  delivery of property\n  punishment: imprisonment for 7 years and fine\n  cognizable, non-bailable\n  triable by: Magistrate of the first class", False),
    ("var(--saffron)", "Tax practitioners", "Is this GST notice time-barred?",
     "Give the financial year, the ground and the date on the notice.",
     "gst_notice_time_limit",
     "FY 2019-20, s.73, notice dated 15 June 2024\n  annual return due: 31 Mar 2021 (95/2020, as amended by 4/2021)\n  order limit, s.73(10): 31 Mar 2024\n  extended under s.168A: 31 Aug 2024 (56/2023-Central Tax)\n  last date for the notice, s.73(2): 31 May 2024\n  verdict: late", False),
    ("var(--saffron)", "Tax practitioners", "The rate on the date of supply",
     "CGST rate, exemption and compensation cess on any day since 1 July 2017.",
     "gst_rate_on_date",
     "HSN 8703, 1 June 2019\n  CGST 14% (1/2017-CT(Rate), Schedule IV, S. No. 165)\n  cess: 17% up to 1500 cc, 20% above, 22% for SUVs\n\nHSN 8703, today\n  CGST 9% for small cars, 20% for others (9/2025)\n  cess: Nil", False),
    ("var(--saffron)", "Tax practitioners", "Where does this notification get its power?",
     "From the notification, through the Acts, up to the Constitution.",
     "gst_chain_of_authority",
     "9/2023-Central Tax\n  ← CGST Act s.168A (power to extend time limits)\n  ← IGST Act s.20, UTGST Act s.21\n  ← Constitution art. 246A, 269A\n  ← art. 279A (issued on the GST Council's recommendation)", False),
    ("var(--teal)", "Everyone", "The text as it stood on a day",
     "Constitution articles on any date since 1950, and the text of 882 Acts today.",
     "get_provision",
     "Article 21A on 1 June 2009\n  not yet in force; in force from 1 April 2010\n  “The State shall provide free and compulsory education to\n  all children of the age of six to fourteen years ...”", False),
]

def _case(c, who, h, q, tool, ans, wide):
    return (f'<div class="case{" wide" if wide else ""}" style="--c:{c}"><h3>{E(h)}</h3><p class="q"><b>{E(who)}.</b> {E(q)}</p>'
            f'<pre>{E(ans)}</pre><div class="tool">Tool: <code>{tool}</code>. Answer as the server returned it, shortened.</div></div>')

TOOLS = [
    ("check_citations", "Every citation in a text, checked: repealed, omitted, not yet in force, or no such section."),
    ("get_provision", "Text of a section, sub-section or article; Constitution articles on any date."),
    ("old_to_new", "IPC, CrPC or Evidence Act section to its BNS, BNSS or BSA successor."),
    ("new_to_old", "The reverse: what a new-code section replaced."),
    ("offence_classification", "Punishment, cognizable, bailable and court, from the BNSS First Schedule."),
    ("search_law", "Full-text search over the Acts, with everyday terms such as cheque bounce or FIR."),
    ("get_gst_notification", "A GST notification with its text, and what amended or rescinded it."),
    ("get_gst_circular", "A GST circular, instruction or order."),
    ("search_gst_documents", "Full-text search over 1,318 notifications and 365 circulars."),
    ("gst_chain_of_authority", "The power behind a notification, up to the Constitution."),
    ("gst_rate_on_date", "CGST rate, exemption and compensation cess on any date since 1 July 2017."),
    ("gst_notice_time_limit", "Last dates for a demand notice and order under ss.73, 74 and 74A."),
    ("gst_rate_2017", "The rate schedule exactly as first issued in 2017."),
    ("about_pramana", "What the data covers, where each part comes from, and how sure it is."),
]

CLAUDE_CFG = ('{\n  "mcpServers": {\n    "pramana": {\n      "type": "http",\n      "url": "' + MCP_URL + '",\n'
              '      "headers": { "Authorization": "Bearer YOUR_KEY" }\n    }\n  }\n}')
use_body = USE_CSS + (
    '<section class="f" id="connect"><div class="kicker">For your AI assistant</div><h2>Connect it once, then just ask</h2>'
    '<p class="lede">Pramana is also an MCP server, the standard way for Claude and other AI assistants to call outside tools. '
    'Your assistant asks it about the law and gets the official text back with its source, instead of answering from memory.</p>'
    '<div class="conn"><div><pre>' + E(CLAUDE_CFG) + '</pre>'
    '<p class="proof">In Claude, add it as a custom connector with this address, or put the lines above in your MCP settings. '
    'Any client that speaks MCP over HTTP works the same way.</p></div>'
    '<div><p style="margin-top:0">Every call needs an API key. To get one, '
    '<a href="https://github.com/sk1122/pramana/issues">open an issue on GitHub</a>.</p>'
    '<div class="plans"><div><b>100</b>calls a day, free</div><div><b>20,000</b>calls a day, Pro</div><div><b>1,000,000</b>calls a day, Enterprise</div></div>'
    '</div></div></section>'
    '<section class="f" id="cases"><h2>What people ask it</h2>'
    '<p class="lede">Real questions, with the answers the live server gave on 11 December 2026.</p>'
    '<div class="uc">' + "".join(_case(*c) for c in USE_CASES) + '</div></section>'
    '<section class="f" id="tools"><h2>The fourteen tools</h2><div class="tl">'
    + "".join(f'<div><code>{n}</code><span>{E(d)}</span></div>' for n, d in TOOLS) + '</div></section>'
    '<section class="f" id="limits"><h2>What it does not do</h2>'
    '<p class="lede">Every answer says where its text comes from: the Gazette, the official Constitution, India Code, or CBIC. '
    'It reports the law as written and computes dates from it. It does not know about court rulings, stays, or anything published after the data date, '
    'and it is not legal advice. Findings are graded on the <a href="method.html#grades">How sure</a> page.</p></section>')

# --- site-wide search: every section heading on every page, every Act, every replayed provision ---------------------
def search_index(pages):
    idx = []
    for f, body in pages:
        for m in re.finditer(r'<section class="f" id="([\w-]+)">.*?<h2[^>]*>(.*?)</h2>', body, re.S):
            idx.append([re.sub(r"<[^>]+>", "", m.group(2)).strip(), f"{f}#{m.group(1)}", "Finding"])
    for x in D.get("lookup", []):
        idx.append([x["t"], "laws.html?q=" + x["t"].replace(" ", "+") + "#lookup", "Act"])
    for a, _ in OD.get("versions", []):
        lab = ("Article " + a) if not a.startswith("S") else a.replace("S7_", "Seventh Schedule ").replace("_", " ")
        idx.append([lab, f"constitution.html?a={a}#onday", "History"])
    seen = set()
    return [x for x in idx if not (tuple(x[:2]) in seen or seen.add(tuple(x[:2])))]


# --- write ---------------------------------------------------------------------------------------------------------
W = lambda f, s_: open(os.path.join(out, f), "w").write(s_)
# the script, cut at its top-level comments into pieces run one after another: a piece whose section is on another page
# may fail without stopping the rest (top-level names declared in one piece stay visible to the next)
PIECES = [x for x in re.split(r"\n(?=// )", script) if x.strip()]
for k, x in enumerate(PIECES):
    W(f"app-{k}.js", x)
for f in os.listdir(out):
    if re.fullmatch(r"app-(\d+)\.js", f) and int(re.findall(r"\d+", f)[0]) >= len(PIECES):
        os.remove(os.path.join(out, f))
if os.path.exists(os.path.join(out, "app.js")):
    os.remove(os.path.join(out, "app.js"))

# ---------- the chat: a sidebar on every page (chat.js), opened from the header or the box on the home page.
# The conversation is kept in the browser (localStorage) and sent with each question, newest first, up to a budget;
# older messages stay on screen but are left out of what is sent. The model's key stays in the Worker (/api/chat).
TURNSTILE_SITEKEY = os.environ.get("PRAMANA_TURNSTILE_SITEKEY", "")
CHAT_CSS = """
button.askbtn{align-self:center;background:var(--ink);color:var(--paper);border:0;border-radius:6px;padding:6px 12px;font-size:13px;font-weight:600;cursor:pointer;margin-left:14px;white-space:nowrap}
button.askbtn:active{transform:scale(.98)}
@media (max-width:1240px) and (min-width:901px){header.top .wrap{gap:18px!important}header.top .nm small{display:none}.sbox input{width:150px!important}button.askbtn{margin-left:0}}
@media (max-width:900px){button.askbtn{order:1;margin-left:auto}button.askbtn+button.theme{margin-left:8px!important}}
:root{--chatw:min(520px,100vw)}
@media (min-width:1560px){:root{--chatw:clamp(420px,34vw,540px)}html.chat-open body{padding-right:var(--chatw)}body{transition:padding-right .32s cubic-bezier(.16,1,.3,1)}html.chat-open header.top .wrap{gap:18px!important}html.chat-open header.top .nm small{display:none}html.chat-open .sbox input{width:150px!important}}
.chatbk{position:fixed;inset:0;background:rgb(20 24 42 / .32);opacity:0;pointer-events:none;transition:opacity .25s;z-index:39}
@media (max-width:1559px){html.chat-open .chatbk{opacity:1;pointer-events:auto}}
.chatp{position:fixed;top:0;right:0;height:100dvh;width:var(--chatw);background:var(--paper);border-left:1px solid var(--rule);
 display:grid;grid-template-rows:auto 1fr auto;z-index:40;transform:translateX(102%);transition:transform .32s cubic-bezier(.16,1,.3,1);visibility:hidden}
html.chat-open .chatp{transform:none;visibility:visible}
@media (max-width:1559px){.chatp{box-shadow:-24px 0 60px rgb(20 24 42 / .18)}}
@media (prefers-reduced-motion:reduce){.chatp,body,.chatbk{transition:none}}
.chatp .ch{display:flex;align-items:center;gap:6px;padding:12px 14px 12px 20px;border-bottom:1px solid var(--rule)}
.chatp .ch .t{margin-right:auto;line-height:1.2}
.chatp .ch .t b{display:block;font:600 17px "Iowan Old Style",Palatino,Georgia,serif;color:var(--ink)}
.chatp .ch .t small{font-size:12px;color:var(--soft)}
.chatp .qb{background:none;border:0;color:var(--soft);border-radius:6px;padding:6px 9px;font:inherit;font-size:13px;cursor:pointer}
.chatp .qb:hover{background:var(--card);color:var(--ink)}
.chatp .qb.x{font-size:20px;line-height:1;padding:4px 9px}
.chatp .cl{overflow-y:auto;padding:20px 20px 8px;display:flex;flex-direction:column;gap:18px;overscroll-behavior:contain;scroll-behavior:smooth}
.chatp .m{font-size:15px;line-height:1.62;color:var(--ink);overflow-wrap:anywhere}
.chatp .m.u{align-self:flex-end;max-width:85%;background:var(--card);border:1px solid var(--rule);border-radius:12px 12px 4px 12px;padding:9px 13px;white-space:pre-wrap}
.chatp .m.a{padding:0 2px}
.chatp .m.a p{margin:0 0 10px}.chatp .m.a p:last-child{margin-bottom:0}
.chatp .m.a h4{font:600 13px/1.3 system-ui,sans-serif;letter-spacing:.02em;color:var(--soft);margin:14px 0 6px}
.chatp .m.a h4:first-child{margin-top:0}
.chatp .m.a ul,.chatp .m.a ol{margin:2px 0 10px;padding-left:20px}.chatp .m.a li{margin:3px 0}
.chatp .m.a b{font-weight:600}.chatp .m.a code{font-size:13px;background:var(--card);border:1px solid var(--rule);border-radius:4px;padding:0 4px}
.chatp .m.a .disc{font-size:12.5px;color:var(--soft);margin-top:10px}
.chatp .act{font-size:13px;color:var(--soft);margin-bottom:8px}
.chatp .act .live{display:flex;align-items:center;gap:8px}
.chatp .act .live i{width:7px;height:7px;border-radius:50%;background:var(--saffron);animation:chpulse 1s ease-in-out infinite}
@keyframes chpulse{50%{opacity:.25}}
.chatp details.src summary{cursor:pointer;color:var(--soft);font-size:12.5px;list-style:none}
.chatp details.src summary::-webkit-details-marker{display:none}
.chatp details.src summary::before{content:"\\25B8\\00a0 "}.chatp details.src[open] summary::before{content:"\\25BE\\00a0 "}
.chatp details.src ul{margin:6px 0 0;padding-left:18px;font-size:12.5px;color:var(--soft)}
.chatp .tools-row{display:flex;gap:4px;margin-top:8px;opacity:.85}
.chatp .tools-row button{background:none;border:0;color:var(--soft);font:inherit;font-size:12.5px;padding:3px 6px;border-radius:5px;cursor:pointer}
.chatp .tools-row button:hover{background:var(--card);color:var(--ink)}
.chatp .wait{display:grid;gap:7px}.chatp .wait span{height:10px;border-radius:4px;background:linear-gradient(90deg,var(--rule),var(--paper),var(--rule));background-size:200% 100%;animation:chshim 1.3s linear infinite}
.chatp .wait span:nth-child(2){width:86%}.chatp .wait span:nth-child(3){width:58%}
@keyframes chshim{to{background-position:-200% 0}}
@media (prefers-reduced-motion:reduce){.chatp .wait span,.chatp .act .live i{animation:none}}
.chatp .err{color:var(--red);font-size:14px}
.chatp .cut{font-size:12px;color:var(--soft);text-align:center;display:flex;align-items:center;gap:10px}
.chatp .cut::before,.chatp .cut::after{content:"";flex:1;border-top:1px dashed var(--rule)}
.chatp .empty h3{font:600 20px "Iowan Old Style",Palatino,Georgia,serif;color:var(--ink);margin:6px 0 6px}
.chatp .empty p{color:var(--soft);font-size:14.5px;line-height:1.55;margin:0 0 18px}
.chatp .empty .grp{margin-bottom:14px}
.chatp .empty .grp div{font-size:12.5px;color:var(--soft);margin-bottom:6px}
.chatp .ex{display:grid;gap:6px}
.chatp .ex button{background:var(--card);border:1px solid var(--rule);color:var(--ink);border-radius:8px;padding:9px 12px;font:inherit;font-size:14px;cursor:pointer;text-align:left;transition:border-color .15s}
.chatp .ex button:hover{border-color:var(--saffron)}
.chatp form{padding:10px 16px 14px;display:grid;gap:6px}
.chatp .box{display:grid;grid-template-columns:1fr auto;align-items:end;gap:6px;background:var(--card);border:1px solid var(--rule);border-radius:12px;padding:6px 6px 6px 12px;transition:border-color .15s}
.chatp .box:focus-within{border-color:var(--saffron)}
.chatp textarea{border:0;outline:0;background:transparent;color:var(--ink);resize:none;font:inherit;font-size:15px;line-height:1.45;padding:7px 0;max-height:180px;min-height:22px}
.chatp .send{background:var(--ink);color:var(--paper);border:0;border-radius:8px;height:36px;padding:0 14px;font:inherit;font-size:14px;font-weight:600;cursor:pointer}
.chatp .send.stop{background:transparent;color:var(--ink);border:1px solid var(--rule)}
.chatp .send:active{transform:scale(.97)}
.chatp .note{font-size:11.5px;color:var(--soft);text-align:center}
.chatp label.sr{position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0)}
@media (max-width:760px){.heads{grid-template-columns:minmax(0,1fr)!important}.head{min-width:0}.head *{overflow-wrap:anywhere}}
.ask{margin:8px 0 34px}.ask h2{margin:0 0 6px}.ask .sub{color:var(--soft);margin:0 0 14px;max-width:62ch}
.ask label{display:block;font-size:14px;color:var(--ink);font-weight:600;margin-bottom:6px}
.ask .row{display:grid;grid-template-columns:1fr auto;gap:10px;align-items:end}
.ask textarea{width:100%;box-sizing:border-box;min-height:52px;resize:vertical;background:var(--card);color:var(--ink);border:1px solid var(--rule);border-radius:8px;padding:12px 14px;font:inherit;font-size:15px;line-height:1.45}
.ask textarea:focus{outline:2px solid var(--saffron);outline-offset:1px;border-color:transparent}
.ask button.go{background:var(--ink);color:var(--paper);border:0;border-radius:8px;padding:0 20px;height:52px;font:inherit;font-size:15px;font-weight:600;cursor:pointer;white-space:nowrap}
.ask button.go:active{transform:scale(.98)}
.ask .help{font-size:13px;color:var(--soft);margin-top:6px}
.ask .ex{display:flex;flex-wrap:wrap;gap:8px;margin-top:12px}
.ask .ex button{background:transparent;border:1px solid var(--rule);color:var(--ink);border-radius:8px;padding:6px 11px;font:inherit;font-size:13.5px;cursor:pointer;text-align:left}
.ask .ex button:hover{border-color:var(--saffron)}
@media (max-width:640px){.ask .row{grid-template-columns:1fr}.ask button.go{width:100%}}
"""
CSS += CHAT_CSS
ASK_EXAMPLES = ["Is theft under BNS 303(2) bailable, and which court tries it?",
                "What replaced section 420 IPC?",
                "I got a GST section 73 notice for 2019-20 dated 20 June 2024. Any way out?",
                "GST rate on HSN 3004 today and in 2020?"]
CHAT_GROUPS = [["Criminal law", ["Is theft under BNS 303(2) bailable, and which court tries it?", "What replaced section 420 IPC, and what does it connect to?"]],
               ["Tax", ["I got a GST section 73 notice for 2019-20 dated 20 June 2024. Any way out?", "GST rate on HSN 3004 today and in 2020?"]],
               ["Constitution and Bills", ["What did Article 21A say on 1 June 2009?", "Which pending Bills would change Article 83?"]]]
ask_block = ('<section class="ask" id="ask"><h2>Ask the law</h2>'
    '<p class="sub">Answers come from the checked texts on this site, with the section and source for each point. Not legal advice.</p>'
    '<form id="askf"><label for="askq">Your question</label><div class="row">'
    '<textarea id="askq" maxlength="2000" rows="2" placeholder="e.g. What does section 103 of the BNS say?"></textarea>'
    '<button class="go" type="submit">Ask</button></div>'
    '<div class="help">The answer opens in a panel on the right. Covers central Acts, the Constitution, the new criminal codes and GST.</div>'
    '</form><div class="ex">' + "".join(f'<button type="button">{x}</button>' for x in ASK_EXAMPLES) + '</div></section>'
    + r"""<script>(()=>{const f=document.getElementById('askf'),q=document.getElementById('askq');
const go=t=>{t=t.trim();if(!t)return;q.value='';(window.PramanaChat?PramanaChat.ask(t):addEventListener('load',()=>PramanaChat.ask(t)))};
f.addEventListener('submit',e=>{e.preventDefault();go(q.value)});
q.addEventListener('keydown',e=>{if(e.key==='Enter'&&!e.shiftKey){e.preventDefault();go(q.value)}});
document.querySelectorAll('.ask .ex button').forEach(x=>x.addEventListener('click',()=>go(x.textContent)));})()</script>""")
CHAT_JS = r"""// Pramana chat panel. History lives in localStorage; each question sends the newest messages that fit the budget.
(()=>{
const KEY='pramana-chat-v1',KEEP=120,SEND_MSGS=30,SEND_CHARS=24000;
const GROUPS=__GROUPS__,SITEKEY=__SITEKEY__;
const NAMES={get_provision:'Read',check_citations:'Checked citations in',old_to_new:'Mapped to the new code',new_to_old:'Mapped to the old code',offence_classification:'BNSS First Schedule for BNS',search_law:'Searched the Acts for',get_gst_notification:'Read notification',gst_chain_of_authority:'Traced the authority for',search_gst_documents:'Searched GST documents for',get_gst_circular:'Read circular',gst_rate_2017:'2017 rate schedule',gst_rate_on_date:'Rates on the date',gst_notice_time_limit:'Worked out the time limit',related_provisions:'Followed the connections of',bills_affecting:'Checked Bills affecting',about_pramana:'About the data'};
const LIVE={get_provision:'Reading',search_law:'Searching',related_provisions:'Following connections of',bills_affecting:'Checking Bills for',gst_notice_time_limit:'Working out the time limit',offence_classification:'Checking the First Schedule for',old_to_new:'Finding the new section for',new_to_old:'Finding the old section for'};
let msgs=[];try{msgs=JSON.parse(localStorage.getItem(KEY)||'[]').filter(m=>m&&typeof m.content==='string')}catch{}
const save=()=>{try{localStorage.setItem(KEY,JSON.stringify(msgs.slice(-KEEP)))}catch{}};
const esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
function md(t){t=t.replace(/\n*Not legal advice\.?\s*$/i,'');
 const lines=esc(t).replace(/\*\*(.+?)\*\*/g,'<b>$1</b>').replace(/`([^`]+)`/g,'<code>$1</code>').split('\n');let h='',list='',p=[];
 const fl=()=>{if(p.length){h+='<p>'+p.join('<br>')+'</p>';p=[]}},cl=()=>{if(list){h+='</'+list+'>';list=''}};
 for(const l of lines){let m;
  if((m=l.match(/^\s*#{1,4}\s+(.*)/))){fl();cl();h+='<h4>'+m[1].replace(/<\/?b>/g,'')+'</h4>'}
  else if((m=l.match(/^\s*<b>([^<]{2,40})<\/b>:?\s*$/))){fl();cl();h+='<h4>'+m[1]+'</h4>'}
  else if((m=l.match(/^\s*[-*•]\s+(.*)/))){fl();if(list!=='ul'){cl();h+='<ul>';list='ul'}h+='<li>'+m[1]+'</li>'}
  else if((m=l.match(/^\s*\d+[.)]\s+(.*)/))){fl();if(list!=='ol'){cl();h+='<ol>';list='ol'}h+='<li>'+m[1]+'</li>'}
  else{cl();if(l.trim())p.push(l);else fl()}}
 fl();cl();return h}
function label(name,g,live){g=g||{};const what=(g.section?((g.act||g.code||'')+' s.'+g.section).trim():g.notification||g.number||(g.hsn?'HSN '+g.hsn:'')||g.financial_year||(g.query?'"'+g.query+'"':'')).trim();
 return ((live?LIVE[name]||'Checking':NAMES[name]||name)+' '+what).trim()}
function window_(){let n=0,c=0,i=msgs.length;while(i>0&&n<SEND_MSGS&&c+msgs[i-1].content.length<=SEND_CHARS){i--;n++;c+=msgs[i].content.length}
 while(i<msgs.length&&msgs[i].role!=='user')i++;return i}
const bk=document.createElement('div');bk.className='chatbk';document.body.appendChild(bk);
const panel=document.createElement('aside');panel.className='chatp';panel.setAttribute('aria-label','Ask the law');
panel.innerHTML='<div class="ch"><div class="t"><b>Ask the law</b><small>From Pramana\'s checked texts</small></div><button type="button" class="qb" data-new>New chat</button><button type="button" class="qb x" data-close aria-label="Close the chat">&times;</button></div>'
 +'<div class="cl" aria-live="polite"></div>'
 +'<form><label class="sr" for="chatq">Your question</label><div class="box"><textarea id="chatq" rows="1" maxlength="2000" placeholder="Ask about an Act, a section, GST..."></textarea><button class="send" type="submit">Ask</button></div>'
 +(SITEKEY?'<div class="cf"></div>':'')+'<div class="note">Not legal advice. Check anything important with a lawyer.</div></form>';
document.body.appendChild(panel);
const log=panel.querySelector('.cl'),form=panel.querySelector('form'),q=panel.querySelector('textarea'),send=panel.querySelector('.send');
let busy=false,ctl=null,tsId=null;
const near=()=>log.scrollHeight-log.scrollTop-log.clientHeight<140;
function srcs(m){const t=m.tools||[];return t.length?'<details class="src"><summary>Checked '+t.length+' source'+(t.length>1?'s':'')+'</summary><ul>'+t.map(x=>'<li>'+esc(x)+'</li>').join('')+'</ul></details>':''}
function aHTML(m,i){return '<div class="m a">'+(m.tools&&m.tools.length?'<div class="act">'+srcs(m)+'</div>':'')+md(m.content)+(m.stopped?'<p class="disc">Stopped.</p>':'')
 +'<div class="tools-row"><button type="button" data-copy="'+i+'">Copy</button>'+(i===msgs.length-1?'<button type="button" data-redo>Ask again</button>':'')+'</div></div>'}
function render(){
 if(!msgs.length){log.innerHTML='<div class="empty"><h3>Ask about Indian law</h3><p>Central Acts, the Constitution on any date, the new criminal codes, GST and some State Acts. Every answer cites the section. Looking for a way out? Ask for the angles.</p>'
  +GROUPS.map(g=>'<div class="grp"><div>'+esc(g[0])+'</div><div class="ex">'+g[1].map(x=>'<button type="button">'+esc(x)+'</button>').join('')+'</div></div>').join('')+'</div>';return}
 const cut=window_();let h='';
 msgs.forEach((m,i)=>{if(i===cut&&cut>0)h+='<div class="cut">older messages are no longer sent</div>';h+=m.role==='user'?'<div class="m u">'+esc(m.content)+'</div>':aHTML(m,i)});
 log.innerHTML=h}
log.addEventListener('click',e=>{const ex=e.target.closest('.ex button');if(ex)return ask(ex.textContent);
 const c=e.target.closest('[data-copy]');if(c){const m=msgs[+c.dataset.copy];navigator.clipboard&&navigator.clipboard.writeText(m.content).then(()=>{c.textContent='Copied';setTimeout(()=>c.textContent='Copy',1200)});return}
 if(e.target.closest('[data-redo]')&&!busy){const last=msgs.length-1;if(msgs[last]?.role==='assistant'){msgs.pop();const u=msgs.pop();save();ask(u.content)}}
 if(e.target.closest('[data-retry]')&&!busy){ask(e.target.closest('[data-retry]').dataset.retry)}});
function open(){document.documentElement.classList.add('chat-open');render();log.scrollTop=log.scrollHeight;
 if(SITEKEY&&window.turnstile&&tsId===null)tsId=turnstile.render(panel.querySelector('.cf'),{sitekey:SITEKEY,size:'flexible'});setTimeout(()=>q.focus(),80)}
function close(){document.documentElement.classList.remove('chat-open')}
function setBusy(b){busy=b;send.textContent=b?'Stop':'Ask';send.classList.toggle('stop',b);send.type=b?'button':'submit'}
send.addEventListener('click',e=>{if(busy){e.preventDefault();ctl&&ctl.abort()}});
async function ask(text){text=(text||'').trim();if(!text||busy)return;open();setBusy(true);
 msgs.push({role:'user',content:text});save();render();
 const a=document.createElement('div');a.className='m a';a.innerHTML='<div class="act"><div class="live"><i></i><span>Reading the law</span></div></div><div class="body"><div class="wait"><span></span><span></span><span></span></div></div>';
 log.appendChild(a);log.scrollTop=log.scrollHeight;
 const act=a.querySelector('.act'),live=a.querySelector('.live span'),body=a.querySelector('.body'),used=[];let out='',stopped=false;
 ctl=new AbortController();
 try{const tok=SITEKEY&&window.turnstile&&tsId!==null?turnstile.getResponse(tsId):'';
  const r=await fetch('/api/chat',{method:'POST',signal:ctl.signal,headers:{'content-type':'application/json'},body:JSON.stringify({messages:msgs.slice(window_()).map(m=>({role:m.role,content:m.content})),turnstile:tok||''})});
  if(!r.ok||!(r.headers.get('content-type')||'').includes('event-stream')){let e='Something went wrong. Please try again.';try{e=(await r.json()).error||e}catch{}throw new Error(e)}
  const rd=r.body.pipeThrough(new TextDecoderStream()).getReader();let buf='';
  for(;;){const{value,done}=await rd.read();if(done)break;buf+=value;let i;
   while((i=buf.indexOf('\n\n'))>=0){const line=buf.slice(0,i).replace(/^data: /,'');buf=buf.slice(i+2);let ev;try{ev=JSON.parse(line)}catch{continue}
    if(ev.t==='text'){const stick=near();if(!out){act.innerHTML=srcs({tools:used})}out+=ev.d;body.innerHTML=md(out);if(stick)log.scrollTop=log.scrollHeight}
    else if(ev.t==='tool'){used.push(label(ev.name,ev.args,false));if(!out&&live)live.textContent=label(ev.name,ev.args,true)+'...'}
    else if(ev.t==='error')throw new Error(ev.d)}}
  if(!out)throw new Error('No answer came back. Please try again.')}
 catch(e){if(e.name==='AbortError'&&out){stopped=true}else{msgs.pop();save();
  a.innerHTML='<div class="err">'+esc(e.name==='AbortError'?'Stopped.':e.message)+'</div><div class="tools-row"><button type="button" data-retry="'+esc(text)+'">Try again</button></div>';setBusy(false);return}}
 finally{ctl=null;if(SITEKEY&&window.turnstile&&tsId!==null)try{turnstile.reset(tsId)}catch{}}
 msgs.push({role:'assistant',content:out,tools:used,stopped:stopped||undefined});save();setBusy(false);
 const stick=near();render();if(stick)log.scrollTop=log.scrollHeight;q.focus()}
form.addEventListener('submit',e=>{e.preventDefault();if(busy)return;const t=q.value;q.value='';q.style.height='auto';ask(t)});
q.addEventListener('keydown',e=>{if(e.key==='Enter'&&!e.shiftKey){e.preventDefault();form.requestSubmit()}});
q.addEventListener('input',()=>{q.style.height='auto';q.style.height=Math.min(q.scrollHeight,180)+'px'});
panel.querySelector('[data-close]').onclick=close;bk.onclick=close;
panel.querySelector('[data-new]').onclick=()=>{if(busy)return;msgs=[];save();render();q.focus()};
document.addEventListener('keydown',e=>{if(e.key==='Escape'&&document.documentElement.classList.contains('chat-open'))close()});
const btn=document.getElementById('askbtn');if(btn)btn.onclick=()=>document.documentElement.classList.contains('chat-open')?close():open();
window.PramanaChat={ask,open,close};
})();
""".replace("__GROUPS__", json.dumps(CHAT_GROUPS)).replace("__SITEKEY__", json.dumps(TURNSTILE_SITEKEY))
W("chat.js", CHAT_JS)
W("index.html", shell("index.html", "Home", "मुखपृष्ठ", "India's law, checked line by line by a proof machine",
                      "We wrote the Constitution, every central Act and the State Acts into Lean, a language whose checker accepts only what is proved. "
                      "Here is what it found.", ask_block + home))
W("constitution.html", shell("constitution.html", "Constitution", "संविधान", "The Constitution, on any day since 1950",
                             "Read the words in force on any date, see who gained power, and change an article to see what breaks.",
                             con_ins + sections(["onday"]) + phrase_block + amend_block + sections(["powers", "limits", "pending", "refs", "write"])))
W("bills.html", shell("bills.html", "Bills", "विधेयक", "Bills before Parliament, and every one since 1952",
                      "Each Bill applied, word for word, to the law it would change.", bill_ins + sections(["bills"]) + pmb_block + sections(["allbills"])))
W("laws.html", shell("laws.html", "Central laws", "केंद्रीय क़ानून", "What we found in the laws Parliament has made",
                     "References to repealed codes and to law that does not exist, names that are gone, fines never raised, and who holds the powers.",
                     laws_ins + sections(["codes", "checked", "names", "fines", "power", "repeal", "lookup", "flags"])))
W("states.html", shell("states.html", "States", "राज्य", "The laws of India's States",
                       "Each State and Union territory makes its own laws. We read them with the same checks as Parliament's.", states_ins + state_body))
W("method.html", shell("method.html", "How sure", "पद्धति", "How sure we are, and how it works",
                       "What Lean proves, what our scripts only read, and how we test the checker itself.", method_ins + grades_sec + sections(["trust"])))
W("use.html", shell("use.html", "Use it", "उपयोग", "Ask the law from your own AI assistant",
                    "Fourteen tools for lawyers, tax practitioners and builders, answering from the checked text with its source.", use_body))
for f_, ks in PAGE_KEYS.items():
    W("data-" + f_.replace(".html", ".js"), "const D=" + json.dumps({k: (D[k] if sub is None else {x: D[k][x] for x in sub if x in D[k]}) for k, sub in ks.items()},
                                                                   ensure_ascii=False, separators=(",", ":")) + ";\n")
if os.path.exists(os.path.join(out, "data.js")):
    os.remove(os.path.join(out, "data.js"))
W("unchanged.js", "const UNCH=" + json.dumps(UNCH, ensure_ascii=False, separators=(",", ":")) + ";\n")
BODIES = [(f, open(os.path.join(out, f)).read()) for f, *_ in PAGES]
W("search.js", "const SEARCH=" + json.dumps(search_index(BODIES), ensure_ascii=False, separators=(",", ":")) + ";\n")
missing = [s for s in SECT if s not in PAGEOF]
print("pages:", ", ".join(p for p, *_ in PAGES), "+ data.js, app-*.js" + (f"; sections on no page: {', '.join(missing)}" if missing else ""))

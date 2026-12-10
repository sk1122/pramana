"""Every Bill introduced in Parliament since 1952, from sansad.in: the list from both Houses, and each Bill's official
texts (as introduced, as passed by each House, as passed by both, the Act as gazetted, errata).

    python3 tools/sansad_bills.py <out dir>

Writes <out>/bills.json (every record from both Houses' lists, kept as sansad.in gives them) and
<out>/pdf/<house>-<year>-<number>-<kind>.pdf, with <out>/MANIFEST.tsv (url, file, bytes, sha256). Resumable: a file
already downloaded at its full size is not fetched again. Sequential, at least 1.5 s between requests. Committee
reports and synopses are left out: they are not the law.
"""
import hashlib, json, os, re, sys, time, urllib.parse, urllib.request, urllib.error

OUT = sys.argv[1]
API = ("https://sansad.in/api_rs/legislation/getBills?loksabha=&sessionNo=&billName=&house={house}&ministryName="
       "&billType=&billCategory=&billStatus=&introductionDateFrom=&introductionDateTo=&passedInLsDateFrom="
       "&passedInLsDateTo=&passedInRsDateFrom=&passedInRsDateTo=&page={page}&size=100&locale=en"
       "&sortOn=billIntroducedDate&sortBy=asc")
UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Safari/537.36"
FILES = [("billIntroducedFile", "introduced"), ("billPassedInLSFile", "passed-ls"), ("billPassedInRSFile", "passed-rs"),
         ("billPassedInBothHousesFile", "passed-both"), ("billGazettedFile", "gazette"), ("errataFile", "errata")]
_last = [0.0]


def log(s):
    print(time.strftime("%H:%M:%S"), s, flush=True)


def get(url, tries=6):
    delay = 5
    for i in range(tries):
        wait = 1.5 - (time.time() - _last[0])
        if wait > 0:
            time.sleep(wait)
        _last[0] = time.time()
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=180) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if e.code in (404, 400, 403) or (e.code == 500 and i >= 1):
                raise                          # sansad.in answers 500 for a file it does not have
            log(f"  retry {i + 1} {url[:120]} -> {e}")
        except (urllib.error.URLError, TimeoutError, ConnectionError, OSError) as e:
            log(f"  retry {i + 1} {url[:120]} -> {e}")
        time.sleep(delay)
        delay = min(delay * 2, 120)
    raise RuntimeError("gave up " + url)


def listing():
    p = os.path.join(OUT, "bills.json")
    if os.path.exists(p):
        return json.load(open(p))
    recs = []
    for house in ("Lok Sabha", "Rajya Sabha"):
        page = 1
        while True:
            d = json.loads(get(API.format(house=urllib.parse.quote(house), page=page)))
            for r in d["records"]:
                r["_listedIn"] = house
                recs.append({k: (v.strip() if isinstance(v, str) else v) for k, v in r.items()})
            log(f"{house} page {page}/{d['_metadata']['totalPages']}")
            if page >= d["_metadata"]["totalPages"]:
                break
            page += 1
    json.dump(recs, open(p + ".tmp", "w"), ensure_ascii=False, indent=0)
    os.replace(p + ".tmp", p)
    return recs


def main():
    os.makedirs(os.path.join(OUT, "pdf"), exist_ok=True)
    recs = listing()
    log(f"{len(recs)} Bills listed")
    rows, seen = [], set()
    todo = []
    for r in recs:
        h = "ls" if r["_listedIn"] == "Lok Sabha" else "rs"
        num = re.sub(r"[^0-9A-Za-z]+", "", str(r.get("billNumber") or "x")) or "x"
        for field, kind in FILES:
            u = r.get(field)
            if not u or not u.startswith("http") or u in seen:
                continue
            seen.add(u)
            todo.append((u, f"{h}-{r.get('billYear') or 0}-{num}-{kind}", r))
    todo.sort(key=lambda x: -(x[2].get("billYear") or 0))     # newest first
    log(f"{len(todo)} files to fetch")
    for n, (u, name, r) in enumerate(todo, 1):
        path = os.path.join(OUT, "pdf", name + ".pdf")
        k = 2
        while path in [x[1] for x in rows[-20:]]:
            path = os.path.join(OUT, "pdf", f"{name}-{k}.pdf"); k += 1
        if not (os.path.exists(path) and os.path.getsize(path) > 0):
            try:
                data = get(u.replace(" ", "%20"))
            except Exception as e:
                rows.append((u, path, "", "", f"FAIL {e}"))
                continue
            with open(path + ".part", "wb") as f:
                f.write(data)
            os.replace(path + ".part", path)
            if n % 25 == 0:
                log(f"[{n}/{len(todo)}] {name} {len(data)}")
        data = open(path, "rb").read()
        rows.append((u, path, str(len(data)), hashlib.sha256(data).hexdigest(),
                     "" if data[:4] == b"%PDF" else "not a PDF"))
        if n % 200 == 0:
            write(rows)
    write(rows)
    log("DONE")


def write(rows):
    p = os.path.join(OUT, "MANIFEST.tsv")
    with open(p + ".tmp", "w") as f:
        f.write("url\tfile\tbytes\tsha256\tnote\n")
        for row in rows:
            f.write("\t".join(row) + "\n")
    os.replace(p + ".tmp", p)


if __name__ == "__main__":
    main()

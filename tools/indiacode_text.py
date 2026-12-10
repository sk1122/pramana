"""Clean body text of an India Code PDF: drops the diagonal "India Code" watermark (tall boxes) and the footnotes
(amendment notes, set in smaller type). Lines are rebuilt from word boxes; indentation is kept roughly.

    python3 tools/indiacode_text.py <pdf> <out.txt>
"""
import re, subprocess, html, sys, collections


def clean_text(pdf):
    h = subprocess.run(["pdftotext", "-bbox", pdf, "-"], capture_output=True, text=True).stdout
    pages = re.findall(r"<page (.*?)</page>", h, re.S)
    allw = []
    for page in pages:
        allw.append([(float(x), float(y), float(X), float(Y), html.unescape(w)) for x, y, X, Y, w in
                     re.findall(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)</word>', page)])
    hs = collections.Counter(round(w[3] - w[1], 1) for p in allw for w in p)
    body = hs.most_common(1)[0][0]                      # the body type size
    out = []
    for words in allw:
        keep = [w for w in words if w[3] - w[1] <= body + 4]   # the watermark is set much taller
        keep = [w for w in keep if not (w[4] in ("In", "di", "aC", "od", "e") and abs((w[3] - w[1]) - body) > 0.3)]
        # footnotes: smaller type below the last line of body type on the page
        # (a page number set in body type at the foot of the page does not count as body)
        low = max((w[3] for w in keep if abs((w[3] - w[1]) - body) < 0.6 and not re.fullmatch(r"\d{1,4}", w[4])),
                  default=1e9)
        keep = [w for w in keep if not (w[3] > low + 2 and w[3] - w[1] < body - 0.8)]
        keep.sort(key=lambda w: (w[3], w[0]))
        groups, cur, cy = [], [], None
        for w in keep:
            if cy is None or abs(w[3] - cy) > 3:
                if cur:
                    groups.append(cur)
                cur, cy = [w], w[3]
            else:
                cur.append(w)
        if cur:
            groups.append(cur)
        lines = []
        for g in groups:
            g.sort(key=lambda w: w[0])
            ind = max(0, int((g[0][0] - 70) / 6))
            lines.append(" " * min(ind, 30) + " ".join(x[4] for x in g))
        # page number, alone or with the running head ("6   THE ARBITRATION AND CONCILIATION ACT, 1996")
        lines = [l for l in lines if not re.fullmatch(r"\s*\d{1,4}(?:\s+[A-Z][A-Z0-9 ,().'&-]+)?\s*", l)]
        out.append("\n".join(lines))
    return "\f".join(out)


if __name__ == "__main__":
    open(sys.argv[2], "w").write(clean_text(sys.argv[1]))

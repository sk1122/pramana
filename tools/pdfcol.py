"""Text of the main column of a Gazette or Bill page, without side notes and line numbers.

Gazette pages from 2003 on, and Bills, print the side headings ("Amendment of article 82.") in the margin and line
numbers (5, 10, 15 …) at the edge. pdftotext runs them into the text. Here each word's box decides: only words whose box
lies inside the main column are kept, and lines are rebuilt from their vertical position.
"""
import re, subprocess, html


def main_column_text(pdf, lo=0.168, hi=0.80):
    h = subprocess.run(["pdftotext", "-bbox", pdf, "-"], capture_output=True, text=True).stdout
    out = []
    for page in re.findall(r"<page (.*?)</page>", h, re.S):
        W = float(re.search(r'width="([\d.]+)"', page).group(1))
        words = [(float(x), float(y), float(X), float(Y), html.unescape(w)) for x, y, X, Y, w in
                 re.findall(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)</word>', page)]
        keep = [w for w in words if w[0] >= lo * W and w[0] < hi * W and w[2] <= (hi + 0.04) * W]
        keep.sort(key=lambda w: (w[3], w[0]))          # by baseline (yMax), then left to right
        groups, cur, cy = [], [], None
        for w in keep:
            if cy is None or abs(w[3] - cy) > 4:
                if cur:
                    groups.append(cur)
                cur, cy = [w], w[3]
            else:
                cur.append(w)
        if cur:
            groups.append(cur)
        lines = [" ".join(x[4] for x in sorted(g, key=lambda w: w[0])) for g in groups]
        # a page number alone on a line
        lines = [l for l in lines if not re.fullmatch(r"\s*\d{1,3}\s*", l)]
        out.append("\n".join(lines))
    return "\f".join(out)

"""Integration tests: the three criminal codes, as parsed from the Gazette by ./tools/parse_all.sh."""
import csv, json, unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ACTS = {p.stem: json.loads(p.read_text(encoding="utf-8")) for p in (ROOT / "build/acts").glob("*.json")}


@unittest.skipUnless({"bns", "bnss", "bsa"} <= ACTS.keys(), "run ./tools/parse_all.sh first")
class Gazette(unittest.TestCase):
    def test_sections_before_a_group_heading(self):
        """gazette_headings.csv: the last words of a section, the heading below it, and the PDF page it starts on."""
        with open(ROOT / "tests/gazette_headings.csv", encoding="utf-8", newline="") as f:
            for row in csv.DictReader(f):
                with self.subTest(act=row["act"], section=row["section"]):
                    sections, n = ACTS[row["act"]]["sections"], int(row["section"])
                    self.assertEqual(sections[n - 1]["text"][-len(row["last_words"]):], row["last_words"])
                    self.assertEqual(sections[n]["group"], row["next_heading"])

    def test_no_proviso_inside_a_proviso(self):
        for name, act in ACTS.items():
            nested = [s["num"] for s in act["sections"] if any(u["path"].count("/proviso") > 1 for u in s["subs"])]
            self.assertEqual(nested, [], name)


if __name__ == "__main__":
    unittest.main()

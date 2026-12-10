import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JallianwalaBaghNationalMemorialAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["", "(a)", "(b)"]),
    ("4", ["(1)", "(1)(a)", "(1)(e)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("7A", [""]),
    ("8", [""]),
    ("8A", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2A)", "(3)"]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("10A", [""])]


/-- Jallianwala Bagh National Memorial Act, 1951: every section's subdivision paths. Source: India Code the-jallianwala-bagh-national-memorial-act-1951. -/
def index : ActIndex := {
  id := "jallianwala-bagh-national-memorial-act-1951", title := "Jallianwala Bagh National Memorial Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JallianwalaBaghNationalMemorialAct1951

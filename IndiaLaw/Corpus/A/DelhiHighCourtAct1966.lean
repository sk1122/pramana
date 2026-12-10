import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiHighCourtAct1966
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("3A", [""]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(d)(ii)", "(1)(e)", "(1)(e)(i)", "(1)(e)(ii)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(5)", "(6)", "(7)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""])]


/-- Delhi High Court Act, 1966: every section's subdivision paths. Source: India Code the-delhi-high-court-act-1966. -/
def index : ActIndex := {
  id := "delhi-high-court-act-1966", title := "Delhi High Court Act, 1966",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiHighCourtAct1966

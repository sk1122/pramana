import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HinduMinorityAndGuardianshipAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(b)", "(1)(b)(ii)", "(2)", "(2A)", "(3)"]),
    ("4", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(c)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["", "(a)", "(b)", "(c)", "(a)#2"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(6)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"])]


/-- Hindu Minority and Guardianship Act, 1956: every section's subdivision paths. Source: India Code the-hindu-minority-and-guardianship-act-1956. -/
def index : ActIndex := {
  id := "hindu-minority-and-guardianship-act-1956", title := "Hindu Minority and Guardianship Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HinduMinorityAndGuardianshipAct1956

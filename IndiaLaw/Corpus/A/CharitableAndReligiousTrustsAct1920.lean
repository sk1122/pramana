import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CharitableAndReligiousTrustsAct1920
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", [""]),
    ("9", ["", "(a)", "(b)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(1)(a)", "(2)"]),
    ("12", [""])]


/-- Charitable and Religious Trusts Act, 1920: every section's subdivision paths. Source: India Code the-charitable-and-religious-trusts-act-1920. -/
def index : ActIndex := {
  id := "charitable-and-religious-trusts-act-1920", title := "Charitable and Religious Trusts Act, 1920",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CharitableAndReligiousTrustsAct1920

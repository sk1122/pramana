import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalWaterwaysAct2016
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", [""]),
    ("4", ["", "(i)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["", "(iii)", "(iii)(vi)", "(iii)(vii)", "(iii)(viii)", "(iii)(x)", "(iii)(xiii)", "(a)", "(b)", "(c)", "(d)"])]


/-- National Waterways Act, 2016: every section's subdivision paths. Source: India Code the-national-waterways-act-2016. -/
def index : ActIndex := {
  id := "national-waterways-act-2016", title := "National Waterways Act, 2016",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalWaterwaysAct2016

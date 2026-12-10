import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EmblemsAndNamesPreventionOfImproperUseAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(2)(i)", "(2)(i)#2", "(2)(i)#3"])]


/-- Emblems and Names Prevention of Improper Use Act, 1950: every section's subdivision paths. Source: India Code the-emblems-and-names-prevention-of-improper-use-act-1950. -/
def index : ActIndex := {
  id := "emblems-and-names-prevention-of-improper-use-act-1950", title := "Emblems and Names Prevention of Improper Use Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EmblemsAndNamesPreventionOfImproperUseAct1950

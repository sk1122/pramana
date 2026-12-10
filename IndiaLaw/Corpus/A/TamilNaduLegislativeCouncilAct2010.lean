import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TamilNaduLegislativeCouncilAct2010
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""])]


/-- Tamil Nadu Legislative Council Act, 2010: every section's subdivision paths. Source: India Code the-tamil-nadu-legislative-council-act-2010. -/
def index : ActIndex := {
  id := "tamil-nadu-legislative-council-act-2010", title := "Tamil Nadu Legislative Council Act, 2010",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TamilNaduLegislativeCouncilAct2010

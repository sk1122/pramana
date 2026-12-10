import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AndhraPradeshLegislativeCouncilAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""])]


/-- Andhra Pradesh Legislative Council Act, 2005: every section's subdivision paths. Source: India Code the-andhra-pradesh-legislative-council-act-2005. -/
def index : ActIndex := {
  id := "andhra-pradesh-legislative-council-act-2005", title := "Andhra Pradesh Legislative Council Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AndhraPradeshLegislativeCouncilAct2005

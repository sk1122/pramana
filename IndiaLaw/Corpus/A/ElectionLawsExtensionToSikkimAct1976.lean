import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ElectionLawsExtensionToSikkimAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", ["(1)", "(2)", "(1)#2", "(2)#2", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(a)#2", "(3)(b)#2", "(3)(c)#2"])]


/-- Election Laws Extension to Sikkim Act, 1976: every section's subdivision paths. Source: India Code the-election-laws-extension-to-sikkim-act-1976. -/
def index : ActIndex := {
  id := "election-laws-extension-to-sikkim-act-1976", title := "Election Laws Extension to Sikkim Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ElectionLawsExtensionToSikkimAct1976

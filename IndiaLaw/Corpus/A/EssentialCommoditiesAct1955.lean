import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("10A", ["", "(1)", "(2)", "(3)", "(2)#2", "(1)#2", "(1)(a)", "(1)(b)", "(2)#3", "(2)(a)", "(2)(a)(ii)", "(3)#2", "(4)", "(1)#3", "(2)#4", "(2)(a)#2", "(2)(b)", "(1)#4", "(1)(a)#2", "(1)(b)#2", "(2)#5", "(3)#3", "(3)(ii)"])]


/-- Essential Commodities Act, 1955: every section's subdivision paths. Source: India Code the-essential-commodities-act-1955. -/
def index : ActIndex := {
  id := "essential-commodities-act-1955", title := "Essential Commodities Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EssentialCommoditiesAct1955

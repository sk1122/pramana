import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UsuriousLoansAct1918
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(3)(a)"]),
    ("3", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(iii)", "(1)(a)(i)#2", "(1)(a)(ii)", "(3)", "(4)", "(5)"]),
    ("4", [""])]


/-- Usurious Loans Act, 1918: every section's subdivision paths. Source: India Code the-usurious-loans-act-1918. -/
def index : ActIndex := {
  id := "usurious-loans-act-1918", title := "Usurious Loans Act, 1918",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["3"] := by decide +kernel

end IndiaLaw.Corpus.A.UsuriousLoansAct1918

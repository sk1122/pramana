import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EpidemicDiseasesAct1897
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("1A", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(b)", "(b)(i)", "(b)(ii)", "(5)"]),
    ("4", ["(i)", "(ii)", "(iii)", "(d)"]),
    ("5", ["(1)", "(2)", "(2)(b)"]),
    ("6", ["(1)", "(2)", "(2)(i)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(1)#2", "(2)#2", "(1)#3", "(2)#3", "(3)#2"]),
    ("7", [""])]


/-- Epidemic Diseases Act, 1897: every section's subdivision paths. Source: India Code the-epidemic-diseases-act-1897. -/
def index : ActIndex := {
  id := "epidemic-diseases-act-1897", title := "Epidemic Diseases Act, 1897",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1A"] := by decide +kernel

end IndiaLaw.Corpus.A.EpidemicDiseasesAct1897

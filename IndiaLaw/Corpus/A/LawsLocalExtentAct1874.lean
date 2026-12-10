import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LawsLocalExtentAct1874
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(a)", "(c)", "(d)", "(j)", "(jj)", "(k)"]),
    ("9", ["", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(10)", "(11)", "(12)", "(13)", "(14)", "(2)#2", "(3)#2", "(4)#2", "(5)#2", "(6)#2", "(7)#2", "(8)#2", "(9)", "(2)#3", "(3)#3", "(1)", "(2)#4", "(3)#4", "(4)#3", "(5)#3", "(6)#3", "(1)#2", "(2)#5", "(3)#5", "(4)#4"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""])]


/-- Laws Local Extent Act, 1874: every section's subdivision paths. Source: India Code the-laws-local-extent-act-1874. -/
def index : ActIndex := {
  id := "laws-local-extent-act-1874", title := "Laws Local Extent Act, 1874",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["9"] := by decide +kernel

end IndiaLaw.Corpus.A.LawsLocalExtentAct1874

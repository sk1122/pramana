import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DiplomaticRelationsViennaConventionAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(a)#2", "(b)#2", "(c)#2", "(a)#3", "(a)#4", "(b)#3", "(c)#3", "(d)#2", "(e)#2", "(f)#2", "(a)#5", "(b)#4", "(a)#6"])]


/-- Diplomatic Relations Vienna Convention Act, 1972: every section's subdivision paths. Source: India Code the-diplomatic-relations-vienna-convention-act-1972. -/
def index : ActIndex := {
  id := "diplomatic-relations-vienna-convention-act-1972", title := "Diplomatic Relations Vienna Convention Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DiplomaticRelationsViennaConventionAct1972

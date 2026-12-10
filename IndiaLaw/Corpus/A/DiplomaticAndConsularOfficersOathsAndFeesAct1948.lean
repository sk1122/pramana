import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DiplomaticAndConsularOfficersOathsAndFeesAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"])]


/-- Diplomatic and Consular Officers Oaths and Fees Act, 1948: every section's subdivision paths. Source: India Code the-diplomatic-and-consular-officers-oaths-and-fees-act-1948. -/
def index : ActIndex := {
  id := "diplomatic-and-consular-officers-oaths-and-fees-act-1948", title := "Diplomatic and Consular Officers Oaths and Fees Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DiplomaticAndConsularOfficersOathsAndFeesAct1948

import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UttaranchalAlterationOfNameAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""])]


/-- Uttaranchal Alteration of Name Act, 2006: every section's subdivision paths. Source: India Code the-uttaranchal-alteration-of-name-act-2006. -/
def index : ActIndex := {
  id := "uttaranchal-alteration-of-name-act-2006", title := "Uttaranchal Alteration of Name Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UttaranchalAlterationOfNameAct2006

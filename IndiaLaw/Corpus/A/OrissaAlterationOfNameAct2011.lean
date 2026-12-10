import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OrissaAlterationOfNameAct2011
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""])]


/-- Orissa Alteration of Name Act, 2011: every section's subdivision paths. Source: India Code the-orissa-alteration-of-name-act-2011. -/
def index : ActIndex := {
  id := "orissa-alteration-of-name-act-2011", title := "Orissa Alteration of Name Act, 2011",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OrissaAlterationOfNameAct2011

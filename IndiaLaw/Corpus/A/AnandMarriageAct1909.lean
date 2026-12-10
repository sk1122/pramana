import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AnandMarriageAct1909
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"])]


/-- Anand Marriage Act, 1909: every section's subdivision paths. Source: India Code the-anand-marriage-act-1909. -/
def index : ActIndex := {
  id := "anand-marriage-act-1909", title := "Anand Marriage Act, 1909",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AnandMarriageAct1909

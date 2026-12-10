import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PondicherryAlterationOfNameAct2006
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
    ("10", ["", "(b)", "(c)"])]


/-- Pondicherry Alteration of Name Act, 2006: every section's subdivision paths. Source: India Code the-pondicherry-alteration-of-name-act-2006. -/
def index : ActIndex := {
  id := "pondicherry-alteration-of-name-act-2006", title := "Pondicherry Alteration of Name Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PondicherryAlterationOfNameAct2006

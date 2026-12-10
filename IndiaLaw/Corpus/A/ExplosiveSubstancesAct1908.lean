import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ExplosiveSubstancesAct1908
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["", "(a)", "(b)"]),
    ("4", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", [""]),
    ("7", [""])]


/-- Explosive Substances Act, 1908: every section's subdivision paths. Source: India Code the-explosive-substances-act-1908. -/
def index : ActIndex := {
  id := "explosive-substances-act-1908", title := "Explosive Substances Act, 1908",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ExplosiveSubstancesAct1908

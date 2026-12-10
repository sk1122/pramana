import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NagaHillsTuensangAreaAct1957
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""])]


/-- Naga Hills Tuensang Area Act, 1957: every section's subdivision paths. Source: India Code the-naga-hills-tuensang-area-act-1957. -/
def index : ActIndex := {
  id := "naga-hills-tuensang-area-act-1957", title := "Naga Hills Tuensang Area Act, 1957",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NagaHillsTuensangAreaAct1957

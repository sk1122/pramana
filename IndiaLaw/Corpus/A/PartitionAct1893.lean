import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PartitionAct1893
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(4)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)", "(b)"]),
    ("10", [""])]


/-- Partition Act, 1893: every section's subdivision paths. Source: India Code the-partition-act-1893. -/
def index : ActIndex := {
  id := "partition-act-1893", title := "Partition Act, 1893",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.PartitionAct1893

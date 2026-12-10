import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StateArmedPoliceForcesExtensionOfLawsAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""])]


/-- State Armed Police Forces Extension of Laws Act, 1952: every section's subdivision paths. Source: India Code the-state-armed-police-forces-extension-of-laws-act-1952. -/
def index : ActIndex := {
  id := "state-armed-police-forces-extension-of-laws-act-1952", title := "State Armed Police Forces Extension of Laws Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StateArmedPoliceForcesExtensionOfLawsAct1952

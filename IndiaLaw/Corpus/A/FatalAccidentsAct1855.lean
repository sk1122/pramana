import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FatalAccidentsAct1855
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["/proviso"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""])]


/-- Fatal Accidents Act, 1855: every section's subdivision paths. Source: India Code the-fatal-accidents-act-1855. -/
def index : ActIndex := {
  id := "fatal-accidents-act-1855", title := "Fatal Accidents Act, 1855",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FatalAccidentsAct1855

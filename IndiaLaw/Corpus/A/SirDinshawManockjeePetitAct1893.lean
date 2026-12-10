import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SirDinshawManockjeePetitAct1893
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["/proviso"]),
    ("7", [""]),
    ("8", ["/proviso"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""])]


/-- Sir Dinshaw Manockjee Petit Act, 1893: every section's subdivision paths. Source: India Code the-sir-dinshaw-manockjee-petit-act-1893. -/
def index : ActIndex := {
  id := "sir-dinshaw-manockjee-petit-act-1893", title := "Sir Dinshaw Manockjee Petit Act, 1893",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SirDinshawManockjeePetitAct1893

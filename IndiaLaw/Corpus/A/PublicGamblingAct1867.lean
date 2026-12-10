import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicGamblingAct1867
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["", "(i)", "(ii)", "(ii)(a)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""])]


/-- Public Gambling Act, 1867: every section's subdivision paths. Source: India Code the-public-gambling-act-1867. -/
def index : ActIndex := {
  id := "public-gambling-act-1867", title := "Public Gambling Act, 1867",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicGamblingAct1867

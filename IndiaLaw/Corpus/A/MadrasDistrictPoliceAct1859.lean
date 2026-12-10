import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MadrasDistrictPoliceAct1859
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""])]


/-- Madras District Police Act, 1859: every section's subdivision paths. Source: India Code the-madras-district-police-act-1859. -/
def index : ActIndex := {
  id := "madras-district-police-act-1859", title := "Madras District Police Act, 1859",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MadrasDistrictPoliceAct1859

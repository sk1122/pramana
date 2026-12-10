import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralLawsExtensionToArunachalPradeshAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"])]


/-- Central Laws Extension to Arunachal Pradesh Act, 1993: every section's subdivision paths. Source: India Code the-central-laws-extension-to-arunachal-pradesh-act-1993. -/
def index : ActIndex := {
  id := "central-laws-extension-to-arunachal-pradesh-act-1993", title := "Central Laws Extension to Arunachal Pradesh Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralLawsExtensionToArunachalPradeshAct1993

import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TaxationLawsExtensionToJammuAndKashmirAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", [""])]


/-- Taxation Laws Extension to Jammu and Kashmir Act, 1972: every section's subdivision paths. Source: India Code the-taxation-laws-extension-to-jammu-and-kashmir-act-1972. -/
def index : ActIndex := {
  id := "taxation-laws-extension-to-jammu-and-kashmir-act-1972", title := "Taxation Laws Extension to Jammu and Kashmir Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TaxationLawsExtensionToJammuAndKashmirAct1972

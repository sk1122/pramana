import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DiplomaticAndConsularOfficersOathsAndFeesExtensionToJammuAndKashmirAct1973
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"])]


/-- Diplomatic and Consular Officers Oaths and Fees Extension to Jammu and Kashmir Act, 1973: every section's subdivision paths. Source: India Code the-diplomatic-and-consular-officers-oaths-and-fees-extension-to-jammu-and-kashmir-act-1973. -/
def index : ActIndex := {
  id := "diplomatic-and-consular-officers-oaths-and-fees-extension-to-jammu-and-kashmir-act-1973", title := "Diplomatic and Consular Officers Oaths and Fees Extension to Jammu and Kashmir Act, 1973",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DiplomaticAndConsularOfficersOathsAndFeesExtensionToJammuAndKashmirAct1973

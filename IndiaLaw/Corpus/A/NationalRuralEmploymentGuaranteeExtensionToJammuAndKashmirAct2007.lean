import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", [""])]


/-- National Rural Employment Guarantee Extension to Jammu and Kashmir Act, 2007: every section's subdivision paths. Source: India Code the-national-rural-employment-guarantee-extension-to-jammu-and-kashmir-act-2007. -/
def index : ActIndex := {
  id := "national-rural-employment-guarantee-extension-to-jammu-and-kashmir-act-2007", title := "National Rural Employment Guarantee Extension to Jammu and Kashmir Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007

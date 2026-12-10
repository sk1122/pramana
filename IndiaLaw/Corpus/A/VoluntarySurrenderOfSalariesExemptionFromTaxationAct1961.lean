import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"])]


/-- Voluntary Surrender of Salaries Exemption From Taxation Act, 1961: every section's subdivision paths. Source: India Code the-voluntary-surrender-of-salaries-exemption-from-taxation-act-1961. -/
def index : ActIndex := {
  id := "voluntary-surrender-of-salaries-exemption-from-taxation-act-1961", title := "Voluntary Surrender of Salaries Exemption From Taxation Act, 1961",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961

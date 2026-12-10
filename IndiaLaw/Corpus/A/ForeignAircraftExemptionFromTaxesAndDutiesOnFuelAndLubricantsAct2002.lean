import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ForeignAircraftExemptionFromTaxesAndDutiesOnFuelAndLubricantsAct2002
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""])]


/-- Foreign Aircraft Exemption From Taxes and Duties on Fuel and Lubricants Act, 2002: every section's subdivision paths. Source: India Code the-foreign-aircraft-exemption-from-taxes-and-duties-on-fuel-and-lubricants-act-2002. -/
def index : ActIndex := {
  id := "foreign-aircraft-exemption-from-taxes-and-duties-on-fuel-and-lubricants-act-2002", title := "Foreign Aircraft Exemption From Taxes and Duties on Fuel and Lubricants Act, 2002",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ForeignAircraftExemptionFromTaxesAndDutiesOnFuelAndLubricantsAct2002

import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CompaniesDonationsToNationalFundsAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""])]


/-- Companies Donations to National Funds Act, 1951: every section's subdivision paths. Source: India Code the-companies-donations-to-national-funds-act-1951. -/
def index : ActIndex := {
  id := "companies-donations-to-national-funds-act-1951", title := "Companies Donations to National Funds Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CompaniesDonationsToNationalFundsAct1951

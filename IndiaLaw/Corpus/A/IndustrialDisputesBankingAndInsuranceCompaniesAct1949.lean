import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndustrialDisputesBankingAndInsuranceCompaniesAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"])]


/-- Industrial Disputes Banking and Insurance Companies Act, 1949: every section's subdivision paths. Source: India Code the-industrial-disputes-banking-and-insurance-companies-act-1949. -/
def index : ActIndex := {
  id := "industrial-disputes-banking-and-insurance-companies-act-1949", title := "Industrial Disputes Banking and Insurance Companies Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndustrialDisputesBankingAndInsuranceCompaniesAct1949

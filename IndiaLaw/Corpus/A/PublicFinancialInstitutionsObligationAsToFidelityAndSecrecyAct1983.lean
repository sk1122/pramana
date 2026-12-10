import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicFinancialInstitutionsObligationAsToFidelityAndSecrecyAct1983
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("4", ["", "(a)"])]


/-- Public Financial Institutions Obligation As to Fidelity and Secrecy Act, 1983: every section's subdivision paths. Source: India Code the-public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983. -/
def index : ActIndex := {
  id := "public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", title := "Public Financial Institutions Obligation As to Fidelity and Secrecy Act, 1983",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicFinancialInstitutionsObligationAsToFidelityAndSecrecyAct1983

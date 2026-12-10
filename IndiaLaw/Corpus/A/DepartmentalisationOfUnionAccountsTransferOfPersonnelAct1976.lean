import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DepartmentalisationOfUnionAccountsTransferOfPersonnelAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(3)", "(4)"]),
    ("3", ["(1)", "(2)"])]


/-- Departmentalisation of Union Accounts Transfer of Personnel Act, 1976: every section's subdivision paths. Source: India Code the-departmentalisation-of-union-accounts-transfer-of-personnel-act-1976. -/
def index : ActIndex := {
  id := "departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", title := "Departmentalisation of Union Accounts Transfer of Personnel Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DepartmentalisationOfUnionAccountsTransferOfPersonnelAct1976

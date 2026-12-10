import IndiaLaw.Corpus.R.DepartmentalisationOfUnionAccountsTransferOfPersonnelAct1976

namespace IndiaLaw.Corpus.R.DepartmentalisationOfUnionAccountsTransferOfPersonnelAct1976
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(1)"⟩, ⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(2)"⟩, ⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(3)"⟩, ⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(3)"⟩, ⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(4)"⟩, ⟨"departmentalisation-of-union-accounts-transfer-of-personnel-act-1976", "2", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DepartmentalisationOfUnionAccountsTransferOfPersonnelAct1976

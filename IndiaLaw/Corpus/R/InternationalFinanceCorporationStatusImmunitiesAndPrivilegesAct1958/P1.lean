import IndiaLaw.Corpus.R.InternationalFinanceCorporationStatusImmunitiesAndPrivilegesAct1958

namespace IndiaLaw.Corpus.R.InternationalFinanceCorporationStatusImmunitiesAndPrivilegesAct1958
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"international-finance-corporation-status-immunities-and-privileges-act-1958", "4", "(2)"⟩, ⟨"international-finance-corporation-status-immunities-and-privileges-act-1958", "3", ""⟩, "section 3"⟩,
  ⟨⟨"international-finance-corporation-status-immunities-and-privileges-act-1958", "4", "(2)"⟩, ⟨"international-finance-corporation-status-immunities-and-privileges-act-1958", "1", ""⟩, "Section 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.InternationalFinanceCorporationStatusImmunitiesAndPrivilegesAct1958

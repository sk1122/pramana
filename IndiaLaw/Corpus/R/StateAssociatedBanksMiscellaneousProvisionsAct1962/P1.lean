import IndiaLaw.Corpus.R.StateAssociatedBanksMiscellaneousProvisionsAct1962

namespace IndiaLaw.Corpus.R.StateAssociatedBanksMiscellaneousProvisionsAct1962
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"state-associated-banks-miscellaneous-provisions-act-1962", "1", "(2)"⟩, ⟨"state-associated-banks-miscellaneous-provisions-act-1962", "3", ""⟩, "Section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.StateAssociatedBanksMiscellaneousProvisionsAct1962

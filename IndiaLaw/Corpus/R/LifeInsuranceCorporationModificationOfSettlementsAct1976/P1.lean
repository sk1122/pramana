import IndiaLaw.Corpus.R.LifeInsuranceCorporationModificationOfSettlementsAct1976

namespace IndiaLaw.Corpus.R.LifeInsuranceCorporationModificationOfSettlementsAct1976
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"life-insurance-corporation-modification-of-settlements-act-1976", "2", "(a)"⟩, ⟨"life-insurance-corporation-act-1956", "3", ""⟩, "section 3 of the Life Insurance Corporation Act, 1956"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LifeInsuranceCorporationModificationOfSettlementsAct1976

import IndiaLaw.Corpus.R.AndhraPradeshAndMysoreTransferOfTerritoryAct1968

namespace IndiaLaw.Corpus.R.AndhraPradeshAndMysoreTransferOfTerritoryAct1968
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "2", "(d)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "3", ""⟩, "section 3"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "3", "(3)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "4", "(a)"⟩, ⟨"andhra-state-act-1953", "3", "(1)"⟩, "sub-section (1) of section 3 of the Andhra State Act, 1953"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "8", ""⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "7", ""⟩, "section 7"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "9", "(2)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "9", "(3)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "12", "(a)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "3", ""⟩, "section 3"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "14", ""⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "13", ""⟩, "section 13"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "16", "(2)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "16", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "18", ""⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "13", ""⟩, "section 13"⟩,
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "19", "(2)"⟩, ⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "2", ""⟩, "sections 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AndhraPradeshAndMysoreTransferOfTerritoryAct1968

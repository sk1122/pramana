import IndiaLaw.Corpus.R.RajasthanAndMadhyaPradeshTransferOfTerritoriesAct1959

namespace IndiaLaw.Corpus.R.RajasthanAndMadhyaPradeshTransferOfTerritoriesAct1959
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "2", "(d)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "3", "(3)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "7", "(2)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "7", "(3)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "10", "(a)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "12", ""⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "11", ""⟩, "section 11"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "14", "(2)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "16", ""⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "11", ""⟩, "section 11"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "17", "(2)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "2", ""⟩, "sections 2"⟩,
  ⟨⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "17", "(2)"⟩, ⟨"rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RajasthanAndMadhyaPradeshTransferOfTerritoriesAct1959

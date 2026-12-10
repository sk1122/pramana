import IndiaLaw.Corpus.R.CentralLawsExtensionToArunachalPradeshAct1993

namespace IndiaLaw.Corpus.R.CentralLawsExtensionToArunachalPradeshAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-laws-extension-to-arunachal-pradesh-act-1993", "5", "(2)(a)"⟩, ⟨"central-laws-extension-to-arunachal-pradesh-act-1993", "4", ""⟩, "section 4"⟩,
  ⟨⟨"central-laws-extension-to-arunachal-pradesh-act-1993", "5", "(3)"⟩, ⟨"central-laws-extension-to-arunachal-pradesh-act-1993", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralLawsExtensionToArunachalPradeshAct1993

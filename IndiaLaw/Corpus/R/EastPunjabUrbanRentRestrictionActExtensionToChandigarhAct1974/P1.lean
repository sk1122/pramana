import IndiaLaw.Corpus.R.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974

namespace IndiaLaw.Corpus.R.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"east-punjab-urban-rent-restriction-act-extension-to-chandigarh-act-1974", "4", "(2)"⟩, ⟨"east-punjab-urban-rent-restriction-act-extension-to-chandigarh-act-1974", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974

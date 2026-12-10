import IndiaLaw.Corpus.R.CessAndOtherTaxesOnMineralsValidationAct1992

namespace IndiaLaw.Corpus.R.CessAndOtherTaxesOnMineralsValidationAct1992
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"cess-and-other-taxes-on-minerals-validation-act-1992", "2", "(3)"⟩, ⟨"cess-and-other-taxes-on-minerals-validation-act-1992", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"cess-and-other-taxes-on-minerals-validation-act-1992", "3", "(2)"⟩, ⟨"cess-and-other-taxes-on-minerals-validation-act-1992", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CessAndOtherTaxesOnMineralsValidationAct1992

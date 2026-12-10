import IndiaLaw.Corpus.R.ProvisionalCollectionOfTaxesAct2023

namespace IndiaLaw.Corpus.R.ProvisionalCollectionOfTaxesAct2023
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"provisional-collection-of-taxes-act-2023", "2", ""⟩, ⟨"provisional-collection-of-taxes-act-2023", "3", ""⟩, "section 3"⟩,
  ⟨⟨"provisional-collection-of-taxes-act-2023", "4", "(2)(b)"⟩, ⟨"provisional-collection-of-taxes-act-2023", "4", "(2)(a)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"provisional-collection-of-taxes-act-2023", "4", "(2)(b)"⟩, ⟨"provisional-collection-of-taxes-act-2023", "4", "(2)(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"provisional-collection-of-taxes-act-2023", "5", "(2)"⟩, ⟨"provisional-collection-of-taxes-act-2023", "4", "(2)(b)"⟩, "clause (b) or clause (c) of sub-section (2) of section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProvisionalCollectionOfTaxesAct2023

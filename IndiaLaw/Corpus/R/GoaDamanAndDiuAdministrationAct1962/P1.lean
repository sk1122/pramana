import IndiaLaw.Corpus.R.GoaDamanAndDiuAdministrationAct1962

namespace IndiaLaw.Corpus.R.GoaDamanAndDiuAdministrationAct1962
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"goa-daman-and-diu-administration-act-1962", "3", "(2)(a)"⟩, ⟨"goa-daman-and-diu-administration-act-1962", "4", ""⟩, "section 4"⟩,
  ⟨⟨"goa-daman-and-diu-administration-act-1962", "3", "(2)(a)"⟩, ⟨"goa-daman-and-diu-administration-act-1962", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"goa-daman-and-diu-administration-act-1962", "3", "(3)"⟩, ⟨"goa-daman-and-diu-administration-act-1962", "4", ""⟩, "section 4"⟩,
  ⟨⟨"goa-daman-and-diu-administration-act-1962", "10", "(2)"⟩, ⟨"goa-daman-and-diu-administration-act-1962", "10", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.GoaDamanAndDiuAdministrationAct1962

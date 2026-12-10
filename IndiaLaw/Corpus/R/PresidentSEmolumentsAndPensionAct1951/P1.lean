import IndiaLaw.Corpus.R.PresidentSEmolumentsAndPensionAct1951

namespace IndiaLaw.Corpus.R.PresidentSEmolumentsAndPensionAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"president-s-emoluments-and-pension-act-1951", "6", "(2)"⟩, ⟨"president-s-emoluments-and-pension-act-1951", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PresidentSEmolumentsAndPensionAct1951

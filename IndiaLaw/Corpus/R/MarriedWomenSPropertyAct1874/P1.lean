import IndiaLaw.Corpus.R.MarriedWomenSPropertyAct1874

namespace IndiaLaw.Corpus.R.MarriedWomenSPropertyAct1874
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"married-women-s-property-act-1874", "6", "(2)"⟩, ⟨"married-women-s-property-act-1874", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MarriedWomenSPropertyAct1874

import IndiaLaw.Corpus.R.IndianReserveForcesAct1888

namespace IndiaLaw.Corpus.R.IndianReserveForcesAct1888
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-reserve-forces-act-1888", "4", "(2)"⟩, ⟨"indian-reserve-forces-act-1888", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-reserve-forces-act-1888", "5", ""⟩, ⟨"indian-reserve-forces-act-1888", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-reserve-forces-act-1888", "7", "(2)"⟩, ⟨"indian-reserve-forces-act-1888", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-reserve-forces-act-1888", "7", "(4)"⟩, ⟨"indian-reserve-forces-act-1888", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianReserveForcesAct1888

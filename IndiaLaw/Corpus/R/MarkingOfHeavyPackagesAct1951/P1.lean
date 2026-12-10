import IndiaLaw.Corpus.R.MarkingOfHeavyPackagesAct1951

namespace IndiaLaw.Corpus.R.MarkingOfHeavyPackagesAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"marking-of-heavy-packages-act-1951", "5", ""⟩, ⟨"marking-of-heavy-packages-act-1951", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"marking-of-heavy-packages-act-1951", "5", "(b)"⟩, ⟨"marking-of-heavy-packages-act-1951", "3", ""⟩, "section 3"⟩,
  ⟨⟨"marking-of-heavy-packages-act-1951", "6", "(1)(a)"⟩, ⟨"marking-of-heavy-packages-act-1951", "3", ""⟩, "section 3"⟩,
  ⟨⟨"marking-of-heavy-packages-act-1951", "6", "(1)(a)"⟩, ⟨"marking-of-heavy-packages-act-1951", "5", "(b)"⟩, "clause (b) of section 5"⟩,
  ⟨⟨"marking-of-heavy-packages-act-1951", "7", "(2)"⟩, ⟨"marking-of-heavy-packages-act-1951", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MarkingOfHeavyPackagesAct1951

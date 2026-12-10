import IndiaLaw.Corpus.R.NorthEasternCouncilAct1971

namespace IndiaLaw.Corpus.R.NorthEasternCouncilAct1971
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"north-eastern-council-act-1971", "2", "(a)"⟩, ⟨"north-eastern-council-act-1971", "3", ""⟩, "section 3"⟩,
  ⟨⟨"north-eastern-council-act-1971", "3", "(2)"⟩, ⟨"north-eastern-council-act-1971", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NorthEasternCouncilAct1971

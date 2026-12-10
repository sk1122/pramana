import IndiaLaw.Corpus.R.UnionTerritoriesLawsAct1950

namespace IndiaLaw.Corpus.R.UnionTerritoriesLawsAct1950
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"union-territories-laws-act-1950", "3", "(2)"⟩, ⟨"union-territories-laws-act-1950", "3", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"union-territories-laws-act-1950", "3", "(2)"⟩, ⟨"union-territories-laws-act-1950", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"union-territories-laws-act-1950", "3", "(3)"⟩, ⟨"union-territories-laws-act-1950", "4", ""⟩, "section 4"⟩,
  ⟨⟨"union-territories-laws-act-1950", "4", "(a)"⟩, ⟨"union-territories-laws-act-1950", "2", ""⟩, "section 2"⟩,
  ⟨⟨"union-territories-laws-act-1950", "4", "(a)"⟩, ⟨"union-territories-laws-act-1950", "3", ""⟩, "section 3"⟩,
  ⟨⟨"union-territories-laws-act-1950", "4", "(a)"⟩, ⟨"union-territories-laws-act-1950", "1", ""⟩, "section 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UnionTerritoriesLawsAct1950

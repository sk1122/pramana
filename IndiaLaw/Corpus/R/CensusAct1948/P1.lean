import IndiaLaw.Corpus.R.CensusAct1948

namespace IndiaLaw.Corpus.R.CensusAct1948
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"census-act-1948", "4", "(4)"⟩, ⟨"census-act-1948", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"census-act-1948", "8", "(3)"⟩, ⟨"census-act-1948", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"census-act-1948", "8", "(2)"⟩, ⟨"census-act-1948", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"census-act-1948", "8", "(3)"⟩, ⟨"census-act-1948", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"census-act-1948", "9", "(2)"⟩, ⟨"census-act-1948", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"census-act-1948", "11", "(1)(a)"⟩, ⟨"census-act-1948", "8", ""⟩, "section 8"⟩,
  ⟨⟨"census-act-1948", "11", "(1)(a)"⟩, ⟨"census-act-1948", "9", ""⟩, "section 9"⟩,
  ⟨⟨"census-act-1948", "11", "(1)(a)"⟩, ⟨"census-act-1948", "10", ""⟩, "section 10"⟩,
  ⟨⟨"census-act-1948", "11", "(2)"⟩, ⟨"census-act-1948", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"census-act-1948", "12", "(a)(i)"⟩, ⟨"census-act-1948", "12", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"census-act-1948", "13", ""⟩, ⟨"census-act-1948", "12", ""⟩, "section 12"⟩,
  ⟨⟨"census-act-1948", "13A", "(1)"⟩, ⟨"census-act-1948", "11", "(1)"⟩, "sub-section (1) of section 11"⟩,
  ⟨⟨"census-act-1948", "13A", "(2)"⟩, ⟨"census-act-1948", "11", "(1)"⟩, "sub-section (1) of section 11"⟩,
  ⟨⟨"census-act-1948", "15", ""⟩, ⟨"census-act-1948", "10", ""⟩, "section 10"⟩,
  ⟨⟨"census-act-1948", "17", ""⟩, ⟨"census-act-1948", "15", ""⟩, "section 15"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CensusAct1948

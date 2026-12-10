import IndiaLaw.Corpus.R.DowryProhibitionAct1961

namespace IndiaLaw.Corpus.R.DowryProhibitionAct1961
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dowry-prohibition-act-1961", "2", "(a)"⟩, ⟨"dowry-prohibition-act-1961", "2", ""⟩, "section 2, 3 and 4 of the Dowry Prohibition Act, 1961"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "2", "(a)"⟩, ⟨"dowry-prohibition-act-1961", "3", ""⟩, "section 2, 3 and 4 of the Dowry Prohibition Act, 1961"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "2", "(a)"⟩, ⟨"dowry-prohibition-act-1961", "4", ""⟩, "section 2, 3 and 4 of the Dowry Prohibition Act, 1961"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "3", "(2)"⟩, ⟨"dowry-prohibition-act-1961", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "4A", "(a)"⟩, ⟨"dowry-prohibition-act-1961", "4A", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(2)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(2)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(3)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(3A)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(3A)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(1)"⟩, "sub-section (1) or sub-section (3)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(3A)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(3)"⟩, "sub-section (1) or sub-section (3)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(4)"⟩, ⟨"dowry-prohibition-act-1961", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(4)"⟩, ⟨"dowry-prohibition-act-1961", "4", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(4)"⟩, ⟨"dowry-prohibition-act-1961", "6", ""⟩, "section 6"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "6", "(4)"⟩, ⟨"dowry-prohibition-act-1961", "6", "(2)"⟩, "sub-section (2) of section 6"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "8B", "(4)"⟩, ⟨"dowry-prohibition-act-1961", "8B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "9", "(2)(a)"⟩, ⟨"dowry-prohibition-act-1961", "2", ""⟩, "section (2) of section 3"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "10", "(2)(a)"⟩, ⟨"dowry-prohibition-act-1961", "8B", "(2)"⟩, "sub-section (2) of section 8B"⟩,
  ⟨⟨"dowry-prohibition-act-1961", "10", "(2)(b)"⟩, ⟨"dowry-prohibition-act-1961", "8B", "(3)"⟩, "sub-section (3) of section 8B"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DowryProhibitionAct1961

import IndiaLaw.Corpus.R.CoOperativeSocietiesAct1912

namespace IndiaLaw.Corpus.R.CoOperativeSocietiesAct1912
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"co-operative-societies-act-1912", "8", "(2)(a)"⟩, ⟨"co-operative-societies-act-1912", "6", ""⟩, "section 6"⟩,
  ⟨⟨"co-operative-societies-act-1912", "8", "(2)(a)"⟩, ⟨"co-operative-societies-act-1912", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"co-operative-societies-act-1912", "17", "(2)"⟩, ⟨"co-operative-societies-act-1912", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"co-operative-societies-act-1912", "21", ""⟩, ⟨"co-operative-societies-act-1912", "20", ""⟩, "section 20"⟩,
  ⟨⟨"co-operative-societies-act-1912", "28", "(1)"⟩, ⟨"co-operative-societies-act-1912", "28", "(1)"⟩, "sub-section (1) of that section"⟩,
  ⟨⟨"co-operative-societies-act-1912", "28", "(1)(a)"⟩, ⟨"co-operative-societies-act-1912", "1", ""⟩, "section (1) of section 28"⟩,
  ⟨⟨"co-operative-societies-act-1912", "28", "(1)(a)"⟩, ⟨"co-operative-societies-act-1912", "2", ""⟩, "section (2) of section 28"⟩,
  ⟨⟨"co-operative-societies-act-1912", "31", ""⟩, ⟨"co-operative-societies-act-1912", "29", ""⟩, "sections 29 and 30"⟩,
  ⟨⟨"co-operative-societies-act-1912", "31", ""⟩, ⟨"co-operative-societies-act-1912", "30", ""⟩, "sections 29 and 30"⟩,
  ⟨⟨"co-operative-societies-act-1912", "32", "(1)(a)"⟩, ⟨"indian-trusts-act-1882", "20", ""⟩, "section 20 of the Indian Trusts Act, 1882"⟩,
  ⟨⟨"co-operative-societies-act-1912", "34", ""⟩, ⟨"charitable-endowments-act-1890", "2", ""⟩, "section 2 of the Charitable Endowments Act, 1890"⟩,
  ⟨⟨"co-operative-societies-act-1912", "37", ""⟩, ⟨"co-operative-societies-act-1912", "35", ""⟩, "section 35"⟩,
  ⟨⟨"co-operative-societies-act-1912", "37", ""⟩, ⟨"co-operative-societies-act-1912", "36", ""⟩, "section 36"⟩,
  ⟨⟨"co-operative-societies-act-1912", "38", ""⟩, ⟨"co-operative-societies-act-1912", "37", ""⟩, "section 37"⟩,
  ⟨⟨"co-operative-societies-act-1912", "39", "(1)"⟩, ⟨"co-operative-societies-act-1912", "35", ""⟩, "section 35"⟩,
  ⟨⟨"co-operative-societies-act-1912", "39", "(1)"⟩, ⟨"co-operative-societies-act-1912", "36", ""⟩, "section 36"⟩,
  ⟨⟨"co-operative-societies-act-1912", "39", "(2)"⟩, ⟨"co-operative-societies-act-1912", "39", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"co-operative-societies-act-1912", "41", "(a)"⟩, ⟨"co-operative-societies-act-1912", "39", ""⟩, "section 39"⟩,
  ⟨⟨"co-operative-societies-act-1912", "41", "(b)"⟩, ⟨"co-operative-societies-act-1912", "40", ""⟩, "section 40"⟩,
  ⟨⟨"co-operative-societies-act-1912", "42", "(1)"⟩, ⟨"co-operative-societies-act-1912", "39", ""⟩, "section 39 or section 40"⟩,
  ⟨⟨"co-operative-societies-act-1912", "42", "(1)"⟩, ⟨"co-operative-societies-act-1912", "40", ""⟩, "section 39 or section 40"⟩,
  ⟨⟨"co-operative-societies-act-1912", "42", "(2)"⟩, ⟨"co-operative-societies-act-1912", "42", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"co-operative-societies-act-1912", "43", "(2)(a)"⟩, ⟨"co-operative-societies-act-1912", "5", ""⟩, "section 5"⟩,
  ⟨⟨"co-operative-societies-act-1912", "43", "(2)(s)"⟩, ⟨"co-operative-societies-act-1912", "39", ""⟩, "section 39"⟩,
  ⟨⟨"co-operative-societies-act-1912", "43", "(2)(s)"⟩, ⟨"co-operative-societies-act-1912", "42", ""⟩, "section 42"⟩,
  ⟨⟨"co-operative-societies-act-1912", "44", "(1)"⟩, ⟨"co-operative-societies-act-1912", "37", ""⟩, "section 37"⟩,
  ⟨⟨"co-operative-societies-act-1912", "44", "(2)"⟩, ⟨"co-operative-societies-act-1912", "44", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CoOperativeSocietiesAct1912

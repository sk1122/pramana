import IndiaLaw.Corpus.R.PublicDebtAct1944

namespace IndiaLaw.Corpus.R.PublicDebtAct1944
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"public-debt-act-1944", "2", "(2)(a)(i)"⟩, ⟨"public-debt-act-1944", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"public-debt-act-1944", "3", "(1)"⟩, ⟨"public-debt-act-1944", "5", ""⟩, "section 5"⟩,
  ⟨⟨"public-debt-act-1944", "5", "(2)"⟩, ⟨"public-debt-act-1944", "3", ""⟩, "section 3"⟩,
  ⟨⟨"public-debt-act-1944", "6", "(2)"⟩, ⟨"public-debt-act-1944", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"public-debt-act-1944", "7", ""⟩, ⟨"public-debt-act-1944", "9", ""⟩, "section 9"⟩,
  ⟨⟨"public-debt-act-1944", "9", ""⟩, ⟨"public-debt-act-1944", "7", ""⟩, "section 7"⟩,
  ⟨⟨"public-debt-act-1944", "9A", ""⟩, ⟨"public-debt-act-1944", "1A", ""⟩, "section 1A"⟩,
  ⟨⟨"public-debt-act-1944", "9A", ""⟩, ⟨"public-debt-act-1944", "9B", ""⟩, "sections 9B and 9C"⟩,
  ⟨⟨"public-debt-act-1944", "9A", ""⟩, ⟨"public-debt-act-1944", "9C", ""⟩, "sections 9B and 9C"⟩,
  ⟨⟨"public-debt-act-1944", "9A", ""⟩, ⟨"public-debt-act-1944", "7", ""⟩, "sections 7 and 9"⟩,
  ⟨⟨"public-debt-act-1944", "9A", ""⟩, ⟨"public-debt-act-1944", "9", ""⟩, "sections 7 and 9"⟩,
  ⟨⟨"public-debt-act-1944", "9B", "(2)"⟩, ⟨"public-debt-act-1944", "9B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"public-debt-act-1944", "9C", "(2)(a)"⟩, ⟨"public-debt-act-1944", "9B", "(4)"⟩, "sub-section (4) of section 9B"⟩,
  ⟨⟨"public-debt-act-1944", "9C", "(5)"⟩, ⟨"public-debt-act-1944", "9B", ""⟩, "section 9B"⟩,
  ⟨⟨"public-debt-act-1944", "11", "(3)"⟩, ⟨"public-debt-act-1944", "19", ""⟩, "section 19"⟩,
  ⟨⟨"public-debt-act-1944", "12", "(4)"⟩, ⟨"public-debt-act-1944", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"public-debt-act-1944", "15", ""⟩, ⟨"public-debt-act-1944", "11", ""⟩, "section 11"⟩,
  ⟨⟨"public-debt-act-1944", "16", "(1)"⟩, ⟨"public-debt-act-1944", "16", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"public-debt-act-1944", "27", "(2)"⟩, ⟨"public-debt-act-1944", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"public-debt-act-1944", "28", "(2)(l)"⟩, ⟨"public-debt-act-1944", "1", ""⟩, "section (1) of section 16"⟩,
  ⟨⟨"public-debt-act-1944", "28", "(2)(m)"⟩, ⟨"public-debt-act-1944", "25", ""⟩, "section 25"⟩,
  ⟨⟨"public-debt-act-1944", "28", "(2)(o)"⟩, ⟨"public-debt-act-1944", "7", ""⟩, "section 7"⟩,
  ⟨⟨"public-debt-act-1944", "28", "(2)(p)"⟩, ⟨"public-debt-act-1944", "9B", ""⟩, "section 9B"⟩,
  ⟨⟨"public-debt-act-1944", "28", "(2)(q)"⟩, ⟨"public-debt-act-1944", "9B", "(4)"⟩, "sub-section (4) of section 9B"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PublicDebtAct1944

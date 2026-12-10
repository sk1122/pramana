import IndiaLaw.Corpus.R.DelhiUrbanArtCommissionAct1973

namespace IndiaLaw.Corpus.R.DelhiUrbanArtCommissionAct1973
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delhi-urban-art-commission-act-1973", "2", "(c)"⟩, ⟨"delhi-urban-art-commission-act-1973", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "5", "(4)"⟩, ⟨"delhi-urban-art-commission-act-1973", "5", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "8", "(2)"⟩, ⟨"delhi-urban-art-commission-act-1973", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "11", "(2)"⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "11", "(2)(c)"⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(2)(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "11", "(2)(c)"⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(2)(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "11", "(3)"⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(1)"⟩, "sub-section (1) and sub-section (2)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "11", "(3)"⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(2)"⟩, "sub-section (1) and sub-section (2)"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "12", ""⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(1)"⟩, "sub-section (1) of section 11"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "12", ""⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(2)"⟩, "sub-section (2) of that section"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "13", ""⟩, ⟨"delhi-urban-art-commission-act-1973", "12", ""⟩, "section 12"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "14", ""⟩, ⟨"delhi-urban-art-commission-act-1973", "12", ""⟩, "section 12"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "26", "(2)(c)"⟩, ⟨"delhi-urban-art-commission-act-1973", "11", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 11"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "27", "(1)(b)"⟩, ⟨"delhi-urban-art-commission-act-1973", "8", ""⟩, "section 8"⟩,
  ⟨⟨"delhi-urban-art-commission-act-1973", "27", "(1)(c)"⟩, ⟨"delhi-urban-art-commission-act-1973", "9", "(3)"⟩, "sub-section (3) of section 9"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiUrbanArtCommissionAct1973

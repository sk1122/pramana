import IndiaLaw.Corpus.R.DelhiHighCourtAct1966

namespace IndiaLaw.Corpus.R.DelhiHighCourtAct1966
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delhi-high-court-act-1966", "1", "(2)"⟩, ⟨"delhi-high-court-act-1966", "17", ""⟩, "Section 17"⟩,
  ⟨⟨"delhi-high-court-act-1966", "2", "(a)"⟩, ⟨"delhi-high-court-act-1966", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delhi-high-court-act-1966", "3", "(3)"⟩, ⟨"delhi-high-court-act-1966", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "4", "(1)(a)"⟩, ⟨"delhi-high-court-act-1966", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "4", "(1)(e)(i)"⟩, ⟨"delhi-high-court-act-1966", "4", "(1)"⟩, "clause (1) thereof"⟩,
  ⟨⟨"delhi-high-court-act-1966", "4", "(1)(e)(ii)"⟩, ⟨"delhi-high-court-act-1966", "4", "(2)"⟩, "clause (2) thereof"⟩,
  ⟨⟨"delhi-high-court-act-1966", "10", "(1)"⟩, ⟨"delhi-high-court-act-1966", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"delhi-high-court-act-1966", "10", "(2)"⟩, ⟨"delhi-high-court-act-1966", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "12", "(3)"⟩, ⟨"delhi-high-court-act-1966", "12", "(1)"⟩, "sub-sections (1)and (2)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "12", "(3)"⟩, ⟨"delhi-high-court-act-1966", "12", "(2)"⟩, "sub-sections (1)and (2)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "12", "(3)"⟩, ⟨"delhi-high-court-act-1966", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delhi-high-court-act-1966", "12", "(4)"⟩, ⟨"delhi-high-court-act-1966", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "12", "(4)"⟩, ⟨"delhi-high-court-act-1966", "12", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "13", ""⟩, ⟨"delhi-high-court-act-1966", "12", ""⟩, "section 12"⟩,
  ⟨⟨"delhi-high-court-act-1966", "14", ""⟩, ⟨"delhi-high-court-act-1966", "12", ""⟩, "sections 12 and 17"⟩,
  ⟨⟨"delhi-high-court-act-1966", "14", ""⟩, ⟨"delhi-high-court-act-1966", "17", ""⟩, "sections 12 and 17"⟩,
  ⟨⟨"delhi-high-court-act-1966", "15", ""⟩, ⟨"delhi-high-court-act-1966", "4", ""⟩, "section 4"⟩,
  ⟨⟨"delhi-high-court-act-1966", "16", ""⟩, ⟨"delhi-high-court-act-1966", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(5)"⟩, ⟨"delhi-high-court-act-1966", "17", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "6", ""⟩, "sections 6 to 11 and 13"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "7", ""⟩, "sections 6 to 11 and 13"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "8", ""⟩, "sections 6 to 11 and 13"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "9", ""⟩, "sections 6 to 11 and 13"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "10", ""⟩, "sections 6 to 11 and 13"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "11", ""⟩, "sections 6 to 11 and 13"⟩,
  ⟨⟨"delhi-high-court-act-1966", "17", "(6)"⟩, ⟨"delhi-high-court-act-1966", "13", ""⟩, "sections 6 to 11 and 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiHighCourtAct1966

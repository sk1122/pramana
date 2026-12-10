import IndiaLaw.Corpus.R.TextilesCommitteeAct1963

namespace IndiaLaw.Corpus.R.TextilesCommitteeAct1963
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"textiles-committee-act-1963", "2", "(a)"⟩, ⟨"textiles-committee-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"textiles-committee-act-1963", "2", "(ba)"⟩, ⟨"textiles-committee-act-1963", "7", ""⟩, "section 7"⟩,
  ⟨⟨"textiles-committee-act-1963", "4", "(2)"⟩, ⟨"textiles-committee-act-1963", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "4", "(2)(g)"⟩, ⟨"textiles-committee-act-1963", "4", "(2)(f)"⟩, "clause (f)"⟩,
  ⟨⟨"textiles-committee-act-1963", "5C", "(2)"⟩, ⟨"textiles-committee-act-1963", "5C", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "7", "(1)(a)"⟩, ⟨"textiles-committee-act-1963", "24", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 24"⟩,
  ⟨⟨"textiles-committee-act-1963", "7", "(1)(aa)"⟩, ⟨"textiles-committee-act-1963", "5F", ""⟩, "section 5F"⟩,
  ⟨⟨"textiles-committee-act-1963", "7", "(1)(b)"⟩, ⟨"textiles-committee-act-1963", "6", ""⟩, "section 6"⟩,
  ⟨⟨"textiles-committee-act-1963", "8", "(2)"⟩, ⟨"textiles-committee-act-1963", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "10", ""⟩, ⟨"textiles-committee-act-1963", "5", ""⟩, "section 5"⟩,
  ⟨⟨"textiles-committee-act-1963", "11", "(3)"⟩, ⟨"textiles-committee-act-1963", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "12", "(2)"⟩, ⟨"textiles-committee-act-1963", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "17", "(2)"⟩, ⟨"textiles-committee-act-1963", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "17", "(3)"⟩, ⟨"textiles-committee-act-1963", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "17A", "(2)"⟩, ⟨"textiles-committee-act-1963", "17A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "17A", "(5)"⟩, ⟨"textiles-committee-act-1963", "17A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"textiles-committee-act-1963", "17A", "(6)"⟩, ⟨"textiles-committee-act-1963", "17A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "17A", "(6)"⟩, ⟨"textiles-committee-act-1963", "17A", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"textiles-committee-act-1963", "18", "(2)"⟩, ⟨"textiles-committee-act-1963", "18", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "22", "(2)(da)"⟩, ⟨"textiles-committee-act-1963", "5A", ""⟩, "section 5A"⟩,
  ⟨⟨"textiles-committee-act-1963", "22", "(2)(db)"⟩, ⟨"textiles-committee-act-1963", "5B", ""⟩, "section 5B"⟩,
  ⟨⟨"textiles-committee-act-1963", "22", "(2)(dc)"⟩, ⟨"textiles-committee-act-1963", "5B", ""⟩, "section 5B"⟩,
  ⟨⟨"textiles-committee-act-1963", "22", "(2)(e)"⟩, ⟨"textiles-committee-act-1963", "12", ""⟩, "section 12"⟩,
  ⟨⟨"textiles-committee-act-1963", "22", "(2)(ea)"⟩, ⟨"textiles-committee-act-1963", "17A", "(1)"⟩, "sub-section (1) of section 17A"⟩,
  ⟨⟨"textiles-committee-act-1963", "22", "(2)(eb)"⟩, ⟨"textiles-committee-act-1963", "17A", "(2)"⟩, "sub-section (2) of section 17A"⟩,
  ⟨⟨"textiles-committee-act-1963", "23", "(3)"⟩, ⟨"textiles-committee-act-1963", "23", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"textiles-committee-act-1963", "24", "(1)"⟩, ⟨"textiles-committee-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"textiles-committee-act-1963", "24", "(2)(a)"⟩, ⟨"textiles-committee-act-1963", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TextilesCommitteeAct1963

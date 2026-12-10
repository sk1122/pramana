import IndiaLaw.Corpus.R.ExplosivesAct1884

namespace IndiaLaw.Corpus.R.ExplosivesAct1884
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"explosives-act-1884", "5", "(2)(ee)"⟩, ⟨"explosives-act-1884", "6F", ""⟩, "section 6F"⟩,
  ⟨⟨"explosives-act-1884", "5A", ""⟩, ⟨"explosives-act-1884", "5", ""⟩, "section 5"⟩,
  ⟨⟨"explosives-act-1884", "6A", "(a)"⟩, ⟨"explosives-act-1884", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"explosives-act-1884", "6A", "(b)(i)"⟩, ⟨"explosives-act-1884", "6A", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"explosives-act-1884", "6B", "(1)"⟩, ⟨"explosives-act-1884", "5", ""⟩, "section 5"⟩,
  ⟨⟨"explosives-act-1884", "6C", "(1)"⟩, ⟨"explosives-act-1884", "6B", ""⟩, "section 6B"⟩,
  ⟨⟨"explosives-act-1884", "6D", ""⟩, ⟨"explosives-act-1884", "6B", ""⟩, "section 6B"⟩,
  ⟨⟨"explosives-act-1884", "6E", "(3)(a)"⟩, ⟨"explosives-act-1884", "6E", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"explosives-act-1884", "6E", "(4)"⟩, ⟨"explosives-act-1884", "6E", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"explosives-act-1884", "6E", "(4)"⟩, ⟨"explosives-act-1884", "6E", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"explosives-act-1884", "6E", "(7)"⟩, ⟨"explosives-act-1884", "6E", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"explosives-act-1884", "7", "(1)"⟩, ⟨"explosives-act-1884", "7", "(1)"⟩, "sub-section (1) thereof"⟩,
  ⟨⟨"explosives-act-1884", "9", "(2)"⟩, ⟨"explosives-act-1884", "7", ""⟩, "section 7"⟩,
  ⟨⟨"explosives-act-1884", "9A", "(1)"⟩, ⟨"explosives-act-1884", "9", ""⟩, "section 9"⟩,
  ⟨⟨"explosives-act-1884", "9A", "(2)"⟩, ⟨"explosives-act-1884", "9", ""⟩, "section 9"⟩,
  ⟨⟨"explosives-act-1884", "9A", "(4)"⟩, ⟨"explosives-act-1884", "7", ""⟩, "section 7"⟩,
  ⟨⟨"explosives-act-1884", "9B", "(1)"⟩, ⟨"explosives-act-1884", "5", ""⟩, "section 5"⟩,
  ⟨⟨"explosives-act-1884", "9B", "(2)"⟩, ⟨"explosives-act-1884", "6", ""⟩, "section 6"⟩,
  ⟨⟨"explosives-act-1884", "9B", "(3)(a)"⟩, ⟨"explosives-act-1884", "6A", "(a)"⟩, "clause (a) of section 6A"⟩,
  ⟨⟨"explosives-act-1884", "9B", "(3)(a)"⟩, ⟨"explosives-act-1884", "6A", "(b)"⟩, "clause (b) of that section"⟩,
  ⟨⟨"explosives-act-1884", "9C", "(2)"⟩, ⟨"explosives-act-1884", "9C", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"explosives-act-1884", "14", "(1)"⟩, ⟨"explosives-act-1884", "9", ""⟩, "sections 8,9 and 9A"⟩,
  ⟨⟨"explosives-act-1884", "14", "(1)"⟩, ⟨"explosives-act-1884", "9A", ""⟩, "sections 8,9 and 9A"⟩,
  ⟨⟨"explosives-act-1884", "17A", ""⟩, ⟨"explosives-act-1884", "5", ""⟩, "sections 5, 6, 6A, 14 and 17"⟩,
  ⟨⟨"explosives-act-1884", "17A", ""⟩, ⟨"explosives-act-1884", "6", ""⟩, "sections 5, 6, 6A, 14 and 17"⟩,
  ⟨⟨"explosives-act-1884", "17A", ""⟩, ⟨"explosives-act-1884", "6A", ""⟩, "sections 5, 6, 6A, 14 and 17"⟩,
  ⟨⟨"explosives-act-1884", "17A", ""⟩, ⟨"explosives-act-1884", "14", ""⟩, "sections 5, 6, 6A, 14 and 17"⟩,
  ⟨⟨"explosives-act-1884", "17A", ""⟩, ⟨"explosives-act-1884", "17", ""⟩, "sections 5, 6, 6A, 14 and 17"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ExplosivesAct1884

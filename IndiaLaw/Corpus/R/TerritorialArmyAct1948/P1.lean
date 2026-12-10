import IndiaLaw.Corpus.R.TerritorialArmyAct1948

namespace IndiaLaw.Corpus.R.TerritorialArmyAct1948
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"territorial-army-act-1948", "2", "(b)"⟩, ⟨"territorial-army-act-1948", "5", ""⟩, "section 5"⟩,
  ⟨⟨"territorial-army-act-1948", "6A", "(1)"⟩, ⟨"territorial-army-act-1948", "6", ""⟩, "section 6"⟩,
  ⟨⟨"territorial-army-act-1948", "6A", "(2)"⟩, ⟨"territorial-army-act-1948", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "6A", "(3)"⟩, ⟨"territorial-army-act-1948", "6A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"territorial-army-act-1948", "6A", "(4)"⟩, ⟨"territorial-army-act-1948", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "6A", "(5)"⟩, ⟨"territorial-army-act-1948", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "7", "(2)"⟩, ⟨"territorial-army-act-1948", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "7A", "(1)"⟩, ⟨"territorial-army-act-1948", "7", ""⟩, "section 7"⟩,
  ⟨⟨"territorial-army-act-1948", "7A", "(2)"⟩, ⟨"territorial-army-act-1948", "7A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "7A", "(4)"⟩, ⟨"territorial-army-act-1948", "7A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "7A", "(4)"⟩, ⟨"territorial-army-act-1948", "7", ""⟩, "section 7"⟩,
  ⟨⟨"territorial-army-act-1948", "7B", ""⟩, ⟨"territorial-army-act-1948", "7", ""⟩, "section 7"⟩,
  ⟨⟨"territorial-army-act-1948", "9", "(2)"⟩, ⟨"territorial-army-act-1948", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"territorial-army-act-1948", "10A", "(a)"⟩, ⟨"territorial-army-act-1948", "6A", "(4)"⟩, "sub-section (4) or sub-section (5) of section 6A"⟩,
  ⟨⟨"territorial-army-act-1948", "10A", "(a)"⟩, ⟨"territorial-army-act-1948", "6A", "(5)"⟩, "sub-section (4) or sub-section (5) of section 6A"⟩,
  ⟨⟨"territorial-army-act-1948", "10A", "(a)"⟩, ⟨"territorial-army-act-1948", "6A", "(2)"⟩, "sub-section (2) of that section"⟩,
  ⟨⟨"territorial-army-act-1948", "14", "(2)(a)"⟩, ⟨"territorial-army-act-1948", "6A", "(4)"⟩, "sub-section (4) of section 6A"⟩,
  ⟨⟨"territorial-army-act-1948", "14", "(2)(dd)"⟩, ⟨"territorial-army-act-1948", "7A", "(1)"⟩, "sub-section (1) of section 7A"⟩,
  ⟨⟨"territorial-army-act-1948", "14", "(2)(ddd)"⟩, ⟨"territorial-army-act-1948", "7B", ""⟩, "section 7B"⟩,
  ⟨⟨"territorial-army-act-1948", "14", "(2)(e)"⟩, ⟨"territorial-army-act-1948", "8", ""⟩, "section 8"⟩,
  ⟨⟨"territorial-army-act-1948", "14", "(2)(g)"⟩, ⟨"territorial-army-act-1948", "12", ""⟩, "section 12"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TerritorialArmyAct1948

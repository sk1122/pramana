import IndiaLaw.Corpus.R.PoisonsAct1919

namespace IndiaLaw.Corpus.R.PoisonsAct1919
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"poisons-act-1919", "6", "(2)"⟩, ⟨"poisons-act-1919", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"poisons-act-1919", "8", "(1)(a)"⟩, ⟨"poisons-act-1919", "2", ""⟩, "section 2, or 2 3 4 5"⟩,
  ⟨⟨"poisons-act-1919", "8", "(1)(a)"⟩, ⟨"poisons-act-1919", "3", ""⟩, "section 2, or 2 3 4 5"⟩,
  ⟨⟨"poisons-act-1919", "8", "(1)(a)"⟩, ⟨"poisons-act-1919", "5", ""⟩, "section 2, or 2 3 4 5"⟩,
  ⟨⟨"poisons-act-1919", "9", "(1)"⟩, ⟨"poisons-act-1919", "3", ""⟩, "section 3"⟩,
  ⟨⟨"poisons-act-1919", "9", "(2)"⟩, ⟨"poisons-act-1919", "3", ""⟩, "section 3"⟩,
  ⟨⟨"poisons-act-1919", "9", "(3)(a)"⟩, ⟨"poisons-act-1919", "9", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PoisonsAct1919

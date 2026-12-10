import IndiaLaw.Corpus.R.ReciprocityAct1943

namespace IndiaLaw.Corpus.R.ReciprocityAct1943
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"reciprocity-act-1943", "6", ""⟩, ⟨"reciprocity-act-1943", "3", ""⟩, "section 3"⟩,
  ⟨⟨"reciprocity-act-1943", "7", "(2)(a)"⟩, ⟨"reciprocity-act-1943", "3", ""⟩, "section 3"⟩,
  ⟨⟨"reciprocity-act-1943", "7", "(2)(c)"⟩, ⟨"reciprocity-act-1943", "3", ""⟩, "section 3"⟩,
  ⟨⟨"reciprocity-act-1943", "7", "(2)(d)"⟩, ⟨"reciprocity-act-1943", "7", "(2)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"reciprocity-act-1943", "7", "(2)(e)"⟩, ⟨"reciprocity-act-1943", "7", "(2)(c)"⟩, "clause (c)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ReciprocityAct1943

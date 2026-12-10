import IndiaLaw.Corpus.R.GenevaConventionsAct1960

namespace IndiaLaw.Corpus.R.GenevaConventionsAct1960
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"geneva-conventions-act-1960", "3", "(2)"⟩, ⟨"geneva-conventions-act-1960", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "8", "(3)(a)"⟩, ⟨"geneva-conventions-act-1960", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "9", "(1)(a)"⟩, ⟨"geneva-conventions-act-1960", "3", ""⟩, "section 3"⟩,
  ⟨⟨"geneva-conventions-act-1960", "9", "(3)"⟩, ⟨"geneva-conventions-act-1960", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "9", "(4)"⟩, ⟨"geneva-conventions-act-1960", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "10", "(3)"⟩, ⟨"geneva-conventions-act-1960", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "10", "(4)"⟩, ⟨"geneva-conventions-act-1960", "1", ""⟩, "sections (1), (2) and (3)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "10", "(4)"⟩, ⟨"geneva-conventions-act-1960", "2", ""⟩, "sections (1), (2) and (3)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "10", "(4)"⟩, ⟨"geneva-conventions-act-1960", "3", ""⟩, "sections (1), (2) and (3)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "13", ""⟩, ⟨"geneva-conventions-act-1960", "12", ""⟩, "section 12"⟩,
  ⟨⟨"geneva-conventions-act-1960", "14", "(2)"⟩, ⟨"geneva-conventions-act-1960", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"geneva-conventions-act-1960", "15", ""⟩, ⟨"geneva-conventions-act-1960", "12", "(b)"⟩, "clause (b) or clause (c) of section 12"⟩,
  ⟨⟨"geneva-conventions-act-1960", "15", ""⟩, ⟨"geneva-conventions-act-1960", "12", "(c)"⟩, "clause (b) or clause (c) of section 12"⟩,
  ⟨⟨"geneva-conventions-act-1960", "16", ""⟩, ⟨"geneva-conventions-act-1960", "12", ""⟩, "section 12"⟩,
  ⟨⟨"geneva-conventions-act-1960", "20", "(2)"⟩, ⟨"geneva-conventions-act-1960", "2", ""⟩, "section 2"⟩,
  ⟨⟨"geneva-conventions-act-1960", "20", "(5)(a)"⟩, ⟨"geneva-conventions-act-1960", "2", ""⟩, "section 2"⟩,
  ⟨⟨"geneva-conventions-act-1960", "20", "(3)(a)"⟩, ⟨"geneva-conventions-act-1960", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.GenevaConventionsAct1960

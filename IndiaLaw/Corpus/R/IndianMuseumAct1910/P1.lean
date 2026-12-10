import IndiaLaw.Corpus.R.IndianMuseumAct1910

namespace IndiaLaw.Corpus.R.IndianMuseumAct1910
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-museum-act-1910", "2", "(1)(h)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(b)"⟩, "clauses (b), (c)"⟩,
  ⟨⟨"indian-museum-act-1910", "2", "(1)(h)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(c)"⟩, "clauses (b), (c)"⟩,
  ⟨⟨"indian-museum-act-1910", "4", "(a)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(a)"⟩, "clauses (a) to (e) of sub-section (1) of section 2"⟩,
  ⟨⟨"indian-museum-act-1910", "4", "(a)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(b)"⟩, "clauses (a) to (e) of sub-section (1) of section 2"⟩,
  ⟨⟨"indian-museum-act-1910", "4", "(a)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(c)"⟩, "clauses (a) to (e) of sub-section (1) of section 2"⟩,
  ⟨⟨"indian-museum-act-1910", "4", "(a)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(d)"⟩, "clauses (a) to (e) of sub-section (1) of section 2"⟩,
  ⟨⟨"indian-museum-act-1910", "4", "(a)"⟩, ⟨"indian-museum-act-1910", "2", "(1)(e)"⟩, "clauses (a) to (e) of sub-section (1) of section 2"⟩,
  ⟨⟨"indian-museum-act-1910", "8", "(1)"⟩, ⟨"indian-museum-act-1910", "2", ""⟩, "section 2"⟩,
  ⟨⟨"indian-museum-act-1910", "9", "(1)"⟩, ⟨"indian-museum-act-1910", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-museum-act-1910", "11", "(1)"⟩, ⟨"indian-museum-act-1910", "6", ""⟩, "section 6"⟩,
  ⟨⟨"indian-museum-act-1910", "11", "(1)"⟩, ⟨"indian-museum-act-1910", "7", ""⟩, "sections 7 and 16"⟩,
  ⟨⟨"indian-museum-act-1910", "11", "(1)"⟩, ⟨"indian-museum-act-1910", "16", ""⟩, "sections 7 and 16"⟩,
  ⟨⟨"indian-museum-act-1910", "12", ""⟩, ⟨"indian-museum-act-1910", "7", ""⟩, "section 7"⟩,
  ⟨⟨"indian-museum-act-1910", "15A", "(2)(c)"⟩, ⟨"indian-museum-act-1910", "14", ""⟩, "section 14"⟩,
  ⟨⟨"indian-museum-act-1910", "16", "(a)"⟩, ⟨"indian-museum-act-1910", "11", ""⟩, "section 11"⟩,
  ⟨⟨"indian-museum-act-1910", "16", "(a)"⟩, ⟨"indian-museum-act-1910", "14", ""⟩, "section 14"⟩,
  ⟨⟨"indian-museum-act-1910", "16", "(a)"⟩, ⟨"indian-museum-act-1910", "6", ""⟩, "sections 6 and 15"⟩,
  ⟨⟨"indian-museum-act-1910", "16", "(a)"⟩, ⟨"indian-museum-act-1910", "15", ""⟩, "sections 6 and 15"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianMuseumAct1910

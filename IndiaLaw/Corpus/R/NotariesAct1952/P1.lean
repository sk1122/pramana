import IndiaLaw.Corpus.R.NotariesAct1952

namespace IndiaLaw.Corpus.R.NotariesAct1952
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"notaries-act-1952", "2", "(f)"⟩, ⟨"notaries-act-1952", "4", ""⟩, "section 4"⟩,
  ⟨⟨"notaries-act-1952", "5", "(1)(a)"⟩, ⟨"notaries-act-1952", "4", ""⟩, "section 4"⟩,
  ⟨⟨"notaries-act-1952", "8", "(2)"⟩, ⟨"notaries-act-1952", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"notaries-act-1952", "9", "(1)"⟩, ⟨"notaries-act-1952", "5", ""⟩, "section 5"⟩,
  ⟨⟨"notaries-act-1952", "9", "(2)"⟩, ⟨"notaries-act-1952", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"notaries-act-1952", "9", "(2)"⟩, ⟨"notaries-act-1952", "2", "(d)"⟩, "clause (d) of section 2"⟩,
  ⟨⟨"notaries-act-1952", "10", ""⟩, ⟨"notaries-act-1952", "4", ""⟩, "section 4"⟩,
  ⟨⟨"notaries-act-1952", "12", "(a)"⟩, ⟨"notaries-act-1952", "9", ""⟩, "section 9"⟩,
  ⟨⟨"notaries-act-1952", "15", "(2)(h)"⟩, ⟨"notaries-act-1952", "8", ""⟩, "section 8"⟩,
  ⟨⟨"notaries-act-1952", "15", "(3)"⟩, ⟨"negotiable-instruments-act-1881", "138", ""⟩, "Section 138 of the Negotiable Instruments Act, 1881"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NotariesAct1952

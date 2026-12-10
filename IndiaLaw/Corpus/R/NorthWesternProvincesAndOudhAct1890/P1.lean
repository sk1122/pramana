import IndiaLaw.Corpus.R.NorthWesternProvincesAndOudhAct1890

namespace IndiaLaw.Corpus.R.NorthWesternProvincesAndOudhAct1890
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"north-western-provinces-and-oudh-act-1890", "9", "(3)"⟩, ⟨"north-western-provinces-and-oudh-act-1890", "20", ""⟩, "sections 20 to 22"⟩,
  ⟨⟨"north-western-provinces-and-oudh-act-1890", "9", "(3)"⟩, ⟨"north-western-provinces-and-oudh-act-1890", "21", ""⟩, "sections 20 to 22"⟩,
  ⟨⟨"north-western-provinces-and-oudh-act-1890", "9", "(3)"⟩, ⟨"north-western-provinces-and-oudh-act-1890", "22", ""⟩, "sections 20 to 22"⟩,
  ⟨⟨"north-western-provinces-and-oudh-act-1890", "9", "(4)"⟩, ⟨"north-western-provinces-and-oudh-act-1890", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"north-western-provinces-and-oudh-act-1890", "9", "(5)"⟩, ⟨"north-western-provinces-and-oudh-act-1890", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"north-western-provinces-and-oudh-act-1890", "63", "(2)"⟩, ⟨"north-western-provinces-and-oudh-act-1890", "63", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NorthWesternProvincesAndOudhAct1890

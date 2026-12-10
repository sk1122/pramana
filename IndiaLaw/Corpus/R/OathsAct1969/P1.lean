import IndiaLaw.Corpus.R.OathsAct1969

namespace IndiaLaw.Corpus.R.OathsAct1969
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"oaths-act-1969", "3", "(1)"⟩, ⟨"oaths-act-1969", "6", "(2)"⟩, "sub-section (2) of section 6"⟩,
  ⟨⟨"oaths-act-1969", "3", "(2)"⟩, ⟨"oaths-act-1969", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"oaths-act-1969", "4", "(1)(b)"⟩, ⟨"oaths-act-1969", "5", ""⟩, "section 5"⟩,
  ⟨⟨"oaths-act-1969", "6", "(1)"⟩, ⟨"oaths-act-1969", "4", ""⟩, "section 4"⟩,
  ⟨⟨"oaths-act-1969", "9", "(2)"⟩, ⟨"oaths-act-1969", "6", ""⟩, "section 6"⟩,
  ⟨⟨"oaths-act-1969", "9", "(2)"⟩, ⟨"oaths-act-1969", "7", ""⟩, "Section 7"⟩,
  ⟨⟨"oaths-act-1969", "9", "(2)"⟩, ⟨"oaths-act-1969", "2", ""⟩, "Section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OathsAct1969

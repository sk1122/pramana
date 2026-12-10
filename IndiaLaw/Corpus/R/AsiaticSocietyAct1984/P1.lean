import IndiaLaw.Corpus.R.AsiaticSocietyAct1984

namespace IndiaLaw.Corpus.R.AsiaticSocietyAct1984
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"asiatic-society-act-1984", "9", "(2)"⟩, ⟨"asiatic-society-act-1984", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"asiatic-society-act-1984", "9", "(2)"⟩, ⟨"asiatic-society-act-1984", "8", ""⟩, "section 8"⟩,
  ⟨⟨"asiatic-society-act-1984", "9", "(3)"⟩, ⟨"asiatic-society-act-1984", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"asiatic-society-act-1984", "9", "(4)"⟩, ⟨"asiatic-society-act-1984", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"asiatic-society-act-1984", "10", "(3)"⟩, ⟨"asiatic-society-act-1984", "10", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"asiatic-society-act-1984", "10", "(5)"⟩, ⟨"asiatic-society-act-1984", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"asiatic-society-act-1984", "10", "(6)"⟩, ⟨"asiatic-society-act-1984", "10", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"asiatic-society-act-1984", "11", ""⟩, ⟨"asiatic-society-act-1984", "8", ""⟩, "section 8"⟩,
  ⟨⟨"asiatic-society-act-1984", "11", ""⟩, ⟨"asiatic-society-act-1984", "9", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"asiatic-society-act-1984", "11", ""⟩, ⟨"asiatic-society-act-1984", "10", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"asiatic-society-act-1984", "13", "(1)(i)"⟩, ⟨"asiatic-society-act-1984", "10", "(6)"⟩, "sub-section (6) of section 10"⟩,
  ⟨⟨"asiatic-society-act-1984", "13", "(1)(i)"⟩, ⟨"asiatic-society-act-1984", "12", ""⟩, "section 12"⟩,
  ⟨⟨"asiatic-society-act-1984", "13", "(1)(i)"⟩, ⟨"asiatic-society-act-1984", "13", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"asiatic-society-act-1984", "13", "(2)"⟩, ⟨"asiatic-society-act-1984", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"asiatic-society-act-1984", "13", "(3)"⟩, ⟨"asiatic-society-act-1984", "13", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"asiatic-society-act-1984", "13", "(3)(a)(ii)"⟩, ⟨"asiatic-society-act-1984", "13", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"asiatic-society-act-1984", "15", "(2)(i)"⟩, ⟨"asiatic-society-act-1984", "8", "(3)"⟩, "sub-section (3) of section 8"⟩,
  ⟨⟨"asiatic-society-act-1984", "15", "(2)(ii)"⟩, ⟨"asiatic-society-act-1984", "8", "(4)"⟩, "sub-section (4) of section 8"⟩,
  ⟨⟨"asiatic-society-act-1984", "15", "(2)(iii)"⟩, ⟨"asiatic-society-act-1984", "9", "(4)"⟩, "sub-section (4) of section 9"⟩,
  ⟨⟨"asiatic-society-act-1984", "15", "(2)(iv)"⟩, ⟨"asiatic-society-act-1984", "10", "(2)"⟩, "sub-section (2) of section 10"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AsiaticSocietyAct1984

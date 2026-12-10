import IndiaLaw.Corpus.R.CoirIndustryAct1953

namespace IndiaLaw.Corpus.R.CoirIndustryAct1953
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"coir-industry-act-1953", "3", "(a)"⟩, ⟨"coir-industry-act-1953", "4", ""⟩, "section 4"⟩,
  ⟨⟨"coir-industry-act-1953", "3", "(b)"⟩, ⟨"coir-industry-act-1953", "13", ""⟩, "section 13"⟩,
  ⟨⟨"coir-industry-act-1953", "3", "(g)"⟩, ⟨"coir-industry-act-1953", "15", ""⟩, "section 15"⟩,
  ⟨⟨"coir-industry-act-1953", "4", "(4)"⟩, ⟨"coir-industry-act-1953", "4", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"coir-industry-act-1953", "10", "(2)"⟩, ⟨"coir-industry-act-1953", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coir-industry-act-1953", "11", "(2)"⟩, ⟨"coir-industry-act-1953", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coir-industry-act-1953", "13", "(2)"⟩, ⟨"coir-industry-act-1953", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coir-industry-act-1953", "14", ""⟩, ⟨"coir-industry-act-1953", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"coir-industry-act-1953", "15", "(1)(c)"⟩, ⟨"coir-industry-act-1953", "14A", ""⟩, "section 14A"⟩,
  ⟨⟨"coir-industry-act-1953", "15", "(2)"⟩, ⟨"coir-industry-act-1953", "10", ""⟩, "section 10"⟩,
  ⟨⟨"coir-industry-act-1953", "25", "(2)"⟩, ⟨"coir-industry-act-1953", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coir-industry-act-1953", "26", "(2)(a)"⟩, ⟨"coir-industry-act-1953", "4", "(3)"⟩, "sub-section (3) of section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CoirIndustryAct1953

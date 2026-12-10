import IndiaLaw.Corpus.R.SpecificReliefAct1963

namespace IndiaLaw.Corpus.R.SpecificReliefAct1963
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"specific-relief-act-1963", "2", "(c)"⟩, ⟨"indian-trusts-act-1882", "3", ""⟩, "section 3 of the Indian Trusts Act, 1882"⟩,
  ⟨⟨"specific-relief-act-1963", "8", "(d)"⟩, ⟨"specific-relief-act-1963", "8", "(b)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"specific-relief-act-1963", "8", "(d)"⟩, ⟨"specific-relief-act-1963", "8", "(c)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"specific-relief-act-1963", "10", ""⟩, ⟨"specific-relief-act-1963", "11", "(2)"⟩, "sub-section (2) of section 11"⟩,
  ⟨⟨"specific-relief-act-1963", "10", ""⟩, ⟨"specific-relief-act-1963", "14", ""⟩, "section 14 and section 16"⟩,
  ⟨⟨"specific-relief-act-1963", "10", ""⟩, ⟨"specific-relief-act-1963", "16", ""⟩, "section 14 and section 16"⟩,
  ⟨⟨"specific-relief-act-1963", "12", "(3)(a)(i)"⟩, ⟨"specific-relief-act-1963", "12", "(3)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"specific-relief-act-1963", "13", "(2)"⟩, ⟨"specific-relief-act-1963", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "14", "(a)"⟩, ⟨"specific-relief-act-1963", "20", ""⟩, "section 20"⟩,
  ⟨⟨"specific-relief-act-1963", "16", "(a)"⟩, ⟨"specific-relief-act-1963", "20", ""⟩, "section 20"⟩,
  ⟨⟨"specific-relief-act-1963", "17", "(2)"⟩, ⟨"specific-relief-act-1963", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "20", "(2)"⟩, ⟨"specific-relief-act-1963", "20", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "20", "(3)"⟩, ⟨"specific-relief-act-1963", "20", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "20A", "(1)"⟩, ⟨"specific-relief-act-1963", "20B", ""⟩, "section 20B"⟩,
  ⟨⟨"specific-relief-act-1963", "20A", "(1)"⟩, ⟨"specific-relief-act-1963", "41", "(ha)"⟩, "clause (ha) of section 41"⟩,
  ⟨⟨"specific-relief-act-1963", "22", "(2)"⟩, ⟨"specific-relief-act-1963", "22", "(1)(a)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "22", "(3)"⟩, ⟨"specific-relief-act-1963", "21", ""⟩, "section 21"⟩,
  ⟨⟨"specific-relief-act-1963", "26", "(2)"⟩, ⟨"specific-relief-act-1963", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "27", "(2)"⟩, ⟨"specific-relief-act-1963", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "28", "(2)"⟩, ⟨"specific-relief-act-1963", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "28", "(3)"⟩, ⟨"specific-relief-act-1963", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "40", "(1)"⟩, ⟨"specific-relief-act-1963", "38", ""⟩, "section 38"⟩,
  ⟨⟨"specific-relief-act-1963", "40", "(1)"⟩, ⟨"specific-relief-act-1963", "39", ""⟩, "section 39"⟩,
  ⟨⟨"specific-relief-act-1963", "42", ""⟩, ⟨"specific-relief-act-1963", "41", "(e)"⟩, "clause (e) of section 41"⟩,
  ⟨⟨"specific-relief-act-1963", "42", ""⟩, ⟨"specific-relief-act-1963", "20A", ""⟩, "sections 20A and 41"⟩,
  ⟨⟨"specific-relief-act-1963", "42", ""⟩, ⟨"specific-relief-act-1963", "41", ""⟩, "sections 20A and 41"⟩,
  ⟨⟨"specific-relief-act-1963", "42", "(ii)"⟩, ⟨"specific-relief-act-1963", "42", ""⟩, "section 42"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SpecificReliefAct1963

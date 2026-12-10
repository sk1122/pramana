import IndiaLaw.Corpus.R.PublicRecordsAct1993

namespace IndiaLaw.Corpus.R.PublicRecordsAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"public-records-act-1993", "2", "(a)"⟩, ⟨"public-records-act-1993", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"public-records-act-1993", "2", "(g)"⟩, ⟨"public-records-act-1993", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"public-records-act-1993", "3", "(2)"⟩, ⟨"public-records-act-1993", "2", "(f)(i)"⟩, "sub-clauses (i) and (ii) of clause (f) of section 2"⟩,
  ⟨⟨"public-records-act-1993", "3", "(2)"⟩, ⟨"public-records-act-1993", "2", "(f)(ii)"⟩, "sub-clauses (i) and (ii) of clause (f) of section 2"⟩,
  ⟨⟨"public-records-act-1993", "6", "(1)(d)"⟩, ⟨"public-records-act-1993", "8", "(1)"⟩, "sub-section (1) of section 8"⟩,
  ⟨⟨"public-records-act-1993", "6", "(2)"⟩, ⟨"public-records-act-1993", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"public-records-act-1993", "9", ""⟩, ⟨"public-records-act-1993", "4", ""⟩, "section 4 or section 8"⟩,
  ⟨⟨"public-records-act-1993", "9", ""⟩, ⟨"public-records-act-1993", "8", ""⟩, "section 4 or section 8"⟩,
  ⟨⟨"public-records-act-1993", "11", "(2)"⟩, ⟨"public-records-act-1993", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(b)"⟩, ⟨"public-records-act-1993", "6", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 6"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(c)"⟩, ⟨"public-records-act-1993", "6", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 6"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(d)"⟩, ⟨"public-records-act-1993", "6", "(1)(k)"⟩, "clause (k) of sub-section (1) of section 6"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(e)"⟩, ⟨"public-records-act-1993", "8", "(1)"⟩, "sub-section (1) of section 8"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(f)"⟩, ⟨"public-records-act-1993", "11", "(2)"⟩, "sub-section (2) of section 11"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(g)"⟩, ⟨"public-records-act-1993", "12", "(1)"⟩, "sub-section (1) of section 12"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(h)"⟩, ⟨"public-records-act-1993", "12", "(2)"⟩, "sub-section (2) of section 12"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(i)"⟩, ⟨"public-records-act-1993", "13", "(3)"⟩, "sub-section (3) of section 13"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(j)"⟩, ⟨"public-records-act-1993", "14", "(d)"⟩, "clause (d) of section 14"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PublicRecordsAct1993

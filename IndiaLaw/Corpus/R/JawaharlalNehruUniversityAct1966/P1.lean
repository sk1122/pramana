import IndiaLaw.Corpus.R.JawaharlalNehruUniversityAct1966

namespace IndiaLaw.Corpus.R.JawaharlalNehruUniversityAct1966
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"jawaharlal-nehru-university-act-1966", "2", "(2)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "2", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "3", "(6)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "3", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "3", "(7)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "3", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "12", "(2)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "12", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "23", "(2)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "23", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "26", "(8)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "26", "(7)"⟩, "clause (7)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "29", "(2)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "29", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "30", "(4)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "30", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "30", "(4)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "30", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "31", "(2)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "31", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "31", "(3)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "31", "(1)(c)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "31", "(3)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "31", "(1)(d)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"jawaharlal-nehru-university-act-1966", "36", "(3)"⟩, ⟨"jawaharlal-nehru-university-act-1966", "36", "(2)"⟩, "clause (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JawaharlalNehruUniversityAct1966

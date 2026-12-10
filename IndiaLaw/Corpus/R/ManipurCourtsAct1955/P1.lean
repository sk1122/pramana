import IndiaLaw.Corpus.R.ManipurCourtsAct1955

namespace IndiaLaw.Corpus.R.ManipurCourtsAct1955
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"manipur-courts-act-1955", "19", "(1)"⟩, ⟨"manipur-courts-act-1955", "19", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"manipur-courts-act-1955", "31", ""⟩, ⟨"manipur-courts-act-1955", "27", ""⟩, "section 27 and section 28"⟩,
  ⟨⟨"manipur-courts-act-1955", "31", ""⟩, ⟨"manipur-courts-act-1955", "28", ""⟩, "section 27 and section 28"⟩,
  ⟨⟨"manipur-courts-act-1955", "34", "(ii)"⟩, ⟨"manipur-courts-act-1955", "34", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"manipur-courts-act-1955", "34", "(ii)"⟩, ⟨"manipur-courts-act-1955", "34", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"manipur-courts-act-1955", "35", "(1)"⟩, ⟨"manipur-courts-act-1955", "34", ""⟩, "section 34"⟩,
  ⟨⟨"manipur-courts-act-1955", "35", "(2)"⟩, ⟨"manipur-courts-act-1955", "35", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"manipur-courts-act-1955", "37", ""⟩, ⟨"manipur-courts-act-1955", "36", ""⟩, "section 36"⟩,
  ⟨⟨"manipur-courts-act-1955", "39", "(2)"⟩, ⟨"manipur-courts-act-1955", "39", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"manipur-courts-act-1955", "39", "(2)"⟩, ⟨"manipur-courts-act-1955", "26", ""⟩, "section 26"⟩,
  ⟨⟨"manipur-courts-act-1955", "39", "(3)"⟩, ⟨"manipur-courts-act-1955", "39", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"manipur-courts-act-1955", "40", "(g)"⟩, ⟨"manipur-courts-act-1955", "40", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"manipur-courts-act-1955", "41", "(3)"⟩, ⟨"manipur-courts-act-1955", "41", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"manipur-courts-act-1955", "41", "(3)"⟩, ⟨"manipur-courts-act-1955", "41", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"manipur-courts-act-1955", "42", "(2)"⟩, ⟨"manipur-courts-act-1955", "42", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"manipur-courts-act-1955", "44", "(3)"⟩, ⟨"manipur-courts-act-1955", "44", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"manipur-courts-act-1955", "44", "(3)"⟩, ⟨"manipur-courts-act-1955", "44", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"manipur-courts-act-1955", "46", ""⟩, ⟨"manipur-courts-act-1955", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ManipurCourtsAct1955

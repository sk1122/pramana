import IndiaLaw.Corpus.R.ContemptOfCourtsAct1971

namespace IndiaLaw.Corpus.R.ContemptOfCourtsAct1971
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"contempt-of-courts-act-1971", "3", "(2)"⟩, ⟨"contempt-of-courts-act-1971", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "3", "(3)"⟩, ⟨"contempt-of-courts-act-1971", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "4", ""⟩, ⟨"contempt-of-courts-act-1971", "7", ""⟩, "section 7"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "7", "(2)"⟩, ⟨"contempt-of-courts-act-1971", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "12", "(2)"⟩, ⟨"contempt-of-courts-act-1971", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "12", "(5)"⟩, ⟨"contempt-of-courts-act-1971", "12", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "12", "(5)"⟩, ⟨"contempt-of-courts-act-1971", "12", "(5)"⟩, "sub-sections (4) and (5)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "14", "(2)"⟩, ⟨"contempt-of-courts-act-1971", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "14", "(3)"⟩, ⟨"contempt-of-courts-act-1971", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "14", "(3)"⟩, ⟨"contempt-of-courts-act-1971", "14", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "15", "(1)"⟩, ⟨"contempt-of-courts-act-1971", "14", ""⟩, "section 14"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "17", "(3)"⟩, ⟨"contempt-of-courts-act-1971", "15", ""⟩, "section 15"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "17", "(4)"⟩, ⟨"contempt-of-courts-act-1971", "17", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "17", "(5)"⟩, ⟨"contempt-of-courts-act-1971", "15", ""⟩, "section 15"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "18", "(1)"⟩, ⟨"contempt-of-courts-act-1971", "15", ""⟩, "section 15"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "18", "(2)"⟩, ⟨"contempt-of-courts-act-1971", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "19", "(3)"⟩, ⟨"contempt-of-courts-act-1971", "19", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"contempt-of-courts-act-1971", "19", "(4)"⟩, ⟨"contempt-of-courts-act-1971", "19", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ContemptOfCourtsAct1971

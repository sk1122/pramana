import IndiaLaw.Corpus.R.ProvincialSmallCauseCourtsAct1887

namespace IndiaLaw.Corpus.R.ProvincialSmallCauseCourtsAct1887
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"provincial-small-cause-courts-act-1887", "3", "(a)"⟩, ⟨"provincial-small-cause-courts-act-1887", "13", ""⟩, "section 13"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "11", "(2)"⟩, ⟨"provincial-small-cause-courts-act-1887", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "11", "(3)"⟩, ⟨"provincial-small-cause-courts-act-1887", "11", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)"⟩, ⟨"provincial-small-cause-courts-act-1887", "5", ""⟩, "section (5)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", ""⟩, "section 15 of the Provincial Small Cause Courts Act, 1887"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)(a)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)(a)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", ""⟩, "section 15 of the Provincial Small Cause Courts Act, 1887"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)(b)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)(b)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", ""⟩, "section 15 of the Provincial Small Cause Courts Act, 1887"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)(b)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", "(2)"⟩, "sub-section (2) and (3)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "15", "(3)"⟩, ⟨"provincial-small-cause-courts-act-1887", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "17", "(2)"⟩, ⟨"provincial-small-cause-courts-act-1887", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "18", "(1)"⟩, ⟨"provincial-small-cause-courts-act-1887", "12", ""⟩, "section 12"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "20", "(2)"⟩, ⟨"provincial-small-cause-courts-act-1887", "20", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "21", "(2)"⟩, ⟨"provincial-small-cause-courts-act-1887", "21", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "21", "(3)"⟩, ⟨"provincial-small-cause-courts-act-1887", "21", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "23", "(2)"⟩, ⟨"provincial-small-cause-courts-act-1887", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "25", ""⟩, ⟨"provincial-small-cause-courts-act-1887", "25", ""⟩, "section 25"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "32", "(2)"⟩, ⟨"provincial-small-cause-courts-act-1887", "32", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "37", ""⟩, ⟨"provincial-small-cause-courts-act-1887", "15", ""⟩, "section 15"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProvincialSmallCauseCourtsAct1887

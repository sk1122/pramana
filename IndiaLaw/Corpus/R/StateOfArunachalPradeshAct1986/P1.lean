import IndiaLaw.Corpus.R.StateOfArunachalPradeshAct1986

namespace IndiaLaw.Corpus.R.StateOfArunachalPradeshAct1986
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "9", ""⟩, ⟨"state-of-arunachal-pradesh-act-1986", "8", ""⟩, "section 8"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "11", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "11", "(3)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "11", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "14", "(1)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "10", ""⟩, "section 10"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "14", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "14", "(2)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "9", ""⟩, "section 9"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "14", "(2)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "11", ""⟩, "section 11"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "14", "(3)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "14", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "14", "(5)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "11", ""⟩, "section 11"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "15", "(1)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "14", ""⟩, "section 14"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "15", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "11", ""⟩, "section 11"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "19", "(1)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "3", ""⟩, "section 3"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "19", "(1)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "19", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "19", "(1)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "19", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "24", "(3)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "24", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "24", "(3)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "26", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "27", ""⟩, ⟨"state-of-arunachal-pradesh-act-1986", "26", ""⟩, "section 26"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "28", ""⟩, ⟨"state-of-arunachal-pradesh-act-1986", "26", ""⟩, "section 26"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "30", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "31", "(2)(a)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "31", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "36", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "35", ""⟩, "section 35"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "37", "(1)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "36", ""⟩, "section 36"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "37", "(2)"⟩, ⟨"state-of-arunachal-pradesh-act-1986", "36", ""⟩, "section 36"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "47", ""⟩, ⟨"state-of-arunachal-pradesh-act-1986", "46", ""⟩, "section 46"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.StateOfArunachalPradeshAct1986

import IndiaLaw.Corpus.R.CharitableAndReligiousTrustsAct1920

namespace IndiaLaw.Corpus.R.CharitableAndReligiousTrustsAct1920
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"charitable-and-religious-trusts-act-1920", "5", "(1)"⟩, ⟨"charitable-and-religious-trusts-act-1920", "3", ""⟩, "section 3"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "5", "(5)"⟩, ⟨"charitable-and-religious-trusts-act-1920", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "5", "(5)"⟩, ⟨"charitable-and-religious-trusts-act-1920", "5", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "6", ""⟩, ⟨"charitable-and-religious-trusts-act-1920", "5", "(5)"⟩, "sub-section (5) of section 5"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "7", "(2)"⟩, ⟨"charitable-and-religious-trusts-act-1920", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "7", "(3)"⟩, ⟨"charitable-and-religious-trusts-act-1920", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "7", "(4)"⟩, ⟨"charitable-and-religious-trusts-act-1920", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"charitable-and-religious-trusts-act-1920", "10", "(1)"⟩, ⟨"religious-endowments-act-1863", "14", ""⟩, "section 14 of the Religious Endowments Act, 1863"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CharitableAndReligiousTrustsAct1920

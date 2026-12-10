import IndiaLaw.Corpus.R.UttaranchalAlterationOfNameAct2006

namespace IndiaLaw.Corpus.R.UttaranchalAlterationOfNameAct2006
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"uttaranchal-alteration-of-name-act-2006", "2", "(a)"⟩, ⟨"uttaranchal-alteration-of-name-act-2006", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"uttaranchal-alteration-of-name-act-2006", "6", "(1)"⟩, ⟨"uttaranchal-alteration-of-name-act-2006", "3", ""⟩, "section 3"⟩,
  ⟨⟨"uttaranchal-alteration-of-name-act-2006", "6", "(2)"⟩, ⟨"uttaranchal-alteration-of-name-act-2006", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"uttaranchal-alteration-of-name-act-2006", "7", ""⟩, ⟨"uttaranchal-alteration-of-name-act-2006", "6", ""⟩, "section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UttaranchalAlterationOfNameAct2006

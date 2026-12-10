import IndiaLaw.Corpus.R.OrissaAlterationOfNameAct2011

namespace IndiaLaw.Corpus.R.OrissaAlterationOfNameAct2011
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"orissa-alteration-of-name-act-2011", "2", "(a)"⟩, ⟨"orissa-alteration-of-name-act-2011", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"orissa-alteration-of-name-act-2011", "8", "(1)"⟩, ⟨"orissa-alteration-of-name-act-2011", "3", ""⟩, "section 3"⟩,
  ⟨⟨"orissa-alteration-of-name-act-2011", "8", "(2)"⟩, ⟨"orissa-alteration-of-name-act-2011", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"orissa-alteration-of-name-act-2011", "9", ""⟩, ⟨"orissa-alteration-of-name-act-2011", "8", ""⟩, "section 8"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OrissaAlterationOfNameAct2011

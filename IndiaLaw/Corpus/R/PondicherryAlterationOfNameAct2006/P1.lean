import IndiaLaw.Corpus.R.PondicherryAlterationOfNameAct2006

namespace IndiaLaw.Corpus.R.PondicherryAlterationOfNameAct2006
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "2", "(a)"⟩, ⟨"pondicherry-alteration-of-name-act-2006", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "7", ""⟩, ⟨"pondicherry-alteration-of-name-act-2006", "2", ""⟩, "section 2"⟩,
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "8", "(1)"⟩, ⟨"pondicherry-alteration-of-name-act-2006", "3", ""⟩, "section 3"⟩,
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "8", "(2)"⟩, ⟨"pondicherry-alteration-of-name-act-2006", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "9", ""⟩, ⟨"pondicherry-alteration-of-name-act-2006", "8", ""⟩, "section 8"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PondicherryAlterationOfNameAct2006

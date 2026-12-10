import IndiaLaw.Corpus.R.LandImprovementLoansAct1883

namespace IndiaLaw.Corpus.R.LandImprovementLoansAct1883
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"land-improvement-loans-act-1883", "1", "(2)"⟩, ⟨"land-improvement-loans-act-1883", "1", ""⟩, "section 1"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "1", "(2)"⟩, ⟨"land-improvement-loans-act-1883", "1", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "7", "(1)"⟩, ⟨"land-improvement-loans-act-1883", "10", ""⟩, "section 10"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "7", "(2)(e)"⟩, ⟨"land-improvement-loans-act-1883", "4", ""⟩, "section 4"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "7", "(2)(e)"⟩, ⟨"land-improvement-loans-act-1883", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "8", "(2)"⟩, ⟨"land-improvement-loans-act-1883", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "9", "(1)"⟩, ⟨"land-improvement-loans-act-1883", "10", ""⟩, "section 10"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "9", "(1)(d)"⟩, ⟨"land-improvement-loans-act-1883", "9", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "9", "(1)(d)"⟩, ⟨"land-improvement-loans-act-1883", "4", ""⟩, "section 4"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "9", "(2)"⟩, ⟨"land-improvement-loans-act-1883", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"land-improvement-loans-act-1883", "12", ""⟩, ⟨"land-improvement-loans-act-1883", "4", ""⟩, "sections 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LandImprovementLoansAct1883

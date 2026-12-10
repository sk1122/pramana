import IndiaLaw.Corpus.R.PrisonersAct1900

namespace IndiaLaw.Corpus.R.PrisonersAct1900
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"prisoners-act-1900", "13", "(1)"⟩, ⟨"prisoners-act-1900", "5", ""⟩, "section 5"⟩,
  ⟨⟨"prisoners-act-1900", "16", ""⟩, ⟨"prisoners-act-1900", "15", ""⟩, "section 15"⟩,
  ⟨⟨"prisoners-act-1900", "17", "(2)"⟩, ⟨"prisoners-act-1900", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prisoners-act-1900", "30", "(3)"⟩, ⟨"prisoners-act-1900", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prisoners-act-1900", "32", "(2)"⟩, ⟨"prisoners-act-1900", "32", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PrisonersAct1900

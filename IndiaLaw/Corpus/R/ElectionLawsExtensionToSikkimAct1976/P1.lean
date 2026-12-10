import IndiaLaw.Corpus.R.ElectionLawsExtensionToSikkimAct1976

namespace IndiaLaw.Corpus.R.ElectionLawsExtensionToSikkimAct1976
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"election-laws-extension-to-sikkim-act-1976", "3", "(2)"⟩, ⟨"election-laws-extension-to-sikkim-act-1976", "2", ""⟩, "section 2"⟩,
  ⟨⟨"election-laws-extension-to-sikkim-act-1976", "3", "(2)"⟩, ⟨"election-laws-extension-to-sikkim-act-1976", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"election-laws-extension-to-sikkim-act-1976", "3", "(3)(c)"⟩, ⟨"election-laws-extension-to-sikkim-act-1976", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"election-laws-extension-to-sikkim-act-1976", "3", "(3)(c)"⟩, ⟨"election-laws-extension-to-sikkim-act-1976", "3", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ElectionLawsExtensionToSikkimAct1976

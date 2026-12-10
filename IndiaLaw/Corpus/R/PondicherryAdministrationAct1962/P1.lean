import IndiaLaw.Corpus.R.PondicherryAdministrationAct1962

namespace IndiaLaw.Corpus.R.PondicherryAdministrationAct1962
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"pondicherry-administration-act-1962", "10", "(1)"⟩, ⟨"pondicherry-administration-act-1962", "9", ""⟩, "section 9"⟩,
  ⟨⟨"pondicherry-administration-act-1962", "13", "(2)"⟩, ⟨"pondicherry-administration-act-1962", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-administration-act-1962", "13", "(3)"⟩, ⟨"pondicherry-administration-act-1962", "13", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"pondicherry-administration-act-1962", "15", ""⟩, ⟨"pondicherry-administration-act-1962", "14", ""⟩, "section 14"⟩,
  ⟨⟨"pondicherry-administration-act-1962", "19", "(2)"⟩, ⟨"pondicherry-administration-act-1962", "19", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PondicherryAdministrationAct1962

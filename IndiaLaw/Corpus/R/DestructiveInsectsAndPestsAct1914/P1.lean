import IndiaLaw.Corpus.R.DestructiveInsectsAndPestsAct1914

namespace IndiaLaw.Corpus.R.DestructiveInsectsAndPestsAct1914
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"destructive-insects-and-pests-act-1914", "4", ""⟩, ⟨"destructive-insects-and-pests-act-1914", "3", ""⟩, "section 3"⟩,
  ⟨⟨"destructive-insects-and-pests-act-1914", "4B", ""⟩, ⟨"destructive-insects-and-pests-act-1914", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"destructive-insects-and-pests-act-1914", "4D", "(1)"⟩, ⟨"destructive-insects-and-pests-act-1914", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"destructive-insects-and-pests-act-1914", "5", "(1)"⟩, ⟨"destructive-insects-and-pests-act-1914", "3", ""⟩, "section 3"⟩,
  ⟨⟨"destructive-insects-and-pests-act-1914", "5", "(1)"⟩, ⟨"destructive-insects-and-pests-act-1914", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"destructive-insects-and-pests-act-1914", "5A", ""⟩, ⟨"destructive-insects-and-pests-act-1914", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"destructive-insects-and-pests-act-1914", "5A", ""⟩, ⟨"destructive-insects-and-pests-act-1914", "4B", ""⟩, "section 4B"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DestructiveInsectsAndPestsAct1914

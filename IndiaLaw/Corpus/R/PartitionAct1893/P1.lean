import IndiaLaw.Corpus.R.PartitionAct1893

namespace IndiaLaw.Corpus.R.PartitionAct1893
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"partition-act-1893", "3", "(2)"⟩, ⟨"partition-act-1893", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"partition-act-1893", "4", "(2)"⟩, ⟨"partition-act-1893", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"partition-act-1893", "4", "(2)"⟩, ⟨"partition-act-1893", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"partition-act-1893", "8", "(1)"⟩, ⟨"partition-act-1893", "2", ""⟩, "section 2"⟩,
  ⟨⟨"partition-act-1893", "9", "(b)"⟩, ⟨"partition-act-1893", "2", ""⟩, "section 2, 3 or 4"⟩,
  ⟨⟨"partition-act-1893", "9", "(b)"⟩, ⟨"partition-act-1893", "3", ""⟩, "section 2, 3 or 4"⟩,
  ⟨⟨"partition-act-1893", "9", "(b)"⟩, ⟨"partition-act-1893", "4", ""⟩, "section 2, 3 or 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PartitionAct1893

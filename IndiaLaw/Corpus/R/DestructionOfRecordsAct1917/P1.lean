import IndiaLaw.Corpus.R.DestructionOfRecordsAct1917

namespace IndiaLaw.Corpus.R.DestructionOfRecordsAct1917
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"destruction-of-records-act-1917", "1", ""⟩, ⟨"destruction-of-records-act-1917", "1", ""⟩, "section 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DestructionOfRecordsAct1917

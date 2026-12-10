import IndiaLaw.Corpus.R.InterStateCorporationsAct1957

namespace IndiaLaw.Corpus.R.InterStateCorporationsAct1957
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"inter-state-corporations-act-1957", "4", "(1)"⟩, ⟨"inter-state-corporations-act-1957", "3", ""⟩, "section 3"⟩,
  ⟨⟨"inter-state-corporations-act-1957", "4", "(2)"⟩, ⟨"inter-state-corporations-act-1957", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-corporations-act-1957", "5", ""⟩, ⟨"inter-state-corporations-act-1957", "2", ""⟩, "sections 2 and 5"⟩,
  ⟨⟨"inter-state-corporations-act-1957", "5", ""⟩, ⟨"inter-state-corporations-act-1957", "5", ""⟩, "sections 2 and 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.InterStateCorporationsAct1957

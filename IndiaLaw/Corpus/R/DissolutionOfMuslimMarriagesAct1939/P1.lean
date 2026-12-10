import IndiaLaw.Corpus.R.DissolutionOfMuslimMarriagesAct1939

namespace IndiaLaw.Corpus.R.DissolutionOfMuslimMarriagesAct1939
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dissolution-of-muslim-marriages-act-1939", "2", "(vii)"⟩, ⟨"dissolution-of-muslim-marriages-act-1939", "1", ""⟩, "section 1"⟩,
  ⟨⟨"dissolution-of-muslim-marriages-act-1939", "3", ""⟩, ⟨"dissolution-of-muslim-marriages-act-1939", "2", "(i)"⟩, "clause (i) of section 2"⟩,
  ⟨⟨"dissolution-of-muslim-marriages-act-1939", "4", ""⟩, ⟨"dissolution-of-muslim-marriages-act-1939", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DissolutionOfMuslimMarriagesAct1939

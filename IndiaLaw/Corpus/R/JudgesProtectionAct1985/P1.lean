import IndiaLaw.Corpus.R.JudgesProtectionAct1985

namespace IndiaLaw.Corpus.R.JudgesProtectionAct1985
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"judges-protection-act-1985", "2", "(a)"⟩, ⟨"judges-protection-act-1985", "2", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"judges-protection-act-1985", "3", "(1)"⟩, ⟨"judges-protection-act-1985", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"judges-protection-act-1985", "3", "(2)"⟩, ⟨"judges-protection-act-1985", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JudgesProtectionAct1985

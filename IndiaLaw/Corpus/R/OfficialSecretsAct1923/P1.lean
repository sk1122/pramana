import IndiaLaw.Corpus.R.OfficialSecretsAct1923

namespace IndiaLaw.Corpus.R.OfficialSecretsAct1923
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"official-secrets-act-1923", "4", "(1)"⟩, ⟨"official-secrets-act-1923", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-secrets-act-1923", "6", "(4)"⟩, ⟨"official-secrets-act-1923", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"official-secrets-act-1923", "8", "(1)"⟩, ⟨"official-secrets-act-1923", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-secrets-act-1923", "8", "(1)"⟩, ⟨"official-secrets-act-1923", "9", ""⟩, "section 9"⟩,
  ⟨⟨"official-secrets-act-1923", "10", "(1)"⟩, ⟨"official-secrets-act-1923", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-secrets-act-1923", "10", "(1)"⟩, ⟨"official-secrets-act-1923", "9", ""⟩, "section 9"⟩,
  ⟨⟨"official-secrets-act-1923", "11", "(3)"⟩, ⟨"official-secrets-act-1923", "11", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"official-secrets-act-1923", "12", ""⟩, ⟨"official-secrets-act-1923", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-secrets-act-1923", "12", ""⟩, ⟨"official-secrets-act-1923", "5", ""⟩, "section 5"⟩,
  ⟨⟨"official-secrets-act-1923", "12", ""⟩, ⟨"official-secrets-act-1923", "7", ""⟩, "section 7"⟩,
  ⟨⟨"official-secrets-act-1923", "12", ""⟩, ⟨"official-secrets-act-1923", "9", ""⟩, "section 9"⟩,
  ⟨⟨"official-secrets-act-1923", "13", "(3)"⟩, ⟨"official-secrets-act-1923", "12", ""⟩, "section 12"⟩,
  ⟨⟨"official-secrets-act-1923", "13", "(5)(a)"⟩, ⟨"official-secrets-act-1923", "5", ""⟩, "section 5"⟩,
  ⟨⟨"official-secrets-act-1923", "15", "(2)"⟩, ⟨"official-secrets-act-1923", "15", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OfficialSecretsAct1923

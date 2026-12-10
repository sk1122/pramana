import IndiaLaw.Corpus.R.DelhiUniversityAct1922

namespace IndiaLaw.Corpus.R.DelhiUniversityAct1922
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delhi-university-act-1922", "5", "(1)"⟩, ⟨"delhi-university-act-1922", "4", ""⟩, "section 4"⟩,
  ⟨⟨"delhi-university-act-1922", "5", "(1A)"⟩, ⟨"delhi-university-act-1922", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-university-act-1922", "31", "(2)"⟩, ⟨"delhi-university-act-1922", "31", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-university-act-1922", "32", "(3)"⟩, ⟨"delhi-university-act-1922", "32", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-university-act-1922", "38", "(2)"⟩, ⟨"delhi-university-act-1922", "38", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiUniversityAct1922

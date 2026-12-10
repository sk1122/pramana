import IndiaLaw.Corpus.R.PostOfficeAct2023

namespace IndiaLaw.Corpus.R.PostOfficeAct2023
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"post-office-act-2023", "3", "(2)(a)"⟩, ⟨"post-office-act-2023", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"post-office-act-2023", "7", "(2)"⟩, ⟨"post-office-act-2023", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"post-office-act-2023", "9", "(2)"⟩, ⟨"post-office-act-2023", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"post-office-act-2023", "16", "(2)"⟩, ⟨"post-office-act-2023", "16", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PostOfficeAct2023

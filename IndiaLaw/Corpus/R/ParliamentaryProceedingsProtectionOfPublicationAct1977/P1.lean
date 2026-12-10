import IndiaLaw.Corpus.R.ParliamentaryProceedingsProtectionOfPublicationAct1977

namespace IndiaLaw.Corpus.R.ParliamentaryProceedingsProtectionOfPublicationAct1977
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"parliamentary-proceedings-protection-of-publication-act-1977", "3", "(1)"⟩, ⟨"parliamentary-proceedings-protection-of-publication-act-1977", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"parliamentary-proceedings-protection-of-publication-act-1977", "3", "(2)"⟩, ⟨"parliamentary-proceedings-protection-of-publication-act-1977", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ParliamentaryProceedingsProtectionOfPublicationAct1977

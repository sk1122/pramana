import IndiaLaw.Corpus.R.PublicEmploymentRequirementAsToResidenceAct1957

namespace IndiaLaw.Corpus.R.PublicEmploymentRequirementAsToResidenceAct1957
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"public-employment-requirement-as-to-residence-act-1957", "3", "(2)(a)"⟩, ⟨"punjab-reorganisation-act-1966", "5", "(1)"⟩, "sub-section (1) of section 5 of the Punjab Reorganisation Act, 1966"⟩,
  ⟨⟨"public-employment-requirement-as-to-residence-act-1957", "5", ""⟩, ⟨"public-employment-requirement-as-to-residence-act-1957", "3", ""⟩, "Section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PublicEmploymentRequirementAsToResidenceAct1957

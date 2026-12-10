import IndiaLaw.Constitution.Index

/-! public-employment-requirement-as-to-residence-act-1957: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PublicEmploymentRequirementAsToResidenceAct1957
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"public-employment-requirement-as-to-residence-act-1957", "2", ""⟩, ⟨"coi", "35", "(b)"⟩, "clause (b) of article 35"⟩,
  ⟨⟨"public-employment-requirement-as-to-residence-act-1957", "5", ""⟩, ⟨"coi", "16", ""⟩, "article 16"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PublicEmploymentRequirementAsToResidenceAct1957

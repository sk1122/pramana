import IndiaLaw.Constitution.Index

/-! occupational-safety-health-and-working-conditions-code-2020: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.OccupationalSafetyHealthAndWorkingConditionsCode2020
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "92", "(2)/expl1(i)"⟩, ⟨"coi", "243", "(e)"⟩, "clause (e) of article 243"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "92", "(2)/expl1(ii)"⟩, ⟨"coi", "243", "(d)"⟩, "clause (d) of article 243"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.OccupationalSafetyHealthAndWorkingConditionsCode2020

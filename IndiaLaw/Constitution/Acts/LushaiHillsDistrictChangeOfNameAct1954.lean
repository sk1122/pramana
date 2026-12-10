import IndiaLaw.Constitution.Index

/-! lushai-hills-district-change-of-name-act-1954: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.LushaiHillsDistrictChangeOfNameAct1954
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"lushai-hills-district-change-of-name-act-1954", "3", ""⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.LushaiHillsDistrictChangeOfNameAct1954

import IndiaLaw.Constitution.Index

/-! special-criminal-courts-jurisdiction-act-1950: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.SpecialCriminalCourtsJurisdictionAct1950
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"special-criminal-courts-jurisdiction-act-1950", "3", ""⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.SpecialCriminalCourtsJurisdictionAct1950

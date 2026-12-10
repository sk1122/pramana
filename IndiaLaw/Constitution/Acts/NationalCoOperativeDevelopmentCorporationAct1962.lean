import IndiaLaw.Constitution.Index

/-! national-co-operative-development-corporation-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NationalCoOperativeDevelopmentCorporationAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"national-co-operative-development-corporation-act-1962", "2", "(e)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NationalCoOperativeDevelopmentCorporationAct1962

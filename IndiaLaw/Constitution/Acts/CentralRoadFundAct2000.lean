import IndiaLaw.Constitution.Index

/-! central-road-fund-act-2000: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CentralRoadFundAct2000
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"central-road-fund-act-2000", "10", "(iv)(vii)"⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CentralRoadFundAct2000

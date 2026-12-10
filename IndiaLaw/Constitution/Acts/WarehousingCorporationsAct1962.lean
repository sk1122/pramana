import IndiaLaw.Constitution.Index

/-! warehousing-corporations-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.WarehousingCorporationsAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"warehousing-corporations-act-1962", "2", "(e)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.WarehousingCorporationsAct1962

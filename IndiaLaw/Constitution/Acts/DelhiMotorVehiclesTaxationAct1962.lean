import IndiaLaw.Constitution.Index

/-! delhi-motor-vehicles-taxation-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.DelhiMotorVehiclesTaxationAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"delhi-motor-vehicles-taxation-act-1962", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.DelhiMotorVehiclesTaxationAct1962

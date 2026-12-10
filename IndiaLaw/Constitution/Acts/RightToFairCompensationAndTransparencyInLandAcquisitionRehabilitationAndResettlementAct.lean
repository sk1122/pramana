import IndiaLaw.Constitution.Index

/-! right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act", "11", "(2)"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act", "41", "(3)"⟩, ⟨"coi-sch", "5", ""⟩, "the Fifth Schedule"⟩,
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act", "42", "(2)"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act", "63", ""⟩, ⟨"coi", "227", ""⟩, "article 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct

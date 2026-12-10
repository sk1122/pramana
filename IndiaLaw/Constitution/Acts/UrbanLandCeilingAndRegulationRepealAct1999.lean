import IndiaLaw.Constitution.Index

/-! urban-land-ceiling-and-regulation-repeal-act-1999: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.UrbanLandCeilingAndRegulationRepealAct1999
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"urban-land-ceiling-and-regulation-repeal-act-1999", "1", "(2)"⟩, ⟨"coi", "252", "(2)"⟩, "clause (2) of article 252"⟩,
  ⟨⟨"urban-land-ceiling-and-regulation-repeal-act-1999", "1", "(3)"⟩, ⟨"coi", "252", "(2)"⟩, "clause (2) of article 252"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.UrbanLandCeilingAndRegulationRepealAct1999

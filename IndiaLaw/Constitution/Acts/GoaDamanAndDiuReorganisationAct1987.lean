import IndiaLaw.Constitution.Index

/-! goa-daman-and-diu-reorganisation-act-1987: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.GoaDamanAndDiuReorganisationAct1987
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "6", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩,
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "34", ""⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "67", "/expl1"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.GoaDamanAndDiuReorganisationAct1987

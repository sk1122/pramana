import IndiaLaw.Constitution.Index

/-! transplantation-of-human-organs-and-tissues-act-1994: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.TransplantationOfHumanOrgansAndTissuesAct1994
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "1", "(2)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "1", "(3)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.TransplantationOfHumanOrgansAndTissuesAct1994

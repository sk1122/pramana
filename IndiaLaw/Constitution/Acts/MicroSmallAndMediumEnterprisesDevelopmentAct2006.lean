import IndiaLaw.Constitution.Index

/-! micro-small-and-medium-enterprises-development-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.MicroSmallAndMediumEnterprisesDevelopmentAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "2", "(p)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.MicroSmallAndMediumEnterprisesDevelopmentAct2006

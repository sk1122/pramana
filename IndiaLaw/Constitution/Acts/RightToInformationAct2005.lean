import IndiaLaw.Constitution.Index

/-! right-to-information-act-2005: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.RightToInformationAct2005
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"right-to-information-act-2005", "2", "(e)(v)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.RightToInformationAct2005

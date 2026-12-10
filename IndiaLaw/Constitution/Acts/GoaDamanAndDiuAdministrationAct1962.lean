import IndiaLaw.Constitution.Index

/-! goa-daman-and-diu-administration-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.GoaDamanAndDiuAdministrationAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"goa-daman-and-diu-administration-act-1962", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "Article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.GoaDamanAndDiuAdministrationAct1962

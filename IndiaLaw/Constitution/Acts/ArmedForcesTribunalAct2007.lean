import IndiaLaw.Constitution.Index

/-! armed-forces-tribunal-act-2007: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ArmedForcesTribunalAct2007
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"armed-forces-tribunal-act-2007", "14", "(1)"⟩, ⟨"coi", "226", ""⟩, "articles 226 and 227"⟩,
  ⟨⟨"armed-forces-tribunal-act-2007", "14", "(1)"⟩, ⟨"coi", "227", ""⟩, "articles 226 and 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ArmedForcesTribunalAct2007

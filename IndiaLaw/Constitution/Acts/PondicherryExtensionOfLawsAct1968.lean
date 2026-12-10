import IndiaLaw.Constitution.Index

/-! pondicherry-extension-of-laws-act-1968: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PondicherryExtensionOfLawsAct1968
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "2", "(b)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PondicherryExtensionOfLawsAct1968

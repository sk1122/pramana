import IndiaLaw.Constitution.Index

/-! pondicherry-administration-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PondicherryAdministrationAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"pondicherry-administration-act-1962", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PondicherryAdministrationAct1962

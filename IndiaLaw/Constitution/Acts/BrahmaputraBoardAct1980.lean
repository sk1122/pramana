import IndiaLaw.Constitution.Index

/-! brahmaputra-board-act-1980: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BrahmaputraBoardAct1980
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"brahmaputra-board-act-1980", "3", "(i)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BrahmaputraBoardAct1980

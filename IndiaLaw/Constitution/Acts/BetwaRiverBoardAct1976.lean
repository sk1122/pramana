import IndiaLaw.Constitution.Index

/-! betwa-river-board-act-1976: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BetwaRiverBoardAct1976
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"betwa-river-board-act-1976", "4", "(3)/proviso"⟩, ⟨"coi", "356", ""⟩, "article 356"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BetwaRiverBoardAct1976

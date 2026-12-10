import IndiaLaw.Constitution.Index

/-! chandigarh-disturbed-areas-act-1983: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ChandigarhDisturbedAreasAct1983
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"chandigarh-disturbed-areas-act-1983", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ChandigarhDisturbedAreasAct1983

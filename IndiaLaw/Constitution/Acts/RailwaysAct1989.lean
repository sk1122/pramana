import IndiaLaw.Constitution.Index

/-! railways-act-1989: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.RailwaysAct1989
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"railways-act-1989", "88", "(c)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.RailwaysAct1989

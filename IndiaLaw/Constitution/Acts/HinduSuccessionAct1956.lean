import IndiaLaw.Constitution.Index

/-! hindu-succession-act-1956: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HinduSuccessionAct1956
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"hindu-succession-act-1956", "2", "(2)"⟩, ⟨"coi", "366", "(25)"⟩, "clause (25) of article 366"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HinduSuccessionAct1956

import IndiaLaw.Constitution.Index

/-! hindu-marriage-act-1955: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HinduMarriageAct1955
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"hindu-marriage-act-1955", "2", "(2)"⟩, ⟨"coi", "366", "(25)"⟩, "clause (25) of article 366"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HinduMarriageAct1955

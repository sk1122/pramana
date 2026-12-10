import IndiaLaw.Constitution.Index

/-! navy-act-1957: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NavyAct1957
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"navy-act-1957", "3", "(1)(a)"⟩, ⟨"coi", "352", "(1)"⟩, "clause (1) of article 352"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NavyAct1957

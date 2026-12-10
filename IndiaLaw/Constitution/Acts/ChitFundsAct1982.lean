import IndiaLaw.Constitution.Index

/-! chit-funds-act-1982: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ChitFundsAct1982
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"chit-funds-act-1982", "2", "(q)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ChitFundsAct1982

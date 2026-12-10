import IndiaLaw.Constitution.Index

/-! government-securities-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.GovernmentSecuritiesAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"government-securities-act-2006", "1", "(3)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩,
  ⟨⟨"government-securities-act-2006", "1", "(4)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.GovernmentSecuritiesAct2006

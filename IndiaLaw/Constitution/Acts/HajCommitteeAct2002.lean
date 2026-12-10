import IndiaLaw.Constitution.Index

/-! haj-committee-act-2002: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HajCommitteeAct2002
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"haj-committee-act-2002", "2", "(i)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HajCommitteeAct2002

import IndiaLaw.Constitution.Index

/-! pondicherry-alteration-of-name-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PondicherryAlterationOfNameAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "2", "(a)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"pondicherry-alteration-of-name-act-2006", "5", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PondicherryAlterationOfNameAct2006

import IndiaLaw.Constitution.Index

/-! uttaranchal-alteration-of-name-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.UttaranchalAlterationOfNameAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"uttaranchal-alteration-of-name-act-2006", "2", "(5)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"uttaranchal-alteration-of-name-act-2006", "4", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.UttaranchalAlterationOfNameAct2006

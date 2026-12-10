import IndiaLaw.Constitution.Index

/-! protection-of-human-rights-act-1993: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ProtectionOfHumanRightsAct1993
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"protection-of-human-rights-act-1993", "2", "(1)(ha)(i)"⟩, ⟨"coi", "338", ""⟩, "article 338"⟩,
  ⟨⟨"protection-of-human-rights-act-1993", "2", "(1)(ia)"⟩, ⟨"coi", "338A", ""⟩, "article 338A"⟩,
  ⟨⟨"protection-of-human-rights-act-1993", "21", "(5)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ProtectionOfHumanRightsAct1993

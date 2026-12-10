import IndiaLaw.Constitution.Index

/-! protection-of-civil-rights-act-1955: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ProtectionOfCivilRightsAct1955
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"protection-of-civil-rights-act-1955", "2", ""⟩, ⟨"coi", "17", ""⟩, "article 17"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "2", "(db)"⟩, ⟨"coi", "366", "(24)"⟩, "clause (24) of article 366"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "7", "(1)(a)"⟩, ⟨"coi", "17", ""⟩, "article 17"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "7", "(1A)"⟩, ⟨"coi", "17", ""⟩, "article 17"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ProtectionOfCivilRightsAct1955

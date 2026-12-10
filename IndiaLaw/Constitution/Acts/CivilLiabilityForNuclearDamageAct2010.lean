import IndiaLaw.Constitution.Index

/-! civil-liability-for-nuclear-damage-act-2010: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CivilLiabilityForNuclearDamageAct2010
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "35", ""⟩, ⟨"coi", "226", ""⟩, "articles 226 and 227"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "35", ""⟩, ⟨"coi", "227", ""⟩, "articles 226 and 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CivilLiabilityForNuclearDamageAct2010

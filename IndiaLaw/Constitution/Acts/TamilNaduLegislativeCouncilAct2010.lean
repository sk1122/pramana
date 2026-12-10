import IndiaLaw.Constitution.Index

/-! tamil-nadu-legislative-council-act-2010: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.TamilNaduLegislativeCouncilAct2010
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"tamil-nadu-legislative-council-act-2010", "4", "(b)"⟩, ⟨"coi", "243Q", ""⟩, "article 243Q"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.TamilNaduLegislativeCouncilAct2010

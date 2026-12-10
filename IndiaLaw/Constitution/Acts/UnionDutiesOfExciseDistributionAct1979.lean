import IndiaLaw.Constitution.Index

/-! union-duties-of-excise-distribution-act-1979: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.UnionDutiesOfExciseDistributionAct1979
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"union-duties-of-excise-distribution-act-1979", "2", "/expl1"⟩, ⟨"coi", "279", "(1)"⟩, "clause (1) of article 279"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.UnionDutiesOfExciseDistributionAct1979

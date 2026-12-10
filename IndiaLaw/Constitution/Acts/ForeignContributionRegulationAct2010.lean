import IndiaLaw.Constitution.Index

/-! foreign-contribution-regulation-act-2010: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ForeignContributionRegulationAct2010
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"foreign-contribution-regulation-act-2010", "2", "(1)(k)(E)"⟩, ⟨"coi", "243P", "(e)"⟩, "clause (e) of article 243P"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "2", "(1)(k)(F)"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "2", "(1)(k)(G)"⟩, ⟨"coi", "243", "(d)"⟩, "clause (d) of article 243"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ForeignContributionRegulationAct2010

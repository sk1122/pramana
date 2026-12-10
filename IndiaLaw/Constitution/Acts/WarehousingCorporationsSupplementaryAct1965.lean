import IndiaLaw.Constitution.Index

/-! warehousing-corporations-supplementary-act-1965: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.WarehousingCorporationsSupplementaryAct1965
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"warehousing-corporations-supplementary-act-1965", "1", "(2)/proviso"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.WarehousingCorporationsSupplementaryAct1965

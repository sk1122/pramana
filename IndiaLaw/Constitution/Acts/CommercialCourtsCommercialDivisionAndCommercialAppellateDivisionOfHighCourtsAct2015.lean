import IndiaLaw.Constitution.Index

/-! commercial-courts-commercial-division-and-commercial-appellate-division-of-high-courts-act-2015: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CommercialCourtsCommercialDivisionAndCommercialAppellateDivisionOfHighCourtsAct2015
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"commercial-courts-commercial-division-and-commercial-appellate-division-of-high-courts-act-2015", "2", "(1)(e)"⟩, ⟨"coi", "236", "(a)"⟩, "clause (a) of article 236"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CommercialCourtsCommercialDivisionAndCommercialAppellateDivisionOfHighCourtsAct2015

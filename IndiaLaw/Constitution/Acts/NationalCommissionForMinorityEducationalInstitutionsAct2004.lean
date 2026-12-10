import IndiaLaw.Constitution.Index

/-! national-commission-for-minority-educational-institutions-act-2004: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NationalCommissionForMinorityEducationalInstitutionsAct2004
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"national-commission-for-minority-educational-institutions-act-2004", "12F", ""⟩, ⟨"coi", "226", ""⟩, "articles 226 and 227"⟩,
  ⟨⟨"national-commission-for-minority-educational-institutions-act-2004", "12F", ""⟩, ⟨"coi", "227", ""⟩, "articles 226 and 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NationalCommissionForMinorityEducationalInstitutionsAct2004

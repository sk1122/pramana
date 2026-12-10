import IndiaLaw.Constitution.Index

/-! clinical-establishments-registration-and-regulation-act-2010: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ClinicalEstablishmentsRegistrationAndRegulationAct2010
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"clinical-establishments-registration-and-regulation-act-2010", "1", "(2)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩,
  ⟨⟨"clinical-establishments-registration-and-regulation-act-2010", "1", "(3)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩,
  ⟨⟨"clinical-establishments-registration-and-regulation-act-2010", "2", "/expl1(n)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"clinical-establishments-registration-and-regulation-act-2010", "56", "(1)/proviso"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ClinicalEstablishmentsRegistrationAndRegulationAct2010

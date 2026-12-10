import IndiaLaw.Constitution.Index

/-! credit-information-companies-regulation-act-2005: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CreditInformationCompaniesRegulationAct2005
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"credit-information-companies-regulation-act-2005", "31", ""⟩, ⟨"coi", "32", ""⟩, "articles 32, 226 and 227"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "31", ""⟩, ⟨"coi", "226", ""⟩, "articles 32, 226 and 227"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "31", ""⟩, ⟨"coi", "227", ""⟩, "articles 32, 226 and 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CreditInformationCompaniesRegulationAct2005

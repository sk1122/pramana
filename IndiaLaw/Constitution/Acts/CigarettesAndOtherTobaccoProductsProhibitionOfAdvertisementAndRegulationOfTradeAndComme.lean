import IndiaLaw.Constitution.Index

/-! cigarettes-and-other-tobacco-products-prohibition-of-advertisement-and-regulation-of-trade-and-comme: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CigarettesAndOtherTobaccoProductsProhibitionOfAdvertisementAndRegulationOfTradeAndComme
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"cigarettes-and-other-tobacco-products-prohibition-of-advertisement-and-regulation-of-trade-and-comme", "3", "(g)"⟩, ⟨"coi-sch", "8", ""⟩, "the Eighth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CigarettesAndOtherTobaccoProductsProhibitionOfAdvertisementAndRegulationOfTradeAndComme

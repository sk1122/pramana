import IndiaLaw.Constitution.Index

/-! integrated-goods-and-services-tax-act-2017: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.IntegratedGoodsAndServicesTaxAct2017
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"integrated-goods-and-services-tax-act-2017", "2", "(16)/expl1(ii)"⟩, ⟨"coi", "243W", ""⟩, "article 243W"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.IntegratedGoodsAndServicesTaxAct2017

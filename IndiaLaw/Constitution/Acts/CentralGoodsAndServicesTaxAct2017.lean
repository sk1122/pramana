import IndiaLaw.Constitution.Index

/-! central-goods-and-services-tax-act-2017: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CentralGoodsAndServicesTaxAct2017
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(36)"⟩, ⟨"coi", "279A", ""⟩, "article 279A"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(56)"⟩, ⟨"coi", "1", ""⟩, "article 1"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(69)(a)"⟩, ⟨"coi", "243", "(d)"⟩, "clause (d) of article 243"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(69)(b)"⟩, ⟨"coi", "243P", "(e)"⟩, "clause (e) of article 243P"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(69)(e)"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(69)(f)"⟩, ⟨"coi", "371", ""⟩, "article 371"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(69)(g)"⟩, ⟨"coi", "371A", ""⟩, "article 371A"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "20", "(2)/expl1(c)"⟩, ⟨"coi-sch7", "I", "84"⟩, "entry 84 of List I"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "20", "(2)/expl1(c)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "22", "(4)/expl1(iii)"⟩, ⟨"coi", "279A", "(4)(g)"⟩, "sub-clause (g) of clause (4) of article 279A"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "110", "(17)"⟩, ⟨"coi", "220", ""⟩, "article 220"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "174", "(1)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CentralGoodsAndServicesTaxAct2017

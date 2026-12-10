import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CantonmentsAct2006
import IndiaLaw.Corpus.A.CentralExciseAct1944
import IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxAct2017
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.CustomsTariffAct1975
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxAct2017
import IndiaLaw.Corpus.A.MotorVehiclesAct1988
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CantonmentsAct2006.index, IndiaLaw.Corpus.A.CentralExciseAct1944.index, IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxAct2017.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.CustomsTariffAct1975.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxAct2017.index, IndiaLaw.Corpus.A.MotorVehiclesAct1988.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"central-goods-and-services-tax-act-2017", "12", "(5)"⟩, ⟨"central-goods-and-services-tax-act-2017", "31", "(4)"⟩, "sub-section (2) or sub-section (3) or sub-section (4)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "13", "(5)"⟩, ⟨"central-goods-and-services-tax-act-2017", "31", "(4)"⟩, "sub-section (2) or sub-section (3) or sub-section (4)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "17", "(3)"⟩, ⟨"central-goods-and-services-tax-act-2017", "17", "(5)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "17", "(3)(i)"⟩, ⟨"central-goods-and-services-tax-act-2017", "17", "(5)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "17", "(5)(d)"⟩, ⟨"central-goods-and-services-tax-act-2017", "18", "(1)(c)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "54", "(2)(e)"⟩, ⟨"central-goods-and-services-tax-act-2017", "54", "(3)(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "69", "(1)"⟩, ⟨"central-goods-and-services-tax-act-2017", "132", "(1)(i)"⟩, "clause (i) or (ii) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "69", "(1)"⟩, ⟨"central-goods-and-services-tax-act-2017", "132", "(1)(l)(ii)"⟩, "clause (i) or (ii) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "110", "(12)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "110", "(1)(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "122", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "122", "(1)(xix)(xx)"⟩, "clauses (i) to (xxi) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "122", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "122", "(1)(xix)(xxi)"⟩, "clauses (i) to (xxi) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "132", "(3)"⟩, ⟨"central-goods-and-services-tax-act-2017", "132", "(1)(l)(ii)"⟩, "clauses (i), (ii) and (iii) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "132", "(3)"⟩, ⟨"central-goods-and-services-tax-act-2017", "132", "(1)(l)(iii)"⟩, "clauses (i), (ii) and (iii) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(114)(ea)"⟩, ⟨"central-goods-and-services-tax-act-2017", "2", "(f)"⟩, "sub-clauses (a) to (f)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "2", "(116A)"⟩, ⟨"central-goods-and-services-tax-act-2017", "148A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 148A"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(b)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(c)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(d)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(e)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(f)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(g)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "4", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "3", "(h)"⟩, "clauses (a) to (h) of section 3"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "10", "(1)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "10", "(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "10", "(1)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "10", "(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "12", "(2)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "12", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "12", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "12", "(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "12", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "12", "(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "13", "(2)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "13", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "13", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "13", "(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "13", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "13", "(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "29", "(2)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "29", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "49B", ""⟩, ⟨"central-goods-and-services-tax-act-2017", "49", "(5)(f)"⟩, "clause (e) and clause (f) of sub-section (5) of section 49"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "79", "(1)(b)(ii)"⟩, ⟨"central-goods-and-services-tax-act-2017", "79", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "79", "(1)(b)(iii)"⟩, ⟨"central-goods-and-services-tax-act-2017", "79", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "79", "(1)(b)(iv)"⟩, ⟨"central-goods-and-services-tax-act-2017", "79", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "79", "(1)(b)(v)"⟩, ⟨"central-goods-and-services-tax-act-2017", "79", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "79", "(1)(b)(vi)"⟩, ⟨"central-goods-and-services-tax-act-2017", "79", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "79", "(1)(b)(vii)"⟩, ⟨"central-goods-and-services-tax-act-2017", "79", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "101A", "(11)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "101A", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "101A", "(11)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "101A", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "108", "(2)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "108", "(2)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "108", "(4)"⟩, ⟨"central-goods-and-services-tax-act-2017", "108", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "108", "(5)"⟩, ⟨"central-goods-and-services-tax-act-2017", "108", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "110", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "110", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "110", "(12)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "110", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "116", "(3)(d)(i)"⟩, ⟨"central-goods-and-services-tax-act-2017", "116", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "116", "(3)(d)(i)"⟩, ⟨"central-goods-and-services-tax-act-2017", "116", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "122", "(3)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "122", "(1)(xviii)"⟩, "clauses (i) to (xxi) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "128A", "(1)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "128A", "(b)"⟩, "clause (a), clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "128A", "(1)(a)"⟩, ⟨"central-goods-and-services-tax-act-2017", "128A", "(c)"⟩, "clause (a), clause (b) or clause (c)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "128A", "(4)"⟩, ⟨"central-goods-and-services-tax-act-2017", "128A", "(1)(b)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "128A", "(4)"⟩, ⟨"central-goods-and-services-tax-act-2017", "128A", "(1)(c)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "141", "(1)"⟩, ⟨"central-goods-and-services-tax-act-2017", "142", "(8)(a)"⟩, "clause (a) of sub-section (8) of section 142"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "141", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "142", "(8)(a)"⟩, "clause (a) of sub-section (8) of section 142"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "141", "(3)"⟩, ⟨"central-goods-and-services-tax-act-2017", "142", "(8)(a)"⟩, "clause (a) of sub-section (8) of section 142"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "142", "(3)"⟩, ⟨"central-excise-act-1944", "11B", "(2)"⟩, "sub-section (2) of section 11B of the Central Excise Act, 1944"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "142", "(5)"⟩, ⟨"central-excise-act-1944", "11B", "(2)"⟩, "sub-section (2) of section 11B of the Central Excise Act, 1944"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "142", "(5)(b)"⟩, ⟨"central-excise-act-1944", "11B", "(2)"⟩, "sub-section (2) of section 11B of the Central Excise Act, 1944"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "168", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "25", "(9)(b)"⟩, "clause (b) of sub-section (9) of section 25"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "168", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "52", "(5)"⟩, "sub-sections (4) and (5) of section 52, 4 5"⟩,
  ⟨⟨"central-goods-and-services-tax-act-2017", "168", "(2)"⟩, ⟨"central-goods-and-services-tax-act-2017", "158", "(3)(l)"⟩, "clause (l) of sub-section (3) of section 158"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxAct2017

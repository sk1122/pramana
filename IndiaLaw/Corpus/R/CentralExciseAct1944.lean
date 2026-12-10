import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralExciseAct1944
import IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxAct2017
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.CustomsTariffAct1975
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.NationalTaxTribunalAct2005
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.CentralExciseAct1944
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralExciseAct1944.index, IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxAct2017.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.CustomsTariffAct1975.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.NationalTaxTribunalAct2005.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"central-excise-act-1944", "9", "(1)(a)"⟩, ⟨"central-excise-act-1944", "37", "(2)(ic)(iii)"⟩, "clause (iii) or clause (xxvii) of sub-section (2) of Section 37"⟩,
  ⟨⟨"central-excise-act-1944", "11B", "(5)(f)"⟩, ⟨"central-excise-act-1944", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "11D", "(3)"⟩, ⟨"central-excise-act-1944", "1", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "32K", "(2)"⟩, ⟨"central-excise-act-1944", "32E", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-excise-act-1944", "32K", "(3)"⟩, ⟨"central-excise-act-1944", "32E", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-excise-act-1944", "35B", "(6)(c)"⟩, ⟨"central-excise-act-1944", "35", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "35D", "(1)"⟩, ⟨"customs-act-1962", "129", "(1)"⟩, "sub-sections (1), (2), (5) and (6) of Section 129"⟩,
  ⟨⟨"central-excise-act-1944", "35D", "(1)"⟩, ⟨"customs-act-1962", "129", "(2)"⟩, "sub-sections (1), (2), (5) and (6) of Section 129"⟩,
  ⟨⟨"central-excise-act-1944", "35D", "(1)"⟩, ⟨"customs-act-1962", "129", "(5)"⟩, "sub-sections (1), (2), (5) and (6) of Section 129"⟩,
  ⟨⟨"central-excise-act-1944", "35D", "(1)"⟩, ⟨"customs-act-1962", "129", "(6)"⟩, "sub-sections (1), (2), (5) and (6) of Section 129"⟩,
  ⟨⟨"central-excise-act-1944", "35EE", "(3)(b)"⟩, ⟨"central-excise-act-1944", "35", "(1A)"⟩, "sub-section (1A)"⟩,
  ⟨⟨"central-excise-act-1944", "37", "(2A)"⟩, ⟨"central-excise-act-1944", "37", "(2)(ic)(xvi)"⟩, "clause (xvi) of sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-excise-act-1944", "3", "(4)(a)(i)"⟩, ⟨"central-excise-act-1944", "3", "(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"central-excise-act-1944", "9", "(1)(a)"⟩, ⟨"central-excise-act-1944", "37", "(2)(xxvii)"⟩, "clause (iii) or clause (xxvii) of sub-section (2) of Section 37"⟩,
  ⟨⟨"central-excise-act-1944", "9A", "(1)"⟩, ⟨"central-excise-act-1944", "1A", ""⟩, "section (1A)"⟩,
  ⟨⟨"central-excise-act-1944", "11A", "(15)"⟩, ⟨"central-excise-act-1944", "11A", "(5)"⟩, "sub-sections (1) to (14)"⟩,
  ⟨⟨"central-excise-act-1944", "11A", "(15)"⟩, ⟨"central-excise-act-1944", "11A", "(6)"⟩, "sub-sections (1) to (14)"⟩,
  ⟨⟨"central-excise-act-1944", "11A", "(15)"⟩, ⟨"central-excise-act-1944", "11A", "(7)"⟩, "sub-sections (1) to (14)"⟩,
  ⟨⟨"central-excise-act-1944", "11AC", "(1)(a)"⟩, ⟨"central-excise-act-1944", "11", "(10)"⟩, "sub-section (10) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11AC", "(3)(ii)"⟩, ⟨"central-excise-act-1944", "11", "(10)"⟩, "sub-section (10) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11AC", "(3)(iii)"⟩, ⟨"central-excise-act-1944", "11", "(10)"⟩, "sub-section (10) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11B", "(1)"⟩, ⟨"central-excise-act-1944", "11B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "11B", "(3)"⟩, ⟨"central-excise-act-1944", "11B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "11B", "(4)"⟩, ⟨"central-excise-act-1944", "11B", "(2)/proviso(f)"⟩, "clause (f) of the first proviso to sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "11B", "(5)"⟩, ⟨"central-excise-act-1944", "11B", "(2)/proviso(f)"⟩, "clause (f) of the first proviso to sub-section (2)"⟩,
  ⟨⟨"central-excise-act-1944", "11B", "(5)(f)"⟩, ⟨"central-excise-act-1944", "11", "(2)"⟩, "sub-section (2) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11C", "(2)"⟩, ⟨"central-excise-act-1944", "11", "(2)"⟩, "sub-section (2) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11DD", "(1)"⟩, ⟨"central-excise-act-1944", "11", "(3)"⟩, "sub-section (3) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11DD", "(2)"⟩, ⟨"central-excise-act-1944", "11", "(3)"⟩, "sub-section (3) of Section 11"⟩,
  ⟨⟨"central-excise-act-1944", "11DDA", "(1)"⟩, ⟨"customs-act-1962", "11D", "(2)"⟩, "sub-section (2) of Section 11D"⟩,
  ⟨⟨"central-excise-act-1944", "12C", "(2)"⟩, ⟨"central-excise-act-1944", "11B", "(2)"⟩, "sub-section (2) of Section 11B"⟩,
  ⟨⟨"central-excise-act-1944", "12C", "(2)"⟩, ⟨"central-excise-act-1944", "11D", "(2)"⟩, "sub-section (2) of Section 11D"⟩,
  ⟨⟨"central-excise-act-1944", "15A", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(a)"⟩, "clause (a) of Section 45"⟩,
  ⟨⟨"central-excise-act-1944", "15B", ""⟩, ⟨"central-excise-act-1944", "15", "(3)"⟩, "sub-section (3) thereof"⟩,
  ⟨⟨"central-excise-act-1944", "23A", "(a)(ii)"⟩, ⟨"central-excise-act-1944", "23", "(1)"⟩, "sub-section (1) of Section 23"⟩,
  ⟨⟨"central-excise-act-1944", "23A", "(d)"⟩, ⟨"central-excise-act-1944", "23", "(1)"⟩, "sub-section (1) of Section 23"⟩,
  ⟨⟨"central-excise-act-1944", "23A", "(e)"⟩, ⟨"customs-act-1962", "28", "(e)"⟩, "clause (e) of Section 28"⟩,
  ⟨⟨"central-excise-act-1944", "32E", "(1)(c)"⟩, ⟨"central-excise-act-1944", "32E", "(1)/proviso(a)"⟩, "clause (a) of the first proviso to sub-section (1)"⟩,
  ⟨⟨"central-excise-act-1944", "32G", "(2)"⟩, ⟨"central-excise-act-1944", "32G", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-excise-act-1944", "32I", "(2)"⟩, ⟨"central-excise-act-1944", "32F", ""⟩, "Section 32F"⟩,
  ⟨⟨"central-excise-act-1944", "32K", "(2)"⟩, ⟨"central-excise-act-1944", "32", "(5)"⟩, "sub-section (5) of Section 32"⟩,
  ⟨⟨"central-excise-act-1944", "32L", "(3)"⟩, ⟨"central-excise-act-1944", "11BB", ""⟩, "Section 11BB"⟩,
  ⟨⟨"central-excise-act-1944", "32M", ""⟩, ⟨"central-excise-act-1944", "32", "(5)"⟩, "sub-section (5) of Section 32"⟩,
  ⟨⟨"central-excise-act-1944", "32N", ""⟩, ⟨"central-excise-act-1944", "32", "(5)"⟩, "sub-section (5) of Section 32"⟩,
  ⟨⟨"central-excise-act-1944", "32O", "(1)(i)"⟩, ⟨"central-excise-act-1944", "32", "(5)"⟩, "sub-section (5) of Section 32"⟩,
  ⟨⟨"central-excise-act-1944", "35B", "(1A)"⟩, ⟨"central-excise-act-1944", "35B", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"central-excise-act-1944", "35EA", "(1)"⟩, ⟨"central-excise-act-1944", "35", "(5)"⟩, "sub-section (5) of Section 35"⟩,
  ⟨⟨"central-excise-act-1944", "35EA", "(2)"⟩, ⟨"central-excise-act-1944", "35", "(5)"⟩, "sub-section (5) of Section 35"⟩,
  ⟨⟨"central-excise-act-1944", "35F", "(ii)"⟩, ⟨"central-excise-act-1944", "35", "(1)(a)"⟩, "clause (a) of sub-section (1) of Section 35"⟩,
  ⟨⟨"central-excise-act-1944", "35F", "(iii)"⟩, ⟨"central-excise-act-1944", "35", "(1)(b)"⟩, "clause (b) of sub-section (1) of Section 35"⟩,
  ⟨⟨"central-excise-act-1944", "35Q", "(4)(a)"⟩, ⟨"central-excise-act-1944", "35Q", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-excise-act-1944", "35Q", "(4)(a)"⟩, ⟨"central-excise-act-1944", "35Q", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"central-excise-act-1944", "35Q", "(6)"⟩, ⟨"central-excise-act-1944", "35Q", "(4)(d)"⟩, "clause (d) of sub-section (4)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.CentralExciseAct1944

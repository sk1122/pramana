import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralExciseAct1944
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.CustomsTariffAct1975
import IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.NationalTaxTribunalAct2005
import IndiaLaw.Corpus.A.RailwaysAct1989
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013

namespace IndiaLaw.Corpus.R.CustomsAct1962
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralExciseAct1944.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.CustomsTariffAct1975.index, IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.NationalTaxTribunalAct2005.index, IndiaLaw.Corpus.A.RailwaysAct1989.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"customs-act-1962", "59", "(2)"⟩, ⟨"customs-act-1962", "61", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"customs-act-1962", "59", "(3)"⟩, ⟨"customs-act-1962", "61", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"customs-act-1962", "59", "(5)"⟩, ⟨"customs-act-1962", "61", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"customs-act-1962", "69", "(1)(b)"⟩, ⟨"customs-act-1962", "84", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"customs-act-1962", "135", "(1)(a)(i)"⟩, ⟨"customs-act-1962", "113", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"customs-act-1962", "138", ""⟩, ⟨"customs-act-1962", "135", "(1)(a)(i)"⟩, "clause (i) of sub-section (1) of section 135"⟩,
  ⟨⟨"customs-act-1962", "146A", "(4)(a)"⟩, ⟨"customs-act-1962", "146", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"customs-act-1962", "146A", "(4)(a)"⟩, ⟨"customs-act-1962", "146", "(2)(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"customs-act-1962", "2", "(7B)"⟩, ⟨"customs-act-1962", "154C", ""⟩, "section 154C"⟩,
  ⟨⟨"customs-act-1962", "2", "(10)"⟩, ⟨"customs-act-1962", "7", "(aa)"⟩, "clause (aa) of that section"⟩,
  ⟨⟨"customs-act-1962", "2", "(12)"⟩, ⟨"customs-act-1962", "7", "(aa)"⟩, "clause (aa) of that section"⟩,
  ⟨⟨"customs-act-1962", "2", "(20A)"⟩, ⟨"customs-act-1962", "7", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 7"⟩,
  ⟨⟨"customs-act-1962", "11A", "(b)"⟩, ⟨"customs-act-1962", "11A", "(1)"⟩, "sub-section (1), sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"customs-act-1962", "11A", "(b)"⟩, ⟨"customs-act-1962", "11A", "(2)"⟩, "sub-section (1), sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"customs-act-1962", "11A", "(b)"⟩, ⟨"customs-act-1962", "11A", "(3)"⟩, "sub-section (1), sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"customs-act-1962", "11G", "(2)(b)"⟩, ⟨"customs-act-1962", "11G", "(3)"⟩, "sub-section (1), sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"customs-act-1962", "27", "(1A)"⟩, ⟨"customs-act-1962", "28C", ""⟩, "section 28C"⟩,
  ⟨⟨"customs-act-1962", "27", "(4)"⟩, ⟨"customs-act-1962", "27", "(2)/proviso(f)"⟩, "clause (f) of the first proviso to sub-section (2)"⟩,
  ⟨⟨"customs-act-1962", "27", "(5)"⟩, ⟨"customs-act-1962", "27", "(2)/proviso(f)"⟩, "clause (f) of the first proviso to sub-section (2)"⟩,
  ⟨⟨"customs-act-1962", "29", "(11)(b)"⟩, ⟨"customs-act-1962", "28H", ""⟩, "section 28H"⟩,
  ⟨⟨"customs-act-1962", "29", "(11)(c)(i)"⟩, ⟨"customs-act-1962", "28H", ""⟩, "section 28H"⟩,
  ⟨⟨"customs-act-1962", "29", "(11)(e)"⟩, ⟨"customs-act-1962", "28EA", ""⟩, "section 28EA"⟩,
  ⟨⟨"customs-act-1962", "29", "(1)(b)"⟩, ⟨"customs-act-1962", "28H", ""⟩, "sub-section (2) of section 28H"⟩,
  ⟨⟨"customs-act-1962", "55", ""⟩, ⟨"customs-act-1962", "53", ""⟩, "section 53"⟩,
  ⟨⟨"customs-act-1962", "61", "(2)"⟩, ⟨"customs-act-1962", "61", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"customs-act-1962", "61", "(2)(c)(ii)"⟩, ⟨"customs-act-1962", "3", "(1)/expl2"⟩, "Explanation 2 to sub-section (1) of section 3"⟩,
  ⟨⟨"customs-act-1962", "68", "(b)"⟩, ⟨"customs-act-1962", "68", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"customs-act-1962", "75A", "(1)"⟩, ⟨"customs-act-1962", "3", ""⟩, "section 74 or 2 3"⟩,
  ⟨⟨"customs-act-1962", "79", "(1)"⟩, ⟨"customs-act-1962", "79", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"customs-act-1962", "79", "(3)"⟩, ⟨"customs-act-1962", "79", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"customs-act-1962", "99B", "(3)(ii)"⟩, ⟨"customs-act-1962", "99B", "(i)(f)"⟩, "sub-clauses (a) to (f) of clause (i)"⟩,
  ⟨⟨"customs-act-1962", "104", "(6)(a)"⟩, ⟨"customs-act-1962", "135", "(1)(i)(c)"⟩, "sub-clause (c) of clause (i) of sub-section (1) of section 135"⟩,
  ⟨⟨"customs-act-1962", "104", "(7)"⟩, ⟨"customs-act-1962", "28AAA", "/expl1"⟩, "Explanation 1 to section 28AAA"⟩,
  ⟨⟨"customs-act-1962", "108A", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "108A", ""⟩, "clause (c)"⟩,
  ⟨⟨"customs-act-1962", "108A", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f), of section 45"⟩,
  ⟨⟨"customs-act-1962", "114AB", ""⟩, ⟨"customs-act-1962", "28AAA", "/expl1"⟩, "the Explanation 1 to section 28AAA"⟩,
  ⟨⟨"customs-act-1962", "129A", "(1A)"⟩, ⟨"customs-act-1962", "129A", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"customs-act-1962", "129DD", "(3)(b)"⟩, ⟨"customs-act-1962", "129DD", "(1A)"⟩, "sub-section (1A)"⟩,
  ⟨⟨"customs-act-1962", "135", "(3)(iv)"⟩, ⟨"customs-act-1962", "28AAA", "/expl1"⟩, "the Explanation 1 to section 28AAA"⟩,
  ⟨⟨"customs-act-1962", "142", "(1)(a)"⟩, ⟨"customs-act-1962", "142", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"customs-act-1962", "146A", "(6)"⟩, ⟨"customs-act-1962", "146A", "(4)(b)"⟩, "clause (b) of sub-section (4)"⟩,
  ⟨⟨"customs-act-1962", "157", "(2)(ai)"⟩, ⟨"customs-act-1962", "26A", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 26A"⟩,
  ⟨⟨"customs-act-1962", "159", ""⟩, ⟨"customs-act-1962", "11H", ""⟩, "sections 11, 11B, 11H, 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 11 := by decide +kernel

end IndiaLaw.Corpus.R.CustomsAct1962

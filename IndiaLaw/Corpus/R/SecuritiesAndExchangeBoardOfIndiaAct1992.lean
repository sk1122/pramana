import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.ChitFundsAct1982
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.PensionFundRegulatoryAndDevelopmentAuthorityAct2013
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.SecuritiesAndExchangeBoardOfIndiaAct1992
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.ChitFundsAct1982.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.PensionFundRegulatoryAndDevelopmentAuthorityAct2013.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "11", "(4)(e)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "11", "(2)(f)"⟩, "clause (d) or clause (e) or clause (f)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "2", "(1)(db)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "15MA", "(1)"⟩, "sub-section (1) of section 15MA"⟩,
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "11AA", "(3)(ii)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "11B", "(1)(i)(a)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "11A", ""⟩, "section 11A"⟩,
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "15Q", "(2)(d)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "15Q", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "15T", "(1)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "15T", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"securities-and-exchange-board-of-india-act-1992", "30", "(2)(c)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "11A", ""⟩, "section 11A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.SecuritiesAndExchangeBoardOfIndiaAct1992

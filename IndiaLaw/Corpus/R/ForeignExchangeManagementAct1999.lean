import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.ForeignExchangeManagementAct1999
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"foreign-exchange-management-act-1999", "2", "(e)"⟩, ⟨"foreign-exchange-management-act-1999", "6", "(3)"⟩, "sub-section (3) of section 6"⟩,
  ⟨⟨"foreign-exchange-management-act-1999", "2", "(r)"⟩, ⟨"advocates-act-1961", "2", ""⟩, "clause (i) of sub-section (1) of section 2 of the Advocates Act, 1961"⟩,
  ⟨⟨"foreign-exchange-management-act-1999", "10", "(3)(a)"⟩, ⟨"foreign-exchange-management-act-1999", "10", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"foreign-exchange-management-act-1999", "46", "(2)(g)"⟩, ⟨"foreign-exchange-management-act-1999", "28", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 28"⟩,
  ⟨⟨"foreign-exchange-management-act-1999", "46", "(2)(h)"⟩, ⟨"foreign-exchange-management-act-1999", "39", "(ii)"⟩, "clause (ii) of section 39"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.ForeignExchangeManagementAct1999

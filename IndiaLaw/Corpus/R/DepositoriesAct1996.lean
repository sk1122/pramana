import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.DepositoriesAct1996
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"depositories-act-1996", "2", "(1)(e)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "12", "(1A)"⟩, "sub-section (1A) of section 12 of the Securities and Exchange Board of India Act, 1992"⟩,
  ⟨⟨"depositories-act-1996", "2", "(1)(g)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "12", "(1A)"⟩, "sub-section (1A) of section 12 of the Securities and Exchange Board of India Act, 1992"⟩,
  ⟨⟨"depositories-act-1996", "19", "(2)"⟩, ⟨"depositories-act-1996", "19", "(1)"⟩, "sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DepositoriesAct1996

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.InternationalFinancialServicesCentresAuthorityAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"international-financial-services-centres-authority-act-2019", "5", "(2)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "5", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"international-financial-services-centres-authority-act-2019", "5", "(4)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "5", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"international-financial-services-centres-authority-act-2019", "7", "(a)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "7", "(d)"⟩, "clause (d) or clause (e)"⟩,
  ⟨⟨"international-financial-services-centres-authority-act-2019", "7", "(a)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "7", "(e)"⟩, "clause (d) or clause (e)"⟩,
  ⟨⟨"international-financial-services-centres-authority-act-2019", "28", "(2)(b)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "11", "(2)"⟩, "sub-section (2) of section 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InternationalFinancialServicesCentresAuthorityAct2019

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CreditInformationCompaniesRegulationAct2005
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.NationalHousingBankAct1987
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.CreditInformationCompaniesRegulationAct2005
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CreditInformationCompaniesRegulationAct2005.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.NationalHousingBankAct1987.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"credit-information-companies-regulation-act-2005", "6", "(1)(i)"⟩, ⟨"credit-information-companies-regulation-act-2005", "5", "(1)(a)"⟩, "sub-clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "6", "(1)(i)"⟩, ⟨"credit-information-companies-regulation-act-2005", "5", "(1)(b)"⟩, "sub-clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "6", "(1)(i)"⟩, ⟨"credit-information-companies-regulation-act-2005", "5", "(1)(c)"⟩, "sub-clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "6", "(2)"⟩, ⟨"credit-information-companies-regulation-act-2005", "6", "(1)(i)(a)"⟩, "clauses (a) to (c) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"credit-information-companies-regulation-act-2005", "2", "(f)(ii)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "6", "(2)"⟩, ⟨"credit-information-companies-regulation-act-2005", "6", "(1)(b)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "6", "(2)"⟩, ⟨"credit-information-companies-regulation-act-2005", "6", "(1)(c)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"credit-information-companies-regulation-act-2005", "37", "(3)"⟩, ⟨"credit-information-companies-regulation-act-2005", "37", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CreditInformationCompaniesRegulationAct2005

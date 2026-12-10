import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.PaymentAndSettlementSystemsAct2007
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.PaymentAndSettlementSystemsAct2007
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.PaymentAndSettlementSystemsAct2007.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"payment-and-settlement-systems-act-2007", "38", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "58", ""⟩, "section 58"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"payment-and-settlement-systems-act-2007", "2", "(1)(a)(iv)"⟩, ⟨"banking-regulation-act-1949", "5", "(cci)"⟩, "clause (cci) of section 5"⟩,
  ⟨⟨"payment-and-settlement-systems-act-2007", "11", "(1)(a)"⟩, ⟨"payment-and-settlement-systems-act-2007", "11", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PaymentAndSettlementSystemsAct2007

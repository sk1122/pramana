import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.InterestTaxAct1974
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951

namespace IndiaLaw.Corpus.R.InterestTaxAct1974
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.InterestTaxAct1974.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"interest-tax-act-1974", "2", "(5A)(iii)"⟩, ⟨"state-financial-corporations-act-1951", "3A", ""⟩, "section 3 or section 3A"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"interest-tax-act-1974", "2", "(5B)(va)"⟩, ⟨"interest-tax-act-1974", "2", "(iv)"⟩, "sub-clause (i), (ii), (iii), (iv) or (v)"⟩,
  ⟨⟨"interest-tax-act-1974", "2", "(7)(a)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(1B)"⟩, "sub-section (1B) of section 42 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"interest-tax-act-1974", "10", "(a)"⟩, ⟨"interest-tax-act-1974", "10", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InterestTaxAct1974

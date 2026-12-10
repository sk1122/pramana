import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.DepositInsuranceAndCreditGuaranteeCorporationAct1961
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(4)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(b)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(4)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(c)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(4)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(d)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13D", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "16", "(1)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "16", "(4)(a)"⟩, "clause (a) or 2"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "2", "(hha)"⟩, ⟨"reserve-bank-of-india-act-1934", "451", ""⟩, "clause (c) of section 451 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "2", "(hha)(i)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "2", "(hha)(i)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13C", "(b)"⟩, "clause (a) or clause (b) of section 13C"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(d)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(e)"⟩, "clause (b) or clause (c) or clause (d) or clause (e)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(d)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(d)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(3)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(5)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(5)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(3)(b)"⟩, "clauses (a) to (d) of sub-section (3)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(5)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(3)(c)"⟩, "clauses (a) to (d) of sub-section (3)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(5)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "6", "(3)(d)"⟩, "clauses (a) to (d) of sub-section (3)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "12", ""⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "2", "(f)(vii)"⟩, "sub-clause (vii) or sub-clause (viii) of clause (f) of section 2"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "12", ""⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "2", "(f)(viii)"⟩, "sub-clause (vii) or sub-clause (viii) of clause (f) of section 2"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(c)"⟩, "clauses (a), (c), (d) and (h) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(d)"⟩, "clauses (a), (c), (d) and (h) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(h)"⟩, "clauses (a), (c), (d) and (h) of sub-section (1)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13B", ""⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13B", "(vii)"⟩, "sub-clause (vii)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13B", ""⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "2", "(viii)"⟩, "clause (viii) of clause (ff) of section 2"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13C", "(a)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13C", "(gg)"⟩, "clause (gg)"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13D", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(3A)(b)"⟩, "clause (b) of sub-section (3A) of section 42 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "16", "(1)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "16", "(1)"⟩, ⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "13C", "(b)"⟩, "clause (a) or clause (b) of section 13C"⟩,
  ⟨⟨"deposit-insurance-and-credit-guarantee-corporation-act-1961", "43A", "(a)"⟩, ⟨"special-economic-zones-act-2005", "43A", ""⟩, "sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.DepositInsuranceAndCreditGuaranteeCorporationAct1961

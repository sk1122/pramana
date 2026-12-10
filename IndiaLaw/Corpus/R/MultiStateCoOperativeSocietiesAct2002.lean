import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CharitableEndowmentsAct1890
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961
import IndiaLaw.Corpus.A.MultiStateCoOperativeSocietiesAct2002
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.MultiStateCoOperativeSocietiesAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CharitableEndowmentsAct1890.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961.index, IndiaLaw.Corpus.A.MultiStateCoOperativeSocietiesAct2002.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"multi-state-co-operative-societies-act-2002", "17", "(7)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "17", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "35", "(1)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "35", "(c)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "35", "(1)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "35", "(d)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "43", "(1)(i)"⟩, ⟨"advocates-act-1961", "2", ""⟩, "clause (i) of sub-section (1) of section 2 of the Advocates Act, 1961"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "73", "(5)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "73", "(3)(b)"⟩, "clauses (a) and (b) of sub-section (3)"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "85", "(1)(b)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "84", "(1)(b)"⟩, "clause (b) or clause (c) or clause (d) of sub-section (1) of section 84"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "85", "(1)(b)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "84", "(1)(c)"⟩, "clause (b) or clause (c) or clause (d) of sub-section (1) of section 84"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "85", "(1)(b)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "84", "(1)(d)"⟩, "clause (b) or clause (c) or clause (d) of sub-section (1) of section 84"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "98A", ""⟩, ⟨"multi-state-co-operative-societies-act-2002", "94", "(1)(a)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 94"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "98A", ""⟩, ⟨"multi-state-co-operative-societies-act-2002", "94", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 94"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "98A", ""⟩, ⟨"multi-state-co-operative-societies-act-2002", "94", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 94"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "103", "(5)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "103", "(b)"⟩, "clause (b) thereof"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "108", "(6)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "108", "(1)(ii)"⟩, "clause (ii) of sub-section (1)"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(k)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "45", "(3)(iii)"⟩, "clause (iii) of sub-section (3) of section 45"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(ke)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "45", "(iii)"⟩, "clause (iii) of section 45"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(kg)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "45J", "(3)"⟩, "sub-section (3) of section 45J"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(q)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "61", "(g)"⟩, "clause (g) of section 61"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(sc)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "85A", "(5)(d)"⟩, "clause (d) of sub-section (5) of section 85A"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(u)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "91", "(b)"⟩, "clause (b) of section 91"⟩,
  ⟨⟨"multi-state-co-operative-societies-act-2002", "124", "(2)(wb)(x)"⟩, ⟨"multi-state-co-operative-societies-act-2002", "107", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 107"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.MultiStateCoOperativeSocietiesAct2002

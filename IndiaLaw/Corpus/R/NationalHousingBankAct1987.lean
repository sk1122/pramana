import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.NationalHousingBankAct1987
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.NationalHousingBankAct1987
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.NationalHousingBankAct1987.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-housing-bank-act-1987", "6", "(2)"⟩, ⟨"national-housing-bank-act-1987", "6", "(1)(ca)"⟩, "clauses (ca) and (d)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "6", "(2)"⟩, ⟨"national-housing-bank-act-1987", "6", "(1)(d)"⟩, "clauses (ca) and (d)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "52A", "(1)(a)"⟩, ⟨"national-housing-bank-act-1987", "49", "(2A)"⟩, "sub-section (2A)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-housing-bank-act-1987", "15", "(1)(d)(ii)"⟩, ⟨"reserve-bank-of-india-act-1934", "46D", ""⟩, "section 46D of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"national-housing-bank-act-1987", "28", ""⟩, ⟨"reserve-bank-of-india-act-1934", "451", ""⟩, "section 451 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"national-housing-bank-act-1987", "29A", "(6)(i)"⟩, ⟨"national-housing-bank-act-1987", "29A", "(4)(g)"⟩, "clauses (a) to (g) of sub-section (4)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "29A", "(6)(i)(a)"⟩, ⟨"national-housing-bank-act-1987", "29A", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "29A", "(6)(i)(a)"⟩, ⟨"national-housing-bank-act-1987", "29A", "(4)(g)"⟩, "clauses (a) to (g) of sub-section (4)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "29B", "(4)"⟩, ⟨"national-housing-bank-act-1987", "29B", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "49", "(3)(a)(i)"⟩, ⟨"national-housing-bank-act-1987", "49", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "50", "(1)"⟩, ⟨"national-housing-bank-act-1987", "2B", ""⟩, "sections (2) and (2B)"⟩,
  ⟨⟨"national-housing-bank-act-1987", "52A", "(1)(a)"⟩, ⟨"national-housing-bank-act-1987", "52A", "(3)(a)"⟩, "clause (a) of sub-section (3) of that section"⟩,
  ⟨⟨"national-housing-bank-act-1987", "52A", "(1A)"⟩, ⟨"national-housing-bank-act-1987", "52A", "(aa)"⟩, "clause (aa)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.NationalHousingBankAct1987

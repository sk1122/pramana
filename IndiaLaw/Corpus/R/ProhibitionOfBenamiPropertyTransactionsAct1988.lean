import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.IndianSuccessionAct1925
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985
import IndiaLaw.Corpus.A.ProhibitionOfBenamiPropertyTransactionsAct1988
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.ProhibitionOfBenamiPropertyTransactionsAct1988
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.IndianSuccessionAct1925.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985.index, IndiaLaw.Corpus.A.ProhibitionOfBenamiPropertyTransactionsAct1988.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prohibition-of-benami-property-transactions-act-1988", "1", "(3)"⟩, ⟨"prohibition-of-benami-property-transactions-act-1988", "8", ""⟩, "sections 3, 5 and 8"⟩,
  ⟨⟨"prohibition-of-benami-property-transactions-act-1988", "68", "(2)(e)"⟩, ⟨"prohibition-of-benami-property-transactions-act-1988", "19", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 19"⟩,
  ⟨⟨"prohibition-of-benami-property-transactions-act-1988", "68", "(2)(n)"⟩, ⟨"prohibition-of-benami-property-transactions-act-1988", "40", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 40"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.ProhibitionOfBenamiPropertyTransactionsAct1988

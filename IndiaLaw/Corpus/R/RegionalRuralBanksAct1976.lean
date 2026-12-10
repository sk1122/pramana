import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976

namespace IndiaLaw.Corpus.R.RegionalRuralBanksAct1976
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"regional-rural-banks-act-1976", "11", "(1)"⟩, ⟨"regional-rural-banks-act-1976", "11", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"regional-rural-banks-act-1976", "18", "(1)"⟩, ⟨"banking-regulation-act-1949", "5", "(b)"⟩, "clause (b) of section 5 of the Banking Regulation Act, 1949"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RegionalRuralBanksAct1976

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955

namespace IndiaLaw.Corpus.R.StateBankOfIndiaAct1955
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"state-bank-of-india-act-1955", "20", "(1A)"⟩, ⟨"state-bank-of-india-act-1955", "19", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "21", "(3)(a)"⟩, ⟨"state-bank-of-india-act-1955", "21", "(1)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"state-bank-of-india-act-1955", "20", "(1A)"⟩, ⟨"state-bank-of-india-act-1955", "20", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "20", "(1A)"⟩, ⟨"state-bank-of-india-act-1955", "19", "(f)"⟩, "clause (d) or clause (e) or clause (f) of that section"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "24", "(1)"⟩, ⟨"state-bank-of-india-act-1955", "24", "(ca)"⟩, "clause (ca)"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "24", "(1)"⟩, ⟨"state-bank-of-india-act-1955", "24", "(cb)"⟩, "clause (cb)"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "24", "(6)"⟩, ⟨"state-bank-of-india-act-1955", "24", "(3)"⟩, "sub-section (1) or sub-section (3)"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "25", "(4)"⟩, ⟨"state-bank-of-india-act-1955", "25", "(cb)"⟩, "clause (cb)"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "25", "(4)"⟩, ⟨"state-bank-of-india-act-1955", "20", "(3A)"⟩, "sub-section (3A) of section 20"⟩,
  ⟨⟨"state-bank-of-india-act-1955", "33", ""⟩, ⟨"banking-regulation-act-1949", "5", "(b)"⟩, "clause (b) of section 5 of the Banking Regulation Act, 1949"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.StateBankOfIndiaAct1955

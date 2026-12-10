import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.ChitFundsAct1982
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955

namespace IndiaLaw.Corpus.R.ChitFundsAct1982
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.ChitFundsAct1982.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"chit-funds-act-1982", "2", "(a)"⟩, ⟨"banking-regulation-act-1949", "5", "(e)"⟩, "clause (e) of section 5 of the Banking Regulation Act, 1949"⟩,
  ⟨⟨"chit-funds-act-1982", "20", "(1)(i)"⟩, ⟨"chit-funds-act-1982", "20", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"chit-funds-act-1982", "22", "(4)"⟩, ⟨"chit-funds-act-1982", "21", "(1)(b)"⟩, "clause (b) or clause (c) of sub-section (1) of section 21"⟩,
  ⟨⟨"chit-funds-act-1982", "41", ""⟩, ⟨"chit-funds-act-1982", "40", "(b)"⟩, "clause (b) of section 40"⟩,
  ⟨⟨"chit-funds-act-1982", "42", ""⟩, ⟨"chit-funds-act-1982", "40", "(b)"⟩, "clauses (a) and (b) of section 40"⟩,
  ⟨⟨"chit-funds-act-1982", "48", "(a)"⟩, ⟨"chit-funds-act-1982", "40", "(c)"⟩, "clause (c) of section 40"⟩,
  ⟨⟨"chit-funds-act-1982", "48", "(a)"⟩, ⟨"chit-funds-act-1982", "48", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"chit-funds-act-1982", "49", ""⟩, ⟨"chit-funds-act-1982", "48", "(d)"⟩, "clause (d) or clause (i) of section 48"⟩,
  ⟨⟨"chit-funds-act-1982", "49", ""⟩, ⟨"chit-funds-act-1982", "48", "(i)"⟩, "clause (d) or clause (i) of section 48"⟩,
  ⟨⟨"chit-funds-act-1982", "71", "(a)"⟩, ⟨"chit-funds-act-1982", "71", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"chit-funds-act-1982", "86", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "2", "(bii)"⟩, "clause (bii) of section 2 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"chit-funds-act-1982", "89", "(2)(o)"⟩, ⟨"chit-funds-act-1982", "67", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 67"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ChitFundsAct1982

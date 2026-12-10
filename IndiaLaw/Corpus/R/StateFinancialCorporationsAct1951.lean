import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955
import IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.StateFinancialCorporationsAct1951
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index, IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"state-financial-corporations-act-1951", "4", "(3)(c)"⟩, ⟨"life-insurance-corporation-act-1956", "4", "(2)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "25", "(3)"⟩, ⟨"state-financial-corporations-act-1951", "25", "(1)(a)"⟩, "clauses (a), (b)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "25", "(3)"⟩, ⟨"state-financial-corporations-act-1951", "25", "(1)(b)"⟩, "clauses (a), (b)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "26", "(i)"⟩, ⟨"state-financial-corporations-act-1951", "25", "(1)(a)(ii)"⟩, "clause (i) or clause (ii)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"state-financial-corporations-act-1951", "4", "(2)"⟩, ⟨"state-financial-corporations-act-1951", "4", "(3)(d)"⟩, "clause (d) of that sub-section"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "4", "(4)"⟩, ⟨"state-financial-corporations-act-1951", "4", "(3)(d)"⟩, "clauses (c) and (d) of sub-section (3)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "4", "(5)"⟩, ⟨"state-financial-corporations-act-1951", "4", "(3)(d)"⟩, "clauses (c) and (d) of sub-section (3)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "4G", ""⟩, ⟨"state-financial-corporations-act-1951", "4D", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 4D"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "12", "(a)"⟩, ⟨"state-financial-corporations-act-1951", "4", "(3)(d)"⟩, "clause (d) of sub-section (3) of section 4"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "28", "(1)(b)"⟩, ⟨"state-financial-corporations-act-1951", "28", "(da)"⟩, "clauses (da)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "32", "(1)"⟩, ⟨"state-financial-corporations-act-1951", "31", "(1)(c)"⟩, "clauses (a) and (c) of sub-section (1) of section 31"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "32", "(1A)"⟩, ⟨"state-financial-corporations-act-1951", "31", "(1)(aa)"⟩, "clause (aa) of sub-section (1) of section 31"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "32", "(2)"⟩, ⟨"state-financial-corporations-act-1951", "31", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 31"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "32", "(7)(da)"⟩, ⟨"state-financial-corporations-act-1951", "32", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"state-financial-corporations-act-1951", "48", "(2)(cf)"⟩, ⟨"state-financial-corporations-act-1951", "4IB", ""⟩, "section 4IB"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.StateFinancialCorporationsAct1951

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.FiscalResponsibilityAndBudgetManagementAct2003
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.FiscalResponsibilityAndBudgetManagementAct2003
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.FiscalResponsibilityAndBudgetManagementAct2003.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1B)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(a)"⟩, "clauses (a) to (c)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1B)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(b)"⟩, "clauses (a) to (c)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1B)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(c)"⟩, "clauses (a) to (c)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(5)"⟩, "sub-section (5) of section 17 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "8", "(2)(ba)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(6A)(a)"⟩, "clause (a) of sub-section (6A) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.FiscalResponsibilityAndBudgetManagementAct2003

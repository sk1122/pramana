import IndiaLaw.Corpus.R.FiscalResponsibilityAndBudgetManagementAct2003

namespace IndiaLaw.Corpus.R.FiscalResponsibilityAndBudgetManagementAct2003
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "2", "(d)"⟩, ⟨"reserve-bank-of-india-act-1934", "3", "(1)"⟩, "sub-section (1) of section 3 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1A)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1)(a)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1A)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1)(b)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1A)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1)(c)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1B)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1B)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(3)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(4)(d)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", ""⟩, "section 4"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(6)(c)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(6)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(7)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(1)(d)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(1)(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(1)(d)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(1)(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(3)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(5)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(5)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(2)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(3)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(3)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(4)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "8", "(2)(a)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "8", "(2)(b)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "8", "(2)(c)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "3", "(7)"⟩, "sub-section (7) of section 3"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "8", "(2)(d)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "6", "(2)"⟩, "sub-section (2) of section 6"⟩,
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "8", "(2)(da)"⟩, ⟨"fiscal-responsibility-and-budget-management-act-2003", "7", "(2)"⟩, "sub-section (2) of section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.FiscalResponsibilityAndBudgetManagementAct2003

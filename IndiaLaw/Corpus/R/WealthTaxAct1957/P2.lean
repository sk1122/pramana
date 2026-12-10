import IndiaLaw.Corpus.R.WealthTaxAct1957

namespace IndiaLaw.Corpus.R.WealthTaxAct1957
open IndiaLaw.Corpus

def ok5 : List Ref := [
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(d)"⟩, ⟨"wealth-tax-act-1957", "7", ""⟩, "section 7"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(1)(b)"⟩, ⟨"wealth-tax-act-1957", "47", "(1)(a)"⟩, "sub-clauses (a) and (b)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(1)(b)"⟩, ⟨"wealth-tax-act-1957", "47", "(1)(b)"⟩, "sub-clauses (a) and (b)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(a)"⟩, ⟨"wealth-tax-act-1957", "47", "(2)(a)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(a)"⟩, ⟨"wealth-tax-act-1957", "47", "(2)(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(a)"⟩, ⟨"wealth-tax-act-1957", "47", "(2)(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(b)"⟩, ⟨"wealth-tax-act-1957", "47", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(e)(ii)"⟩, ⟨"wealth-tax-act-1957", "47", "(2)(e)(i)"⟩, "clause (i) and clause (ii)"⟩,
  ⟨⟨"wealth-tax-act-1957", "47", "(2)(e)(ii)"⟩, ⟨"wealth-tax-act-1957", "47", "(2)(e)(ii)"⟩, "clause (i) and clause (ii)"⟩,
  ⟨⟨"wealth-tax-act-1957", "48", "(3)(a)"⟩, ⟨"wealth-tax-act-1957", "16A", "(1)(b)(i)"⟩, "sub-clause (i) of clause (b) of sub-section (1) of section 16A"⟩,
  ⟨⟨"wealth-tax-act-1957", "48", "(3)(b)"⟩, ⟨"wealth-tax-act-1957", "16A", "(1)(a)"⟩, "clause (a) of sub-section (1) of section 16A"⟩,
  ⟨⟨"wealth-tax-act-1957", "48", "(3)(b)"⟩, ⟨"wealth-tax-act-1957", "16A", "(1)"⟩, "sub-section (1) of the said section"⟩,
  ⟨⟨"wealth-tax-act-1957", "50", "(2)"⟩, ⟨"wealth-tax-act-1957", "16A", ""⟩, "section 16A"⟩]

theorem ok5_resolve : ok5.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.WealthTaxAct1957

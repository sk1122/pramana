import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralSalesTaxAct1956
import IndiaLaw.Corpus.A.DelhiSalesTaxAct1975
import IndiaLaw.Corpus.A.LimitationAct1963

namespace IndiaLaw.Corpus.R.DelhiSalesTaxAct1975
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralSalesTaxAct1956.index, IndiaLaw.Corpus.A.DelhiSalesTaxAct1975.index, IndiaLaw.Corpus.A.LimitationAct1963.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-sales-tax-act-1975", "23", "(7)"⟩, ⟨"delhi-sales-tax-act-1975", "17", "(3)"⟩, "sub-sections (1) to (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-sales-tax-act-1975", "2", "(l)(ii)"⟩, ⟨"delhi-sales-tax-act-1975", "2", "(e)(iv)"⟩, "sub-clause (iv) of clause (e)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "3", "(7)(a)"⟩, ⟨"delhi-sales-tax-act-1975", "3", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "8", "(i)"⟩, ⟨"delhi-sales-tax-act-1975", "8", "(ii)"⟩, "clause (i), clause (ii) or clause (iii)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "8", "(i)"⟩, ⟨"delhi-sales-tax-act-1975", "8", "(iii)"⟩, "clause (i), clause (ii) or clause (iii)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "10", ""⟩, ⟨"delhi-sales-tax-act-1975", "10", "(i)"⟩, "clauses (i) to (vi)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "10", ""⟩, ⟨"delhi-sales-tax-act-1975", "10", "(ii)"⟩, "clauses (i) to (vi)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "10", ""⟩, ⟨"delhi-sales-tax-act-1975", "10", "(iii)"⟩, "clauses (i) to (vi)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "10", ""⟩, ⟨"delhi-sales-tax-act-1975", "10", "(iv)"⟩, "clauses (i) to (vi)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "10", ""⟩, ⟨"delhi-sales-tax-act-1975", "10", "(v)"⟩, "clauses (i) to (vi)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "10", ""⟩, ⟨"delhi-sales-tax-act-1975", "10", "(vi)"⟩, "clauses (i) to (vi)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "20", "(1)(a)"⟩, ⟨"delhi-sales-tax-act-1975", "20", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "20", "(1)(a)"⟩, ⟨"delhi-sales-tax-act-1975", "20", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "23", "(4)"⟩, ⟨"delhi-sales-tax-act-1975", "23", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "30", "(8)"⟩, ⟨"central-sales-tax-act-1956", "14", ""⟩, "section 14 of the Central Sales Tax Act, 1956"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(b)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(c)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(e)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(f)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(g)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(h)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(i)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(j)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(k)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(l)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(m)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(n)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(1)(d)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(o)"⟩, "clauses (a) to (o)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(2)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(1)(f)"⟩, "clause (a) or clause (f) or clause (j) or clause (l) or clause (m) or clause (o) of that sub-section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(2)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(1)(j)"⟩, "clause (a) or clause (f) or clause (j) or clause (l) or clause (m) or clause (o) of that sub-section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(2)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(1)(l)"⟩, "clause (a) or clause (f) or clause (j) or clause (l) or clause (m) or clause (o) of that sub-section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(2)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(1)(m)"⟩, "clause (a) or clause (f) or clause (j) or clause (l) or clause (m) or clause (o) of that sub-section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "50", "(2)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(1)(o)"⟩, "clause (a) or clause (f) or clause (j) or clause (l) or clause (m) or clause (o) of that sub-section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "54", "(1)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(b)"⟩, "clauses (a), (b), (c), (d) and (f) of that section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "54", "(1)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(c)"⟩, "clauses (a), (b), (c), (d) and (f) of that section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "54", "(1)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(f)"⟩, "clauses (a), (b), (c), (d) and (f) of that section"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "56", "(3)"⟩, ⟨"delhi-sales-tax-act-1975", "50", "(c)"⟩, "clause (c) or clause (d) of section 50"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "69", "(i)"⟩, ⟨"delhi-sales-tax-act-1975", "69", "(ii)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"delhi-sales-tax-act-1975", "75", "(i)"⟩, ⟨"central-sales-tax-act-1956", "14", ""⟩, "section 14 of the Central Sales Tax Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiSalesTaxAct1975

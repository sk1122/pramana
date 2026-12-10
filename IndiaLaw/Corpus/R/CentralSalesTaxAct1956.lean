import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralExciseAct1944
import IndiaLaw.Corpus.A.CentralSalesTaxAct1956
import IndiaLaw.Corpus.A.CustomsAct1962

namespace IndiaLaw.Corpus.R.CentralSalesTaxAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralExciseAct1944.index, IndiaLaw.Corpus.A.CentralSalesTaxAct1956.index, IndiaLaw.Corpus.A.CustomsAct1962.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"central-sales-tax-act-1956", "6", "(2)(a)"⟩, ⟨"central-sales-tax-act-1956", "8", "(4)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", ""⟩, ⟨"central-sales-tax-act-1956", "7", "(3A)"⟩, "sub-section (3A)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "19", ""⟩, ⟨"customs-act-1962", "9", ""⟩, "sections 6A and 9"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-sales-tax-act-1956", "3", "(a)"⟩, ⟨"central-sales-tax-act-1956", "3", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "6", "(3)(a)(i)"⟩, ⟨"central-sales-tax-act-1956", "6", "(a)(ii)"⟩, "sub-clause (i) or sub-clause (ii) of clause (a)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "7", "(2A)"⟩, ⟨"central-sales-tax-act-1956", "6", "(2)/proviso(a)"⟩, "clause (a) of the first proviso to sub-section (2) of section 6"⟩,
  ⟨⟨"central-sales-tax-act-1956", "8", "(8)"⟩, ⟨"central-excise-act-1944", "8", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "8A", "(1)"⟩, ⟨"central-sales-tax-act-1956", "3", "(b)"⟩, "clause (a) or clause (b) of section 3"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", ""⟩, ⟨"central-sales-tax-act-1956", "10", "(4)"⟩, "sub-section (4) sub-section (8)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", ""⟩, ⟨"central-sales-tax-act-1956", "10", "(8)"⟩, "sub-section (4) sub-section (8)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", ""⟩, ⟨"central-sales-tax-act-1956", "10", "(3C)"⟩, "sub-section (3C) or sub-section (3E) of that section"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", ""⟩, ⟨"central-sales-tax-act-1956", "10", "(3E)"⟩, "sub-section (3C) or sub-section (3E) of that section"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", "(b)"⟩, ⟨"central-sales-tax-act-1956", "10", "(c)"⟩, "clause (b) or clause (c) or clause (d)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10", "(b)"⟩, ⟨"central-sales-tax-act-1956", "10", "(d)"⟩, "clause (b) or clause (c) or clause (d)"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10A", "(1)"⟩, ⟨"central-sales-tax-act-1956", "10", "(c)"⟩, "clause (b) or clause (c) or clause (d) of section 10"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10A", "(1)"⟩, ⟨"central-sales-tax-act-1956", "10", "(d)"⟩, "clause (b) or clause (c) or clause (d) of section 10"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10A", "(2)"⟩, ⟨"central-sales-tax-act-1956", "9", ""⟩, "sub-section (2) of section 9"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10A", "(2)(a)"⟩, ⟨"central-sales-tax-act-1956", "10", "(d)"⟩, "clause (b) or clause (d) of section 10"⟩,
  ⟨⟨"central-sales-tax-act-1956", "10A", "(2)(b)"⟩, ⟨"central-sales-tax-act-1956", "10", "(c)"⟩, "clause (c) of section 10"⟩,
  ⟨⟨"central-sales-tax-act-1956", "13", "(1)(b)"⟩, ⟨"central-sales-tax-act-1956", "8A", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 8A"⟩,
  ⟨⟨"central-sales-tax-act-1956", "13", "(1)(f)"⟩, ⟨"central-sales-tax-act-1956", "9", ""⟩, "sub-section (2) of section 9"⟩,
  ⟨⟨"central-sales-tax-act-1956", "13", "(1)(g)(i)"⟩, ⟨"central-sales-tax-act-1956", "19", "(3)"⟩, "sub-section (3) of section 19"⟩,
  ⟨⟨"central-sales-tax-act-1956", "13", "(4)(e)"⟩, ⟨"central-sales-tax-act-1956", "6", "(2)/proviso(a)"⟩, "clause (a) of the first proviso to sub-section (2) of section 6"⟩,
  ⟨⟨"central-sales-tax-act-1956", "25", "(1)"⟩, ⟨"central-sales-tax-act-1956", "24", "(1)"⟩, "sub-section (1) of section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.CentralSalesTaxAct1956

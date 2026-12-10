import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GiftTaxAct1958
import IndiaLaw.Corpus.A.IndianSuccessionAct1925

namespace IndiaLaw.Corpus.R.GiftTaxAct1958
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GiftTaxAct1958.index, IndiaLaw.Corpus.A.IndianSuccessionAct1925.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"gift-tax-act-1958", "5", "(1)(va)(xv)"⟩, ⟨"gift-tax-act-1958", "5", "(1)(b)(v)"⟩, "clause (v) of sub-section (1)"⟩,
  ⟨⟨"gift-tax-act-1958", "17A", "(1)(a)"⟩, ⟨"gift-tax-act-1958", "36", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "22", "(2)(b)"⟩, "clauses (a) to (g)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "34", "(1)(c)"⟩, "clauses (a) to (g)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "34", "(1)(d)"⟩, "clauses (a) to (g)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "34", "(1)(e)"⟩, "clauses (a) to (g)"⟩,
  ⟨⟨"gift-tax-act-1958", "33A", "(4A)"⟩, ⟨"gift-tax-act-1958", "33A", "(1)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"gift-tax-act-1958", "2", "(c)"⟩, ⟨"gift-tax-act-1958", "7", "(4)(b)"⟩, "clause (b) of sub-section (4) of the said section"⟩,
  ⟨⟨"gift-tax-act-1958", "3", "(3)"⟩, ⟨"gift-tax-act-1958", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"gift-tax-act-1958", "14A", "(a)(iii)"⟩, ⟨"gift-tax-act-1958", "14A", "(iv)"⟩, "sub-clause (ii) or sub-clause (iv)"⟩,
  ⟨⟨"gift-tax-act-1958", "15", "(1)(a)(i)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "15", "(1B)"⟩, ⟨"gift-tax-act-1958", "15", "(1A)"⟩, "sub-sections (1) and (1A)"⟩,
  ⟨⟨"gift-tax-act-1958", "15", "(1B)(i)(a)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "15", "(1B)(ii)(b)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "16A", "(2)(i)"⟩, ⟨"gift-tax-act-1958", "16", "(1)(a)"⟩, "clause (a) of sub-section (1) of section 16"⟩,
  ⟨⟨"gift-tax-act-1958", "16A", "(2)(ii)"⟩, ⟨"gift-tax-act-1958", "16", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 16"⟩,
  ⟨⟨"gift-tax-act-1958", "16B", "(4)(i)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "17", "(1)(b)(iii)"⟩, ⟨"gift-tax-act-1958", "17", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"gift-tax-act-1958", "18", ""⟩, ⟨"gift-tax-act-1958", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"gift-tax-act-1958", "18", "(i)"⟩, ⟨"gift-tax-act-1958", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"gift-tax-act-1958", "19A", "(2)"⟩, ⟨"gift-tax-act-1958", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"gift-tax-act-1958", "21", "(1)"⟩, ⟨"gift-tax-act-1958", "17", "(1)(a)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 17"⟩,
  ⟨⟨"gift-tax-act-1958", "21", "(1)"⟩, ⟨"gift-tax-act-1958", "17", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 17"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1)(a)"⟩, ⟨"gift-tax-act-1958", "22", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "22", "(f)"⟩, "clauses (a) to (g)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "22", "(g)"⟩, "clauses (a) to (g)"⟩,
  ⟨⟨"gift-tax-act-1958", "22", "(1A)(a)"⟩, ⟨"gift-tax-act-1958", "22", "(1)(f)"⟩, "clause (f) of sub-section (1)"⟩,
  ⟨⟨"gift-tax-act-1958", "23", "(1)"⟩, ⟨"gift-tax-act-1958", "36", "(2)"⟩, "sub-section (2) of section 36"⟩,
  ⟨⟨"gift-tax-act-1958", "23", "(3)"⟩, ⟨"gift-tax-act-1958", "23", "(2A)"⟩, "sub-section (1) or sub-section (2) or sub-section (2A)"⟩,
  ⟨⟨"gift-tax-act-1958", "32", "(1)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "32", "(2)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "33", ""⟩, ⟨"gift-tax-act-1958", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"gift-tax-act-1958", "33", ""⟩, ⟨"gift-tax-act-1958", "33", "(2)"⟩, "sub-sections (2) and (6)"⟩,
  ⟨⟨"gift-tax-act-1958", "33", ""⟩, ⟨"gift-tax-act-1958", "33", "(6)"⟩, "sub-sections (2) and (6)"⟩,
  ⟨⟨"gift-tax-act-1958", "33A", "(4A)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "34", "(6)"⟩, ⟨"gift-tax-act-1958", "31", ""⟩, "section 31"⟩,
  ⟨⟨"gift-tax-act-1958", "45", "(e)(ii)"⟩, ⟨"gift-tax-act-1958", "45", "(h)"⟩, "clause (h)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 8 := by decide +kernel

end IndiaLaw.Corpus.R.GiftTaxAct1958

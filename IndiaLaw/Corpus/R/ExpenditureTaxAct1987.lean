import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ExpenditureTaxAct1987

namespace IndiaLaw.Corpus.R.ExpenditureTaxAct1987
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ExpenditureTaxAct1987.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"expenditure-tax-act-1987", "11", "(a)"⟩, ⟨"expenditure-tax-act-1987", "8", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"expenditure-tax-act-1987", "15", "(a)"⟩, ⟨"expenditure-tax-act-1987", "7", "(3)"⟩, "sub-section (3) of that section"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"expenditure-tax-act-1987", "2", "(9A)"⟩, ⟨"expenditure-tax-act-1987", "3", "(1)"⟩, "clause (1) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "2", "(10)(a)"⟩, ⟨"expenditure-tax-act-1987", "2", "(b)"⟩, "sub-clauses (a) and (b)"⟩,
  ⟨⟨"expenditure-tax-act-1987", "4", "(a)"⟩, ⟨"expenditure-tax-act-1987", "3", "(1)"⟩, "clause (1) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "4", "(a)"⟩, ⟨"expenditure-tax-act-1987", "3", "(2)"⟩, "clause (2) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "5", ""⟩, ⟨"expenditure-tax-act-1987", "3", "(1)"⟩, "clause (1) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "5", "(a)"⟩, ⟨"expenditure-tax-act-1987", "3", "(2)"⟩, "clause (2) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "5", "(a)"⟩, ⟨"expenditure-tax-act-1987", "5", "(1)(ii)"⟩, "sub-clauses (ii) and (iv) of clause (1)"⟩,
  ⟨⟨"expenditure-tax-act-1987", "5", "(a)"⟩, ⟨"expenditure-tax-act-1987", "5", "(1)(iv)"⟩, "sub-clauses (ii) and (iv) of clause (1)"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(1)"⟩, ⟨"expenditure-tax-act-1987", "3", "(1)"⟩, "clause (1) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(1)(a)"⟩, ⟨"expenditure-tax-act-1987", "5", "(1)(a)"⟩, "sub-clauses (a) to (d) of clause (1) of section 5"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(1)(a)"⟩, ⟨"expenditure-tax-act-1987", "5", "(1)(b)"⟩, "sub-clauses (a) to (d) of clause (1) of section 5"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(1)(a)"⟩, ⟨"expenditure-tax-act-1987", "5", "(1)(c)"⟩, "sub-clauses (a) to (d) of clause (1) of section 5"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(1)(a)"⟩, ⟨"expenditure-tax-act-1987", "5", "(1)(d)"⟩, "sub-clauses (a) to (d) of clause (1) of section 5"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(2)"⟩, ⟨"expenditure-tax-act-1987", "3", "(2)"⟩, "clause (2) of section 3"⟩,
  ⟨⟨"expenditure-tax-act-1987", "7", "(2)(a)"⟩, ⟨"expenditure-tax-act-1987", "4", "(b)"⟩, "clause (b) of section 4"⟩,
  ⟨⟨"expenditure-tax-act-1987", "12", "(1)"⟩, ⟨"expenditure-tax-act-1987", "6", ""⟩, "section 6"⟩,
  ⟨⟨"expenditure-tax-act-1987", "13", "(2)(b)"⟩, ⟨"expenditure-tax-act-1987", "11", "(b)"⟩, "clause (b) of section 11"⟩,
  ⟨⟨"expenditure-tax-act-1987", "15", "(a)(i)"⟩, ⟨"expenditure-tax-act-1987", "15", "(4)"⟩, "sub-section (4) of that section"⟩,
  ⟨⟨"expenditure-tax-act-1987", "15", "(a)(i)"⟩, ⟨"expenditure-tax-act-1987", "15", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"expenditure-tax-act-1987", "21", "(7)"⟩, ⟨"expenditure-tax-act-1987", "21", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"expenditure-tax-act-1987", "31", "(2)(a)"⟩, ⟨"expenditure-tax-act-1987", "3", "(1)(a)"⟩, "sub-clause (a) of clause (1) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.ExpenditureTaxAct1987

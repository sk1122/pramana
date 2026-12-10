import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ApprenticesAct1961
import IndiaLaw.Corpus.A.CodeOnWages2019
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.CodeOnWages2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ApprenticesAct1961.index, IndiaLaw.Corpus.A.CodeOnWages2019.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"code-on-wages-2019", "67", "(3)(c)"⟩, ⟨"code-on-wages-2019", "67", "(2)(i)"⟩, "clause (i)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"code-on-wages-2019", "2", "(z)"⟩, ⟨"apprentices-act-1961", "2", "(aa)"⟩, "clause (aa) of section 2 of the Apprentices Act, 1961"⟩,
  ⟨⟨"code-on-wages-2019", "8", "(3)"⟩, ⟨"code-on-wages-2019", "8", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"code-on-wages-2019", "20", "(1)"⟩, ⟨"code-on-wages-2019", "20", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"code-on-wages-2019", "42", "(5)"⟩, ⟨"code-on-wages-2019", "42", "(4)(d)"⟩, "clauses (a) to (d) of sub-section (4)"⟩,
  ⟨⟨"code-on-wages-2019", "42", "(7)"⟩, ⟨"code-on-wages-2019", "42", "(6)(c)"⟩, "clause (c) of the said sub-section"⟩,
  ⟨⟨"code-on-wages-2019", "44", "(2)(a)"⟩, ⟨"code-on-wages-2019", "44", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"code-on-wages-2019", "53", "(1)"⟩, ⟨"code-on-wages-2019", "53", "(1)(a)"⟩, "clauses (a) and (c) of sub-section (1)"⟩,
  ⟨⟨"code-on-wages-2019", "53", "(1)"⟩, ⟨"code-on-wages-2019", "53", "(1)(c)"⟩, "clauses (a) and (c) of sub-section (1)"⟩,
  ⟨⟨"code-on-wages-2019", "67", "(2)(b)"⟩, ⟨"code-on-wages-2019", "6", "(6)(b)"⟩, "clause (b) of sub-section (6) of section 6"⟩,
  ⟨⟨"code-on-wages-2019", "67", "(2)(c)"⟩, ⟨"code-on-wages-2019", "6", "(6)(c)"⟩, "clause (c) of sub-section (6) of section 6"⟩,
  ⟨⟨"code-on-wages-2019", "67", "(2)(u)"⟩, ⟨"code-on-wages-2019", "44", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 44"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CodeOnWages2019

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CopyrightAct1957
import IndiaLaw.Corpus.A.DesignsAct2000
import IndiaLaw.Corpus.A.PatentsAct1970

namespace IndiaLaw.Corpus.R.DesignsAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CopyrightAct1957.index, IndiaLaw.Corpus.A.DesignsAct2000.index, IndiaLaw.Corpus.A.PatentsAct1970.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"designs-act-2000", "42", "(2)"⟩, ⟨"designs-act-2000", "42", "(1)(i)(a)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"designs-act-2000", "42", "(2)"⟩, ⟨"designs-act-2000", "42", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"designs-act-2000", "47", "(2)(n)"⟩, ⟨"designs-act-2000", "15", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 15"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DesignsAct2000

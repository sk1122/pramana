import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdministratorsGeneralAct1963

namespace IndiaLaw.Corpus.R.AdministratorsGeneralAct1963
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdministratorsGeneralAct1963.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"administrators-general-act-1963", "11", "(a)(i)"⟩, ⟨"administrators-general-act-1963", "10", "(2)(b)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"administrators-general-act-1963", "11", "(a)(i)"⟩, ⟨"administrators-general-act-1963", "10", "(2)(c)"⟩, "clause (b) or clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"administrators-general-act-1963", "15", ""⟩, ⟨"administrators-general-act-1963", "10", "(2)(d)"⟩, "clauses (c) and (d) of sub-section (2) of section 10"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AdministratorsGeneralAct1963

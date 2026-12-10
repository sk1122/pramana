import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985
import IndiaLaw.Corpus.A.NationalWaterwaysAct2016

namespace IndiaLaw.Corpus.R.InlandWaterwaysAuthorityOfIndiaAct1985
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985.index, IndiaLaw.Corpus.A.NationalWaterwaysAct2016.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"inland-waterways-authority-of-india-act-1985", "33", "(1)(a)"⟩, ⟨"inland-waterways-authority-of-india-act-1985", "33", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"inland-waterways-authority-of-india-act-1985", "33", "(3)(a)"⟩, ⟨"inland-waterways-authority-of-india-act-1985", "33", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"inland-waterways-authority-of-india-act-1985", "34", "(2)(h)"⟩, ⟨"inland-waterways-authority-of-india-act-1985", "28", "(f)"⟩, "clause (f) of that section"⟩,
  ⟨⟨"inland-waterways-authority-of-india-act-1985", "35", "(3)"⟩, ⟨"inland-waterways-authority-of-india-act-1985", "35", "(2)(j)"⟩, "clauses (c) to (j) of sub-section (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InlandWaterwaysAuthorityOfIndiaAct1985

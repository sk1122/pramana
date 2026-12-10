import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ExplosivesAct1884

namespace IndiaLaw.Corpus.R.ExplosivesAct1884
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ExplosivesAct1884.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"explosives-act-1884", "9", "(1)"⟩, ⟨"explosives-act-1884", "8", ""⟩, "section 8"⟩,
  ⟨⟨"explosives-act-1884", "9", "(4)(e)"⟩, ⟨"explosives-act-1884", "8", ""⟩, "section 8"⟩,
  ⟨⟨"explosives-act-1884", "9A", "(1)"⟩, ⟨"explosives-act-1884", "8", ""⟩, "section 8"⟩,
  ⟨⟨"explosives-act-1884", "9A", "(3)"⟩, ⟨"explosives-act-1884", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"explosives-act-1884", "9B", "(3)(a)"⟩, ⟨"explosives-act-1884", "8", ""⟩, "section 8"⟩,
  ⟨⟨"explosives-act-1884", "14", "(1)"⟩, ⟨"explosives-act-1884", "8", ""⟩, "sections 8,9 and 9A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 6 := by decide +kernel

end IndiaLaw.Corpus.R.ExplosivesAct1884

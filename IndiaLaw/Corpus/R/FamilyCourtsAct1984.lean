import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.FamilyCourtsAct1984

namespace IndiaLaw.Corpus.R.FamilyCourtsAct1984
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.FamilyCourtsAct1984.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"family-courts-act-1984", "8", "(c)"⟩, ⟨"family-courts-act-1984", "7", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 7"⟩,
  ⟨⟨"family-courts-act-1984", "22", "(1)"⟩, ⟨"family-courts-act-1984", "4", "(3)(c)"⟩, "clause (c) of sub-section (3) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.FamilyCourtsAct1984

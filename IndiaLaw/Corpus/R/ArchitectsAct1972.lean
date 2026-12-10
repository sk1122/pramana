import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArchitectsAct1972

namespace IndiaLaw.Corpus.R.ArchitectsAct1972
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArchitectsAct1972.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"architects-act-1972", "6", "(3)(i)"⟩, ⟨"architects-act-1972", "6", "(a)"⟩, "clause (a), clause (g) or clause (h)"⟩,
  ⟨⟨"architects-act-1972", "6", "(3)(i)"⟩, ⟨"architects-act-1972", "6", "(g)"⟩, "clause (a), clause (g) or clause (h)"⟩,
  ⟨⟨"architects-act-1972", "6", "(3)(i)"⟩, ⟨"architects-act-1972", "6", "(h)"⟩, "clause (a), clause (g) or clause (h)"⟩,
  ⟨⟨"architects-act-1972", "20", "(3)"⟩, ⟨"architects-act-1972", "20", "(5)(b)"⟩, "clause (b) of sub-section (5)"⟩,
  ⟨⟨"architects-act-1972", "43", "(2)"⟩, ⟨"architects-act-1972", "44", "(3)"⟩, "sub-section (3) of section 44"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ArchitectsAct1972

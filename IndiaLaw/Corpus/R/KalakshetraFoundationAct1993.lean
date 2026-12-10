import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.KalakshetraFoundationAct1993

namespace IndiaLaw.Corpus.R.KalakshetraFoundationAct1993
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.KalakshetraFoundationAct1993.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"kalakshetra-foundation-act-1993", "11", "(c)"⟩, ⟨"kalakshetra-foundation-act-1993", "11", "(b)(iv)"⟩, "sub-clauses (i) to (iv) of clause (b)"⟩,
  ⟨⟨"kalakshetra-foundation-act-1993", "31", "(2)(c)"⟩, ⟨"kalakshetra-foundation-act-1993", "18", "(iv)"⟩, "clause (iv) of section 18"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.KalakshetraFoundationAct1993

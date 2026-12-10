import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ConsumerProtectionAct2019
import IndiaLaw.Corpus.A.LegalMetrologyAct2009

namespace IndiaLaw.Corpus.R.LegalMetrologyAct2009
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ConsumerProtectionAct2019.index, IndiaLaw.Corpus.A.LegalMetrologyAct2009.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"legal-metrology-act-2009", "49", "(3)(i)"⟩, ⟨"legal-metrology-act-2009", "49", "(iii)"⟩, "clause (iii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.LegalMetrologyAct2009

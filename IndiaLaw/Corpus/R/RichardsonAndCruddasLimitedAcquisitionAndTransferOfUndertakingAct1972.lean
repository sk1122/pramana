import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RichardsonAndCruddasLimitedAcquisitionAndTransferOfUndertakingAct1972

namespace IndiaLaw.Corpus.R.RichardsonAndCruddasLimitedAcquisitionAndTransferOfUndertakingAct1972
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RichardsonAndCruddasLimitedAcquisitionAndTransferOfUndertakingAct1972.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "4", "(2)"⟩, ⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "4", "(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "4", "(2)"⟩, ⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "4", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "24", "(1)(a)"⟩, ⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "24", "(b)"⟩, "clause (a), (b) or (c)"⟩,
  ⟨⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "24", "(1)(a)"⟩, ⟨"richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", "24", "(c)"⟩, "clause (a), (b) or (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RichardsonAndCruddasLimitedAcquisitionAndTransferOfUndertakingAct1972

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharitableEndowmentsAct1890
import IndiaLaw.Corpus.A.CoOperativeSocietiesAct1912
import IndiaLaw.Corpus.A.IndianTrustsAct1882

namespace IndiaLaw.Corpus.R.CoOperativeSocietiesAct1912
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharitableEndowmentsAct1890.index, IndiaLaw.Corpus.A.CoOperativeSocietiesAct1912.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"co-operative-societies-act-1912", "42", "(4)"⟩, ⟨"co-operative-societies-act-1912", "42", "(4A)"⟩, "sub-section (4A)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CoOperativeSocietiesAct1912

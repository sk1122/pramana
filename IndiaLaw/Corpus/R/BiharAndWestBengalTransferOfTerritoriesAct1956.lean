import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BiharAndWestBengalTransferOfTerritoriesAct1956
import IndiaLaw.Corpus.A.PublicDebtAct1944

namespace IndiaLaw.Corpus.R.BiharAndWestBengalTransferOfTerritoriesAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BiharAndWestBengalTransferOfTerritoriesAct1956.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bihar-and-west-bengal-transfer-of-territories-act-1956", "3", "(3)"⟩, ⟨"bihar-and-west-bengal-transfer-of-territories-act-1956", "3", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"bihar-and-west-bengal-transfer-of-territories-act-1956", "33", "(1)(b)"⟩, ⟨"bihar-and-west-bengal-transfer-of-territories-act-1956", "33", "(c)"⟩, "clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BiharAndWestBengalTransferOfTerritoriesAct1956

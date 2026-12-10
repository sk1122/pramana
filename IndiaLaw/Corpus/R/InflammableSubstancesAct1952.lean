import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InflammableSubstancesAct1952
import IndiaLaw.Corpus.A.PetroleumAct1934

namespace IndiaLaw.Corpus.R.InflammableSubstancesAct1952
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InflammableSubstancesAct1952.index, IndiaLaw.Corpus.A.PetroleumAct1934.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"inflammable-substances-act-1952", "6", ""⟩, ⟨"petroleum-act-1934", "30", "(1)"⟩, "sub-section (1) of section 30 of the Petroleum Act, 1934"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InflammableSubstancesAct1952

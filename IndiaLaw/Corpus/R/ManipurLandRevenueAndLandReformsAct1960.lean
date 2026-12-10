import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ManipurLandRevenueAndLandReformsAct1960

namespace IndiaLaw.Corpus.R.ManipurLandRevenueAndLandReformsAct1960
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ManipurLandRevenueAndLandReformsAct1960.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"manipur-land-revenue-and-land-reforms-act-1960", "75", "(1)(a)"⟩, ⟨"manipur-land-revenue-and-land-reforms-act-1960", "73", "(b)"⟩, "clause (b) of section 73"⟩,
  ⟨⟨"manipur-land-revenue-and-land-reforms-act-1960", "75", "(2)"⟩, ⟨"manipur-land-revenue-and-land-reforms-act-1960", "73", "(b)"⟩, "clause (b) of section 73"⟩,
  ⟨⟨"manipur-land-revenue-and-land-reforms-act-1960", "93", "(2)(c)"⟩, ⟨"manipur-land-revenue-and-land-reforms-act-1960", "93", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ManipurLandRevenueAndLandReformsAct1960
